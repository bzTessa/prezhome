"""Importa el catálogo de dm (Bosnia en KM y Alemania en EUR) a Supabase.

Usa la API pública de búsqueda de product-search.services.dmtech.com filtrando
por cada categoría del facet `categoryNames` (para no chocar con el tope de
1.000 productos por consulta). Uso:
  python scripts/dm_sync.py ba
  python scripts/dm_sync.py de --dry-run
"""

import json
import re
import sys
import time
import urllib.error
import urllib.parse
import urllib.request
from datetime import datetime, timezone

from catalog_utils import clean_ean, extract_size, fetch_with_retry, sanitize_unit_price
from mercadona_sync import save
from open_prices_sync import normalize

API = "https://product-search.services.dmtech.com/{country}/search/crawl"
HEADERS = {"User-Agent": "Mozilla/5.0 (PrezHome; prezhomeapp@gmail.com)"}
COUNTRIES = {"ba": "dm_ba", "de": "dm_de"}
MIN_PRODUCTS = 2000
CATEGORY_PAUSE = 8.0
RATE_LIMIT_PAUSE = 180


def _get(country: str, params: dict) -> dict:
    qs = urllib.parse.urlencode(params, quote_via=urllib.parse.quote)
    url = f"{API.format(country=country)}?{qs}"
    req = urllib.request.Request(url, headers=HEADERS)
    with fetch_with_retry(req, timeout=60, retries=5) as resp:
        return json.load(resp)


def _parse_num(text: str | None) -> float | None:
    if not text:
        return None
    m = re.search(r"(\d+(?:[.,]\d+)?)", str(text).replace("\xa0", " "))
    if not m:
        return None
    n = float(m.group(1).replace(",", "."))
    return round(n, 2) if n > 0 else None


def _parse_tile_info(infos: list[str] | None) -> tuple[str | None, float | None, str | None]:
    """Extrae (size, raw_unit_price, raw_unit) de '0,6 kg (26,58 € je 1 kg)'."""
    for raw in infos or []:
        s = str(raw).replace("\xa0", " ").strip()
        if not s:
            continue
        head = s.split("(", 1)[0].strip()
        size = extract_size(head) or (head if re.search(r"\d", head) else None)
        m = re.search(
            r"\(\s*([\d.,]+)\s*(?:€|KM|EUR|BAM)\s+(?:je|za|pro)\s+([^)]+)\)",
            s,
            re.I,
        )
        if m:
            return size, _parse_num(m.group(1)), m.group(2).strip().rstrip(".")
        if size:
            return size, None, None
    return None, None, None


def to_row(store: str, product: dict, category: str | None, now: str) -> dict | None:
    """Fila de supermarket_products para un producto de dm, o None."""
    pid = str(product.get("dan") or "").strip()
    name = (product.get("title") or "").strip()
    if not pid or not name:
        return None
    tile = product.get("tileData") or {}
    brand = (
        (product.get("brandName") or "").strip()
        or ((tile.get("brand") or {}).get("name") or "").strip()
        or None
    )
    price_block = tile.get("price") or {}
    cur = ((price_block.get("price") or {}).get("current") or {}).get("value")
    price = _parse_num(cur)
    size_info, raw_up, raw_u = _parse_tile_info(price_block.get("tileInfos"))
    size = size_info or extract_size(name)
    unit_price, unit = sanitize_unit_price(price, raw_up, raw_u, size)
    images = tile.get("images") or []
    img = (images[0].get("tileSrc") if images and isinstance(images[0], dict) else None)
    return {
        "store": store,
        "product_id": pid,
        "name": name,
        "name_normalized": normalize(name),
        "brand": brand,
        "size": size,
        "ean": clean_ean(product.get("gtin")),
        "price": price,
        "unit_price": unit_price,
        "unit": unit,
        "image_url": img if isinstance(img, str) and img.startswith("http") else None,
        "category": category,
        "updated_at": now,
    }


def collect(country: str, store: str, now: str) -> list[dict]:
    first = _get(country, {"pageSize": 50, "currentPage": 0})
    cat_facet = next(
        (f for f in first.get("facets") or [] if f.get("key") == "categoryNames"),
        None,
    )
    cats = [v["name"] for v in (cat_facet or {}).get("values") or [] if v.get("name")]
    rows: dict[str, dict] = {}
    for p in first.get("products") or []:
        row = to_row(store, p, None, now)
        if row:
            rows[row["product_id"]] = row
    params = lambda c: {"pageSize": 1000, "currentPage": 0, "categoryNames": c}
    for idx, cname in enumerate(cats, 1):
        # dm corta con 429 hacia la categoría 25 si vamos más deprisa.
        time.sleep(CATEGORY_PAUSE)
        try:
            data = _get(country, params(cname))
        except urllib.error.HTTPError as e:
            if e.code == 400:
                continue
            if e.code != 429:
                raise
            # Límite de peticiones: una pausa larga y otro intento. Si sigue,
            # el error sube y no se toca la tabla.
            print(f"  {store}: 429 en {cname}, espero {RATE_LIMIT_PAUSE} s", flush=True)
            time.sleep(RATE_LIMIT_PAUSE)
            data = _get(country, params(cname))
        for p in data.get("products") or []:
            row = to_row(store, p, cname, now)
            if row:
                rows[row["product_id"]] = row
        if idx % 25 == 0 or idx == len(cats):
            print(f"  {store}: {idx}/{len(cats)} categorías, {len(rows)} productos", flush=True)
    return list(rows.values())


def _self_check() -> None:
    row = to_row(
        "dm_ba",
        {
            "dan": 1006977,
            "gtin": 4066447668773,
            "brandName": "Profissimo",
            "title": "Spužvasta krpa, 5 kom.",
            "tileData": {
                "price": {
                    "price": {"current": {"value": "2,25\xa0KM"}},
                    "tileInfos": ["5 kom. (0,45\xa0KM za 1 kom.)"],
                },
                "images": [{"tileSrc": "https://products.dm-static.com/x"}],
            },
        },
        "Kućanstvo",
        "t",
    )
    assert row["product_id"] == "1006977" and row["price"] == 2.25
    assert (row["unit_price"], row["unit"]) == (0.45, "ud")
    assert row["ean"] == "4066447668773" and row["brand"] == "Profissimo"
    de = to_row(
        "dm_de",
        {
            "dan": 1617230,
            "gtin": 4062300478862,
            "brandName": "HiPP",
            "title": "Anfangsmilch Pre, 600 g",
            "tileData": {
                "price": {
                    "price": {"current": {"value": "15,95\xa0€"}},
                    "tileInfos": ["0,6 kg (26,58\xa0€ je 1 kg)"],
                }
            },
        },
        "Baby",
        "t",
    )
    assert de["price"] == 15.95 and (de["unit_price"], de["unit"]) == (26.58, "kg")


def main() -> None:
    _self_check()
    country = sys.argv[1].lower()
    if country not in COUNTRIES:
        sys.exit(f"País no soportado: {country} (usa: {', '.join(COUNTRIES)})")
    store = COUNTRIES[country]
    now = datetime.now(timezone.utc).isoformat()
    rows = collect(country, store, now)
    print(f"{store}: {len(rows)} productos")
    if len(rows) < MIN_PRODUCTS:
        sys.exit("Muy pocos productos: la API ha cambiado, no se toca la tabla.")
    if "--dry-run" in sys.argv:
        print(rows[:3])
    else:
        save(rows, now, store)
        print("Catálogo guardado.")


if __name__ == "__main__":
    main()
