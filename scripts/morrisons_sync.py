"""Importa el catálogo de la tienda online de Morrisons (Reino Unido) a Supabase.

Usa la API pública de catálogo de groceries.morrisons.com (Ocado Smart Platform):
categorías, paginación de product-pages y decoración en lotes de 100 productos.
Solo biblioteca estándar de Python. Uso local sin escribir:
  python scripts/morrisons_sync.py --dry-run
"""

import http.cookiejar
import json
import re
import sys
import time
import urllib.parse
import urllib.request
from datetime import datetime, timezone

from catalog_utils import HONEST_UA, ensure_allowed, extract_size, fetch_with_retry, sanitize_unit_price
from mercadona_sync import save
from open_prices_sync import normalize

BASE = "https://groceries.morrisons.com"
STORE = "morrisons"
MIN_PRODUCTS = 5000
HEADERS = {
    "User-Agent": HONEST_UA,
    "Accept-Language": "en-GB,en;q=0.9",
}
SKIP_CATEGORIES = {
    "New",
    "Food To Order",
    "Home & Garden",
    "Toys, Clothing & Entertainment",
    "Kiosk",
    "Events, Inspiration & Ways To Save",
}
UNIT_MAP = {
    "PER_1KG": "1 kg",
    "PER_KG": "1 kg",
    "PER_100G": "100 g",
    "PER_10G": "10 g",
    "PER_1L": "1 l",
    "PER_LITRE": "1 l",
    "PER_100ML": "100 ml",
    "PER_10ML": "10 ml",
    "PER_EACH": "1 ud",
    "PER_1EA": "1 ud",
    "PER_UNIT": "1 ud",
}


class _Session:
    def __init__(self) -> None:
        self.opener = urllib.request.build_opener(
            urllib.request.HTTPCookieProcessor(http.cookiejar.CookieJar())
        )
        ensure_allowed(f"{BASE}/")
        req = urllib.request.Request(f"{BASE}/", headers=HEADERS)
        with fetch_with_retry(req, opener=self.opener, timeout=30) as resp:
            if resp.headers.get("x-amzn-waf-action"):
                raise RuntimeError("Morrisons ha devuelto desafío WAF")
            body = resp.read().decode("utf-8", "replace")
        m = re.search(r'"csrf"\s*:\s*\{\s*"token"\s*:\s*"([^"]+)"', body)
        if not m:
            raise RuntimeError("No se encontró token CSRF en groceries.morrisons.com")
        self.csrf = m.group(1)

    def get_json(self, path: str) -> dict | list:
        ensure_allowed(f"{BASE}{path}")
        req = urllib.request.Request(
            f"{BASE}{path}",
            headers={**HEADERS, "Accept": "application/json"},
        )
        with fetch_with_retry(req, opener=self.opener, timeout=30) as resp:
            if resp.headers.get("x-amzn-waf-action"):
                raise RuntimeError("Morrisons ha devuelto desafío WAF")
            return json.load(resp)

    def decorate(self, product_ids: list[str]) -> list[dict]:
        ensure_allowed(f"{BASE}/api/webproductpagews/v6/products")
        req = urllib.request.Request(
            f"{BASE}/api/webproductpagews/v6/products",
            data=json.dumps(product_ids).encode("utf-8"),
            headers={
                **HEADERS,
                "Accept": "application/json",
                "Content-Type": "application/json",
                "x-csrf-token": self.csrf,
            },
            method="PUT",
        )
        with fetch_with_retry(req, opener=self.opener, timeout=30) as resp:
            if resp.headers.get("x-amzn-waf-action"):
                raise RuntimeError("Morrisons ha devuelto desafío WAF")
            data = json.load(resp)
        return data.get("products") or []


def _parse_float(value) -> float | None:
    try:
        num = float(value)
        return round(num, 2) if num > 0 else None
    except (TypeError, ValueError):
        return None


def _parse_unit_price(unit_block: dict | None) -> tuple[float | None, str | None]:
    if not isinstance(unit_block, dict):
        return None, None
    amount = _parse_float((unit_block.get("price") or {}).get("amount"))
    if amount is None:
        return None, None
    uname = str(unit_block.get("unitName") or "").upper()
    if uname in UNIT_MAP:
        return amount, UNIT_MAP[uname]
    if uname == "PER_75CL":
        return round(amount / 0.75, 2), "1 l"
    unit_key = str(unit_block.get("unit") or "").lower()
    if unit_key.endswith(".kg"):
        return amount, "1 kg"
    if unit_key.endswith(".100g"):
        return amount, "100 g"
    if unit_key.endswith((".litre", ".liter", ".l")):
        return amount, "1 l"
    if unit_key.endswith(".100ml"):
        return amount, "100 ml"
    if unit_key.endswith((".each", ".unit")):
        return amount, "1 ud"
    return None, None


