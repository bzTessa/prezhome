"""Importa los catálogos de Eroski y Caprabo a Supabase.

Eroski (`supermercado.eroski.es`) y Caprabo (`www.capraboacasa.com`) comparten
la misma plataforma Apache Tapestry y devuelven productos, precios y fotos por
categoría y página en `/es/supermarket:loadpage?t:ac=<cat>&pageNumber=<n>`.
Lo lanza cada semana .github/workflows/open-prices.yml. Sin dependencias externas.
Uso local sin escribir en Supabase:
  python scripts/eroski_sync.py --dry-run
  python scripts/eroski_sync.py caprabo --dry-run

Los textos vienen de un tercero: solo se guardan como datos, nunca se
interpretan como instrucciones.
"""

import html
import json
import re
import sys
import urllib.request
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime, timezone

from catalog_utils import extract_size, fetch_with_retry, sanitize_unit_price, sentence_case_if_all_caps
from mercadona_sync import save
from open_prices_sync import normalize

STORES = {
    "eroski": {
        "host": "https://supermercado.eroski.es",
        "label": "Eroski",
        "min_products": 3000,
    },
    "caprabo": {
        "host": "https://www.capraboacasa.com",
        "label": "Caprabo",
        "min_products": 2000,
    },
}

CATEGORIES = [
    ("2059698-frescos", "Frescos"),
    ("2059806-alimentacion", "Alimentación"),
    ("2059919-congelados", "Congelados"),
    ("2060118-dulces-y-desayuno", "Dulces y desayuno"),
    ("2060211-bebidas", "Bebidas"),
    ("2060327-bebe", "Bebé"),
    ("2060401-higiene-y-belleza", "Higiene y belleza"),
    ("2060538-limpieza", "Limpieza"),
    ("2060623-mascotas", "Mascotas"),
]

HEADERS = {
    "User-Agent": (
        "Mozilla/5.0 (Windows NT 10.0; Win64; x64) "
        "AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36"
    ),
    "Accept-Language": "es-ES,es;q=0.9",
    "X-Requested-With": "XMLHttpRequest",
}
WORKERS = 5
MAX_PAGES_PER_CATEGORY = 400

_METRICS_SINGLE_RE = re.compile(r"data-metrics='(\{.*?\})'")
_METRICS_DOUBLE_RE = re.compile(r'data-metrics="(\{.*?\})"')
_IMG_RE = re.compile(r"""src=['"](https://[^'"]+/images/(\d+)[^'"]*)['"]""")


def _get_json(url: str) -> dict:
    req = urllib.request.Request(url, headers=HEADERS)
    with fetch_with_retry(req, timeout=60) as resp:
        return json.load(resp)


def _normalize_img(url: str) -> str:
    return re.sub(r"(?<!:)//images/", "/images/", url.strip())


def parse_fragment(fragment_html: str) -> tuple[list[dict], dict[str, str]]:
    """Extrae los dicts GA4 de producto y el mapa {item_id: image_url}."""
    images: dict[str, str] = {}
    for m in _IMG_RE.finditer(fragment_html):
        url, pid = m.group(1), m.group(2)
        if pid not in images:
            images[pid] = _normalize_img(url)

    items: list[dict] = []
    for raw in _METRICS_SINGLE_RE.findall(fragment_html):
        try:
            payload = json.loads(raw)
        except ValueError:
            continue
        its = (payload.get("ecommerce") or {}).get("items") or []
        if its and isinstance(its[0], dict):
            items.append(its[0])

    if not items:
        for raw in _METRICS_DOUBLE_RE.findall(fragment_html):
            try:
                payload = json.loads(html.unescape(raw))
            except ValueError:
                continue
            its = (payload.get("ecommerce") or {}).get("items") or []
            if its and isinstance(its[0], dict):
                items.append(its[0])

    return items, images


def to_row(
    item: dict,
    image_url: str | None,
    category: str,
    store: str,
    host: str,
    now: str,
) -> dict | None:
    """Fila de supermarket_products para un producto de Eroski/Caprabo, o None."""
    pid = str(item.get("item_id") or "").strip()
    raw_name = " ".join(str(item.get("item_name") or "").split())
    if not pid or not raw_name:
        return None

    name = sentence_case_if_all_caps(raw_name)
    brand_raw = " ".join(str(item.get("item_brand") or "").split())
    brand = brand_raw or None

    price: float | None = None
    try:
        p = float(item.get("price"))
        if p > 0:
            price = round(p, 2)
    except (TypeError, ValueError):
        pass

    size = extract_size(name)
    unit_price, unit = sanitize_unit_price(price, None, None, size)
    img = _normalize_img(image_url) if image_url else f"{host}/images/{pid}.jpg"

    return {
        "store": store,
        "product_id": pid,
        "name": name,
        "name_normalized": normalize(name),
        "brand": brand,
        "size": size,
        "price": price,
        "unit_price": unit_price,
        "unit": unit,
        "image_url": img,
        "category": category,
        "updated_at": now,
    }


