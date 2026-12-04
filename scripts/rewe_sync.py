"""Importa el catálogo de la tienda online de REWE (Alemania) a Supabase.

Igual que mercadona_sync.py: nombre, marca, tamaño, precio, precio por
kg/l/ud, EAN y la URL de la foto oficial usando la tienda pública de recogida
por defecto. Lo lanza cada semana .github/workflows/open-prices.yml. Uso local
sin escribir:
  python scripts/rewe_sync.py --dry-run
"""

import json
import sys
import time
import urllib.parse
import urllib.request
from datetime import datetime, timezone

from catalog_utils import clean_ean, extract_size, fetch_with_retry, sanitize_unit_price
from mercadona_sync import save
from open_prices_sync import normalize

API = "https://shop.rewe.de/api/products"
HEADERS = {"User-Agent": "Mozilla/5.0 (PrezHome; prezhomeapp@gmail.com)"}
STORE = "rewe"
DEFAULT_MARKET = "4040421"
# Categorías de la tienda (sin las temáticas, que repiten productos).
CATEGORIES = [
    "obst-gemuese", "fleisch-wurst-fisch", "kaese-eier-molkerei",
    "tiefkuehlkost", "backwaren-cerealien-aufstriche", "kochen-backen",
    "oele-sossen-gewuerze", "fertiggerichte-konserven", "suesses-salziges",
    "kaffee-tee-kakao", "getraenke-genussmittel", "drogerie-gesundheit",
    "baby-kind", "kueche-haushalt",
]
MIN_PRODUCTS = 5000


def _get(params: dict) -> dict:
    url = f"{API}?{urllib.parse.urlencode(params)}"
    req = urllib.request.Request(url, headers=HEADERS)
    with fetch_with_retry(req, timeout=60) as resp:
        return json.load(resp)


def to_row(product: dict, now: str) -> dict | None:
    """Fila de supermarket_products para un producto de la API, o None."""
    name = (product.get("productName") or "").strip()
    pid = str(product.get("id") or "").strip()
    if not name or not pid:
        return None
    images = (product.get("media") or {}).get("images") or []
    image = images[0]["_links"]["self"]["href"] if images else None
    path = (product.get("_embedded") or {}).get("categoryPath") or ""
    brand = ((product.get("brand") or {}).get("name") or "").strip()

    articles = (product.get("_embedded") or {}).get("articles") or []
    art = articles[0] if articles and isinstance(articles[0], dict) else {}
    ean = clean_ean(art.get("gtin"))
    pricing = ((art.get("_embedded") or {}).get("listing") or {}).get("pricing") or {}

    raw_price = pricing.get("currentRetailPrice")
    price = (
        round(float(raw_price) / 100, 2)
        if isinstance(raw_price, (int, float)) and raw_price > 0
        else None
    )
    grammage = (pricing.get("grammage") or "").strip()
    gram_head = grammage.split("(", 1)[0].strip()
    size = extract_size(gram_head) or extract_size(name) or (gram_head or None)

    base_price = pricing.get("basePrice")
    base_unit = pricing.get("baseUnit") or {}
    raw_up = None
    raw_unit = None
    if (
        isinstance(base_price, (int, float))
        and base_price > 0
        and isinstance(base_unit, dict)
        and base_unit
    ):
        u_key, u_qty = next(iter(base_unit.items()))
        raw_up = float(base_price) / 100
        raw_unit = f"{u_qty} {u_key}" if u_qty and u_qty != 1 else str(u_key)
    unit_price, unit = sanitize_unit_price(price, raw_up, raw_unit, size)

    return {
        "store": STORE,
        "product_id": pid,
        "name": name,
        "name_normalized": normalize(name),
        "brand": brand or None,
        "size": size,
        "ean": ean,
        "price": price,
        "unit_price": unit_price,
        "unit": unit,
        "image_url": image,
        "category": path.split("/")[0] or None,
        "updated_at": now,
    }


def collect(now: str) -> list[dict]:
    rows: dict[str, dict] = {}
    for slug in CATEGORIES:
        page, pages = 1, 1
        # shortcut: la API corta en 10.000 productos por consulta (solo afecta
        # a bebidas); si faltaran, recorrer sus subcategorías.
        while page <= pages:
            data = _get({
                "categorySlug": slug,
                "objectsPerPage": 250,
                "page": page,
                "serviceTypes": "PICKUP",
                "market": DEFAULT_MARKET,
            })
            pages = data.get("pagination", {}).get("totalPages", 1)
            for p in (data.get("_embedded") or {}).get("products", []):
                row = to_row(p, now)
                if row:
                    rows[row["product_id"]] = row
            page += 1
            time.sleep(1.0)  # evita 429 en runners compartidos
    return list(rows.values())


def _self_check() -> None:
    row = to_row({
        "id": "7043234", "productName": "REWE Bio Gouda Scheiben 200g",
        "brand": {"name": "REWE Bio"},
        "media": {"images": [{"_links": {"self": {
            "href": "https://img.rewe-static.de/7043234/x.png"}}}]},
        "_embedded": {
            "categoryPath": "Obst & Gemüse/Frisches Gemüse/",
            "articles": [{
                "gtin": "4070308053219",
                "_embedded": {"listing": {"pricing": {
                    "currentRetailPrice": 199,
                    "basePrice": 995,
                    "baseUnit": {"KG": 1},
                    "grammage": "200g (1 kg = 9,95 €)",
                }}},
            }],
        },
    }, "t")
    assert row["brand"] == "REWE Bio" and row["category"] == "Obst & Gemüse"
    assert row["image_url"].endswith("x.png")
    assert row["price"] == 1.99 and row["unit_price"] == 9.95 and row["unit"] == "kg"
    assert row["size"] == "200 g" and row["ean"] == "4070308053219"
    no_price = to_row({"id": "2", "productName": "Test 500g"}, "t")
    assert no_price["price"] is None and no_price["size"] == "500 g"
    assert to_row({"id": "1"}, "t") is None


def main() -> None:
    _self_check()
    now = datetime.now(timezone.utc).isoformat()
    rows = collect(now)
    print(f"REWE: {len(rows)} productos")
    if len(rows) < MIN_PRODUCTS:
        sys.exit("Muy pocos productos: la API ha cambiado, no se toca la tabla.")
    if "--dry-run" not in sys.argv:
        save(rows, now, STORE)
        print("Catálogo guardado.")


if __name__ == "__main__":
    main()