def to_row(product: dict, category: str | None, now: str) -> dict | None:
    """Fila de supermarket_products para un producto decorado de Morrisons."""
    name = (product.get("name") or "").strip()
    pid = str(product.get("retailerProductId") or product.get("productId") or "").strip()
    if not name or not pid:
        return None
    brand = (product.get("brand") or "").strip() or None
    pack = (product.get("packSizeDescription") or "").strip()
    size = extract_size(pack) or extract_size(name) or (pack or None)
    price = _parse_float((product.get("price") or {}).get("amount"))
    raw_up, raw_unit = _parse_unit_price(product.get("unitPrice"))
    unit_price, unit = sanitize_unit_price(price, raw_up, raw_unit, size)
    image = (product.get("image") or {}).get("src")
    return {
        "store": STORE,
        "product_id": pid,
        "name": name,
        "name_normalized": normalize(name),
        "brand": brand,
        "size": size,
        "ean": None,
        "price": price,
        "unit_price": unit_price,
        "unit": unit,
        "image_url": image if isinstance(image, str) and image.startswith("http") else None,
        "category": category,
        "updated_at": now,
    }


def collect(now: str) -> list[dict]:
    session = _Session()
    cats = session.get_json("/api/webproductpagews/v1/categories")
    rows: dict[str, dict] = {}
    seen_uuids: set[str] = set()

    for cat in cats:
        cname = (cat.get("name") or "").strip()
        cid = cat.get("categoryId")
        if not cid or cname in SKIP_CATEGORIES:
            continue
        token: str | None = None
        cat_pending: list[str] = []
        while True:
            params = [
                ("categoryId", cid),
                ("maxPageSize", "300"),
                ("maxProductsToDecorate", "50"),
                ("tag", "web"),
                ("tag", "category-item"),
            ]
            if token:
                params.append(("pageToken", token))
            qs = urllib.parse.urlencode(params)
            page = session.get_json(f"/api/webproductpagews/v6/product-pages?{qs}")
            for group in page.get("productGroups") or []:
                for p in group.get("decoratedProducts") or []:
                    uid = p.get("productId")
                    if uid:
                        seen_uuids.add(uid)
                    row = to_row(p, cname, now)
                    if row:
                        rows[row["product_id"]] = row
                for uid in group.get("otherProductIds") or []:
                    if uid not in seen_uuids:
                        seen_uuids.add(uid)
                        cat_pending.append(uid)
            token = (page.get("metadata") or {}).get("nextPageToken")
            if not token:
                break
            time.sleep(0.15)

        for i in range(0, len(cat_pending), 100):
            batch = cat_pending[i : i + 100]
            for p in session.decorate(batch):
                row = to_row(p, cname, now)
                if row:
                    rows[row["product_id"]] = row
            time.sleep(0.15)
        print(f"  {cname}: acumulado {len(rows)}", flush=True)

    return list(rows.values())


def _self_check() -> None:
    row = to_row(
        {
            "productId": "uuid-1",
            "retailerProductId": "113913826",
            "name": "Albert Bartlett Buttergold Potatoes",
            "brand": "Albert Bartlett",
            "packSizeDescription": "2kg",
            "price": {"amount": "2.50", "currency": "GBP"},
            "unitPrice": {
                "price": {"amount": "1.25", "currency": "GBP"},
                "unit": "fop.price.per.kg",
                "unitName": "PER_1KG",
            },
            "image": {"src": "https://groceries.morrisons.com/images-v3/x/300x300.jpg"},
        },
        "Fruit & Veg",
        "t",
    )
    assert row["product_id"] == "113913826" and row["price"] == 2.50
    assert row["size"] == "2 kg" and (row["unit_price"], row["unit"]) == (1.25, "kg")
    assert row["brand"] == "Albert Bartlett" and row["category"] == "Fruit & Veg"
    wine = to_row(
        {
            "retailerProductId": "2",
            "name": "Pinot Grigio",
            "packSizeDescription": "75cl",
            "price": {"amount": "7.50"},
            "unitPrice": {"price": {"amount": "7.50"}, "unitName": "PER_75CL"},
        },
        "Drinks",
        "t",
    )
    assert (wine["unit_price"], wine["unit"]) == (10.0, "l")
    assert to_row({"retailerProductId": "3"}, "Drinks", "t") is None


def main() -> None:
    _self_check()
    now = datetime.now(timezone.utc).isoformat()
    rows = collect(now)
    print(f"Morrisons: {len(rows)} productos")
    if len(rows) < MIN_PRODUCTS:
        sys.exit("Muy pocos productos: la API ha cambiado, no se toca la tabla.")
    if "--dry-run" in sys.argv:
        print(rows[:3])
    else:
        save(rows, now, STORE)
        print("Catálogo guardado.")


if __name__ == "__main__":
    main()