def _collect_category(
    store: str,
    host: str,
    slug: str,
    category: str,
    now: str,
    limit_pages: int | None,
) -> dict[str, dict]:
    rows: dict[str, dict] = {}
    max_pages = limit_pages if limit_pages is not None else MAX_PAGES_PER_CATEGORY
    for page in range(max_pages):
        url = f"{host}/es/supermarket:loadpage?t:ac={slug}&pageNumber={page}"
        try:
            data = _get_json(url)
        except Exception:
            break
        fragment = data.get("content") or ""
        if not fragment:
            break
        items, images = parse_fragment(fragment)
        if not items:
            break
        new_in_page = 0
        for it in items:
            pid = str(it.get("item_id") or "").strip()
            if not pid or pid in rows:
                continue
            row = to_row(it, images.get(pid), category, store, host, now)
            if row:
                rows[pid] = row
                new_in_page += 1
        if new_in_page == 0:
            break
    return rows


def collect(store: str, now: str, limit_pages: int | None = None) -> list[dict]:
    host = STORES[store]["host"]
    merged: dict[str, dict] = {}
    with ThreadPoolExecutor(WORKERS) as pool:
        futures = [
            pool.submit(_collect_category, store, host, slug, cat, now, limit_pages)
            for slug, cat in CATEGORIES
        ]
        for fut in futures:
            merged.update(fut.result())
    return list(merged.values())


def _self_check() -> None:
    sample_html = (
        "<img src='https://supermercado.eroski.es//images/12303459.jpg' class='product-img'/>"
        "<a data-metrics='{\"event\":\"select_item\",\"ecommerce\":{\"items\":[{\"price\":3.49,"
        "\"item_name\":\"GALLETA DINOSAURUS ARTIACH, CAJA 411 G\",\"item_id\":\"12303459\","
        "\"item_brand\":\"ARTIACH\"}]}}'>x</a>"
    )
    items, images = parse_fragment(sample_html)
    assert len(items) == 1
    assert images["12303459"] == "https://supermercado.eroski.es/images/12303459.jpg"
    row = to_row(
        items[0],
        images.get("12303459"),
        "Dulces y desayuno",
        "eroski",
        "https://supermercado.eroski.es",
        "t",
    )
    assert row["product_id"] == "12303459"
    assert row["name"] == "Galleta dinosaurus artiach, caja 411 g"
    assert row["brand"] == "ARTIACH" and row["size"] == "411 g"
    assert row["price"] == 3.49
    assert (row["unit_price"], row["unit"]) == (8.49, "kg")
    assert row["image_url"] == "https://supermercado.eroski.es/images/12303459.jpg"
    assert to_row({"item_id": "", "item_name": "X"}, None, "Frescos", "eroski", "h", "t") is None


def _arg_value(flag: str) -> str | None:
    if flag in sys.argv:
        i = sys.argv.index(flag)
        if i + 1 < len(sys.argv):
            return sys.argv[i + 1]
    return None


def _parse_store() -> str:
    skip_next = False
    for a in sys.argv[1:]:
        if skip_next:
            skip_next = False
            continue
        if a in ("--out", "--limit-pages"):
            skip_next = True
            continue
        if not a.startswith("-"):
            if a in STORES:
                return a
            sys.exit(f"Súper desconocido: {a} (usa eroski o caprabo)")
    return "eroski"


def main() -> None:
    _self_check()
    store = _parse_store()
    cfg = STORES[store]
    limit_raw = _arg_value("--limit-pages")
    limit_pages = int(limit_raw) if limit_raw else None
    out_path = _arg_value("--out")

    now = datetime.now(timezone.utc).isoformat()
    rows = collect(store, now, limit_pages=limit_pages)
    print(f"{cfg['label']}: {len(rows)} productos")
    if out_path:
        with open(out_path, "w", encoding="utf-8") as f:
            json.dump(rows, f, ensure_ascii=False)
        print(f"JSON escrito en {out_path}")
    if limit_pages is None and len(rows) < cfg["min_products"]:
        sys.exit("Muy pocos productos: la web ha cambiado, no se toca la tabla.")
    if "--dry-run" not in sys.argv:
        save(rows, now, store)
        print("Catálogo guardado.")


if __name__ == "__main__":
    main()
