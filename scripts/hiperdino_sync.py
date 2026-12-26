"""Importa el catálogo de la tienda online de HiperDino a Supabase.

HiperDino publica su catálogo completo en Magento GraphQL sin necesidad de
login (tienda por defecto c9504): nombre, marca, precio, precio por kg/l/ud,
EAN, categoría y foto oficial (cdn.hiperdino.es). Lo lanza cada semana
.github/workflows/open-prices.yml. Uso local sin escribir:
  python scripts/hiperdino_sync.py --dry-run
"""

import json
import re
import sys
import time
import urllib.request
from datetime import datetime, timezone

from catalog_utils import clean_ean, extract_size, fetch_with_retry, sanitize_unit_price
from mercadona_sync import save
from open_prices_sync import normalize

API = "https://www.hiperdino.es/c9504/graphql"
HEADERS = {
    "User-Agent": "Mozilla/5.0 (PrezHome; prezhomeapp@gmail.com)",
    "Content-Type": "application/json",
    "Store": "c9504",
}
STORE = "hiperdino"
MIN_PRODUCTS = 2000

# Departamentos reales de súper (evita folletos y campañas que duplican todo).
ROOT_CATS = [
    "3",    # Alimentación
    "6",    # Bebidas
    "273",  # Bodega
    "35",   # Frescos
    "111",  # Congelados
    "9",    # Derivados lácteos y huevos
    "92",   # Bebé
    "257",  # Higiene y perfumería
    "14",   # Droguería y limpieza
    "246",  # Hogar
    "249",  # Mascotas
    "325",  # Ecológicos
    "516",  # Gourmet
]
_ROOT_SET = set(ROOT_CATS)

_CATEGORIES_QUERY = """{
  categories(filters: {parent_id: {eq: "2"}}, pageSize: 100) {
    items { id name children { id name } }
  }
}"""

_PRODUCTS_QUERY = """query ($cat: String!, $page: Int!) {
  products(filter: {category_id: {eq: $cat}}, pageSize: 100, currentPage: $page) {
    page_info { total_pages current_page }
    items {
      sku
      name
      ean
      label_brand
      price_text
      price_range {
        minimum_price {
          regular_price { value }
          final_price { value }
        }
      }
      small_image { url }
      categories { id name level }
    }
  }
}"""


def _graphql(query: str, variables: dict | None = None) -> dict:
    payload = {"query": query}
    if variables is not None:
        payload["variables"] = variables
    req = urllib.request.Request(
        API,
        data=json.dumps(payload).encode(),
        headers=HEADERS,
        method="POST",
    )
    # A veces responde 200 con el cuerpo vacío: se espera y se repite.
    for attempt in range(3):
        with fetch_with_retry(req, timeout=60) as resp:
            body = resp.read()
        try:
            return json.loads(body)
        except json.JSONDecodeError:
            if attempt == 2:
                raise
            time.sleep(10 * (attempt + 1))


def _format_brand(raw: str | None) -> str | None:
    b = (raw or "").strip()
    if not b:
        return None
    if len(b) > 3 and b.isupper() and all(c.isalpha() or c.isspace() for c in b):
        return b.title()
    return b


def to_row(item: dict, now: str) -> dict | None:
    """Fila de supermarket_products para un producto de GraphQL, o None."""
    pid = str(item.get("sku") or "").strip()
    name = " ".join(str(item.get("name") or "").split())
    if not pid or not name:
        return None

    pr = ((item.get("price_range") or {}).get("minimum_price") or {})
    raw_price = (pr.get("final_price") or pr.get("regular_price") or {}).get("value")
    try:
        price = float(raw_price) if raw_price is not None else None
    except (TypeError, ValueError):
        price = None
    if price is not None and price <= 0:
        price = None

    size = extract_size(name)
    price_text = (item.get("price_text") or "").strip()
    raw_up = None
    raw_unit = None
    m = re.search(
        r"(?:el|la|los)\s+([a-z0-9\s]+?)\s+sale\s+a\s+([\d.,]+)\s*euro",
        price_text,
        re.I,
    )
    if m:
        raw_unit = m.group(1).strip()
        try:
            raw_up = float(m.group(2).replace(",", "."))
        except ValueError:
            raw_up = None
    unit_price, unit = sanitize_unit_price(price, raw_up, raw_unit, size)

    img = ((item.get("small_image") or {}).get("url") or "").strip()
    if not img or "placeholder" in img.lower():
        img = None

    cats = [c for c in (item.get("categories") or []) if isinstance(c, dict)]
    cat = (
        next((c.get("name") for c in cats if str(c.get("id")) in _ROOT_SET and c.get("name")), None)
        or next((c.get("name") for c in cats if c.get("level") == 2 and c.get("name")), None)
        or next((c.get("name") for c in cats if c.get("name")), None)
    )

    return {
        "store": STORE,
        "product_id": pid,
        "name": name,
        "name_normalized": normalize(name),
        "brand": _format_brand(item.get("label_brand")),
        "size": size,
        "ean": clean_ean(item.get("ean")),
        "price": price,
        "unit_price": unit_price,
        "unit": unit,
        "image_url": img,
        "category": str(cat).strip() if cat else None,
        "updated_at": now,
    }


