"""Importa el catálogo online de Consum o BM Supermercados a Supabase.

Igual que mercadona_sync.py: nombre con formato, marca, precio, precio por
kg/l/ud y la URL de la foto oficial en public.supermarket_products. Lo lanza
cada semana .github/workflows/open-prices.yml. Uso local sin escribir:
  python scripts/consum_sync.py --dry-run
  python scripts/consum_sync.py bm --dry-run
"""

import json
import sys
import time
import urllib.request
from datetime import datetime, timezone

from catalog_utils import clean_ean, extract_size, fetch_with_retry, sanitize_unit_price
from mercadona_sync import save
from open_prices_sync import normalize

STORES = {
    "consum": "https://tienda.consum.es/api/rest/V1.0/catalog/product?limit=100&offset=",
    "bm": "https://www.online.bmsupermercados.es/api/rest/V1.0/catalog/product?limit=100&offset=",
}
HEADERS = {"User-Agent": "PrezHome/1.0 (prezhomeapp@gmail.com)"}
STORE = "consum"
MIN_PRODUCTS = 1000


def _get(api_base: str, offset: int) -> dict:
    req = urllib.request.Request(f"{api_base}{offset}", headers=HEADERS)
    with fetch_with_retry(req, timeout=60) as resp:
        return json.load(resp)


def _pick_price_value(prices: list) -> dict:
    valid = [p for p in prices if isinstance(p, dict)]
    regular = next(
        (
            p.get("value") or {}
            for p in valid
            if p.get("id") == "PRICE" and ((p.get("value") or {}).get("centAmount") or 0) > 0
        ),
        None,
    )
    offer = next(
        (
            p.get("value") or {}
            for p in valid
            if p.get("id") == "OFFER_PRICE" and ((p.get("value") or {}).get("centAmount") or 0) > 0
        ),
        None,
    )
    if offer and (regular is None or offer["centAmount"] < regular["centAmount"]):
        return offer
    if regular:
        return regular
    first = next(
        (p.get("value") or {} for p in valid if ((p.get("value") or {}).get("centAmount") or 0) > 0),
        None,
    )
    return first or ((valid[0].get("value") or {}) if valid else {})


def to_row(product: dict, now: str, store: str = STORE) -> dict | None:
    """Fila de supermarket_products para un producto de la API, o None."""
    data = product.get("productData") or {}
    # La descripción lleva el formato ("Leche Semidesnatada Brik 1 L").
    name = (data.get("description") or data.get("name") or "").strip()
    pid = str(product.get("code") or product.get("id") or "").strip()
    if not name or not pid:
        return None
    price_data = product.get("priceData") or {}
    value = _pick_price_value(price_data.get("prices") or [])
    raw_price = value.get("centAmount") or None
    price = float(raw_price) if raw_price and raw_price > 0 else None
    raw_unit_price = value.get("centUnitAmount") or None
    raw_unit = (price_data.get("unitPriceUnitType") or "").strip() or None
    price_unit_type = (price_data.get("priceUnitType") or "").strip().lower()
    if (
        price_unit_type == "kg"
        and price is not None
        and raw_unit_price is not None
        and abs(price - float(raw_unit_price)) < 0.01
    ):
        size = "1 kg"
    else:
        size = extract_size(name)
    unit_price, unit = sanitize_unit_price(price, raw_unit_price, raw_unit, size)

    # En Consum, data["imageURL"] suele dar 404 y las buenas vienen en product["media"].
    media = sorted(
        (
            m
            for m in (product.get("media") or [])
            if isinstance(m, dict) and (m.get("url") or "").strip()
        ),
        key=lambda m: (m.get("order") or 999),
    )
    image_url = (media[0]["url"].strip() if media else None) or data.get("imageURL")
    cats = product.get("categories") or [{}]
    return {
        "store": store,
        "product_id": pid,
        "name": name,
        "name_normalized": normalize(name),
        "brand": ((data.get("brand") or {}).get("name") or "").strip() or None,
        "size": size,
        "ean": clean_ean(product.get("ean")),
        # centAmount viene ya en euros, pese al nombre.
        "price": price,
        "unit_price": unit_price,
        "unit": unit,
        "image_url": image_url,
        "category": cats[0].get("name"),
        "updated_at": now,
    }


def collect(now: str, store: str = STORE) -> list[dict]:
    api_base = STORES[store]
    rows: dict[str, dict] = {}
    offset, more = 0, True
    while more:
        data = _get(api_base, offset)
        for p in data.get("products", []):
            row = to_row(p, now, store=store)
            if row:
                rows[row["product_id"]] = row
        more = bool(data.get("hasMore")) and bool(data.get("products"))
        offset += 100
        time.sleep(0.5)  # sin prisa: una petición cada medio segundo
    return list(rows.values())


def _self_check() -> None:
    row = to_row({
        "code": "7080604",
        "ean": "8410000000001",
        "productData": {"name": "Leche Semidesnatada Brik",
                        "description": "Leche Semidesnatada Brik 1 L",
                        "brand": {"name": "CONSUM"},
                        "imageURL": "https://cdn-consum.aktiosdigitalservices.com/7080604.jpg"},
        "media": [
            {"url": "https://cdn-consum.aktiosdigitalservices.com/tol/consum/media/product/img/300x300/7080604_002.jpg", "order": 2},
            {"url": "https://cdn-consum.aktiosdigitalservices.com/tol/consum/media/product/img/300x300/7080604_001.jpg", "order": 1},
        ],
        "priceData": {"prices": [{"id": "PRICE", "value": {"centAmount": 0.83,
                                                           "centUnitAmount": 0.83}}],
                      "unitPriceUnitType": "1 L"},
        "categories": [{"name": "Leche"}],
    }, "t")
    assert row["name"] == "Leche Semidesnatada Brik 1 L" and row["unit"] == "l"
    assert row["price"] == 0.83 and row["brand"] == "CONSUM"
    assert row["size"] == "1 l" and row["ean"] == "8410000000001"
    assert row["image_url"].endswith("/7080604_001.jpg")

    # Oferta + unidad por 100 ml -> €/l (antes se guardaba 0.75 / ml = ×100).
    offer_row = to_row({
        "code": "100",
        "productData": {"description": "Champú Niños 400 ml"},
        "priceData": {
            "prices": [
                {"id": "PRICE", "value": {"centAmount": 3.59, "centUnitAmount": 0.90}},
                {"id": "OFFER_PRICE", "value": {"centAmount": 2.99, "centUnitAmount": 0.75}},
            ],
            "unitPriceUnitType": "100 ml",
        },
    }, "t")
    assert offer_row["price"] == 2.99
    assert offer_row["unit_price"] == 7.5 and offer_row["unit"] == "l"
    assert offer_row["size"] == "400 ml"

    # Docena -> €/ud.
    eggs = to_row({
        "code": "200",
        "productData": {"description": "Huevos frescos 12 unidades"},
        "priceData": {
            "prices": [{"id": "PRICE", "value": {"centAmount": 2.64, "centUnitAmount": 2.64}}],
            "unitPriceUnitType": "1 Dc",
        },
    }, "t")
    assert eggs["unit_price"] == 0.22 and eggs["unit"] == "ud"

    # Granel por kg.
    bulk = to_row({
        "code": "300",
        "productData": {"description": "Nuez Cáscara Granel"},
        "priceData": {
            "prices": [{"id": "PRICE", "value": {"centAmount": 6.2, "centUnitAmount": 6.2}}],
            "priceUnitType": "kg",
            "unitPriceUnitType": "1 Kg",
        },
    }, "t")
    assert bulk["size"] == "1 kg" and bulk["unit_price"] == 6.2 and bulk["unit"] == "kg"

    bm_row = to_row({
        "code": "1330",
        "ean": "8410830001016",
        "productData": {
            "description": "Especia 50 g",
            "brand": {"name": "BM"},
            "imageURL": "https://cdn-bm.aktiosdigitalservices.com/1330_00.jpg",
        },
        "priceData": {"prices": [{"value": {"centAmount": 1.20, "centUnitAmount": 2.40}}],
                      "unitPriceUnitType": "100 GR"},
    }, "t", store="bm")
    assert bm_row["store"] == "bm" and bm_row["unit"] == "kg"
    assert bm_row["unit_price"] == 24.0
    assert bm_row["image_url"].endswith("1330_00.jpg")
    assert to_row({"code": "1"}, "t") is None


def main() -> None:
    _self_check()
    args = [a for a in sys.argv[1:] if a != "--dry-run"]
    store = args[0] if args and args[0] in STORES else STORE
    now = datetime.now(timezone.utc).isoformat()
    rows = collect(now, store=store)
    print(f"{store}: {len(rows)} productos")
    if len(rows) < MIN_PRODUCTS:
        sys.exit("Muy pocos productos: la API ha cambiado, no se toca la tabla.")
    if "--dry-run" not in sys.argv:
        save(rows, now, store)
        print("Catálogo guardado.")


if __name__ == "__main__":
    main()