def category_ids() -> list[str]:
    data = _graphql(_CATEGORIES_QUERY)
    items = ((data.get("data") or {}).get("categories") or {}).get("items") or []
    ids: list[str] = []
    seen = set()
    for c in items:
        cid = str(c.get("id") or "")
        if cid not in _ROOT_SET:
            continue
        children = [str(ch["id"]) for ch in (c.get("children") or []) if ch.get("id")]
        for sub in children or [cid]:
            if sub not in seen:
                seen.add(sub)
                ids.append(sub)
    return ids or list(ROOT_CATS)


def collect(now: str, limit_cats: int | None = None) -> list[dict]:
    rows: dict[str, dict] = {}
    cids = category_ids()
    if limit_cats is not None:
        cids = cids[:limit_cats]
    for cid in cids:
        page, pages = 1, 1
        while page <= pages:
            data = _graphql(_PRODUCTS_QUERY, {"cat": cid, "page": page})
            block = ((data.get("data") or {}).get("products")) or {}
            pages = int((block.get("page_info") or {}).get("total_pages") or 1)
            for item in block.get("items") or []:
                row = to_row(item, now)
                if row:
                    rows[row["product_id"]] = row
            page += 1
            time.sleep(0.25)
    return list(rows.values())


def _self_check() -> None:
    row = to_row({
        "sku": "000000000002470207",
        "name": "Puleva leche semidesnatada 1 l",
        "ean": "8411700004250,8411700004007",
        "label_brand": "PULEVA",
        "price_text": "  ",
        "price_range": {"minimum_price": {"regular_price": {"value": 1.07}, "final_price": {"value": 0.86}}},
        "small_image": {"url": "https://cdn.hiperdino.es/catalog/product/x/000000000002470207_1.jpg"},
        "categories": [{"id": "9", "name": "Derivados lácteos y huevos", "level": 2}],
    }, "t")
    assert row["product_id"] == "000000000002470207"
    assert row["brand"] == "Puleva" and row["ean"] == "8411700004250"
    assert row["price"] == 0.86 and row["size"] == "1 l"
    assert (row["unit_price"], row["unit"]) == (0.86, "l")
    assert row["category"] == "Derivados lácteos y huevos"

    bulk = to_row({
        "sku": "123",
        "name": "Tomate pera",
        "label_brand": "IFA",
        "price_text": "El Kilo sale a 2.49 euros",
        "price_range": {"minimum_price": {"final_price": {"value": 1.25}}},
        "small_image": {"url": "https://cdn.hiperdino.es/media/catalog/product/placeholder/default/img.png"},
        "categories": [{"id": "35", "name": "Frescos", "level": 2}],
    }, "t")
    assert bulk["brand"] == "IFA" and bulk["image_url"] is None
    assert (bulk["unit_price"], bulk["unit"]) == (2.49, "kg")

    wash = to_row({
        "sku": "456",
        "name": "Detergente líquido 40 lavados",
        "price_text": "El lavado sale a 0.18 euros",
        "price_range": {"minimum_price": {"final_price": {"value": 7.20}}},
    }, "t")
    assert wash["unit_price"] is None and wash["unit"] is None
    assert to_row({"sku": "", "name": "X"}, "t") is None


def main() -> None:
    _self_check()
    now = datetime.now(timezone.utc).isoformat()
    rows = collect(now)
    print(f"HiperDino: {len(rows)} productos")
    if len(rows) < MIN_PRODUCTS:
        sys.exit("Muy pocos productos: la API ha cambiado, no se toca la tabla.")
    if "--dry-run" not in sys.argv:
        save(rows, now, STORE)
        print("Catálogo guardado.")


if __name__ == "__main__":
    main()
