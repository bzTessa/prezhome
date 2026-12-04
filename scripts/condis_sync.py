"""Importa el catálogo de Condis compra online a Supabase.

Condis publica todas sus fichas en https://compraonline.condis.es/sitemap.xml
(unas 7.800 en castellano) con el precio, €/kg o €/L, marca y categoría en
Next.js RSC (`productInformation`) y foto oficial en cdn.condis.es. Requiere
cookies de sesión en las peticiones HTTP. Lo lanza cada semana
.github/workflows/open-prices.yml. Uso local sin escribir:
  python scripts/condis_sync.py --dry-run
"""

import http.cookiejar
import json
import re
import sys
import urllib.parse
import urllib.request
import urllib.robotparser
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime, timezone

from catalog_utils import (
    extract_size,
    fetch_with_retry,
    sanitize_unit_price,
    sentence_case_if_all_caps,
)
from mercadona_sync import save
from open_prices_sync import normalize

BASE = "https://compraonline.condis.es"
SITEMAP = f"{BASE}/sitemap.xml"
ROBOTS = f"{BASE}/robots.txt"
HEADERS = {
    "User-Agent": "Mozilla/5.0 (PrezHome; prezhomeapp@gmail.com)",
    "Accept-Language": "es-ES,es;q=0.9",
}
STORE = "condis"
MIN_PRODUCTS = 1000
WORKERS = 6


def _safe_url(url: str) -> str:
    p = urllib.parse.urlsplit(url)
    return urllib.parse.urlunsplit((
        p.scheme,
        p.netloc,
        urllib.parse.quote(p.path, safe="/:@!$&'()*+,;="),
        p.query,
        p.fragment,
    ))


def _make_opener():
    cj = http.cookiejar.CookieJar()
    return urllib.request.build_opener(urllib.request.HTTPCookieProcessor(cj))


def _get(url: str, opener) -> str:
    req = urllib.request.Request(_safe_url(url), headers=HEADERS)
    with fetch_with_retry(req, timeout=60, opener=opener) as resp:
        return resp.read().decode("utf-8", "replace")


def _parse_num(value: str) -> float | None:
    s = value.strip()
    if "," in s and "." in s:
        s = s.replace(".", "").replace(",", ".")
    elif "," in s:
        s = s.replace(",", ".")
    try:
        return float(s)
    except ValueError:
        return None


def product_urls(opener) -> list[str]:
    robots = urllib.robotparser.RobotFileParser()
    try:
        robots.parse(_get(ROBOTS, opener).splitlines())
    except Exception:
        robots = None
    xml = _get(SITEMAP, opener)
    urls = [
        u
        for u in re.findall(r"<loc>\s*([^<\s]+)\s*</loc>", xml)
        if "/p/" in u and u.endswith("/es_ES")
    ]
    unique = list(dict.fromkeys(urls))
    if robots is None:
        return unique
    return [u for u in unique if robots.can_fetch(HEADERS["User-Agent"], u)]


def extract_page_info(page: str) -> tuple[dict, str | None] | None:
    """Extrae el objeto productInformation y parentCategoryName de una ficha RSC."""
    chunks: list[str] = []
    for m in re.finditer(r'self\.__next_f\.push\(\[\d+,"((?:\\.|[^"\\])*)"\]\)', page):
        try:
            chunks.append(json.loads('"' + m.group(1) + '"'))
        except ValueError:
            continue
    joined = "\n".join(chunks) if chunks else page
    m = re.search(r'"productInformation"\s*:\s*', joined)
    if not m:
        return None
    try:
        info, _ = json.JSONDecoder().raw_decode(joined, m.end())
    except ValueError:
        return None
    if not isinstance(info, dict):
        return None
    cat = None
    cat_m = re.search(r'"parentCategoryName"\s*:\s*', joined)
    if cat_m:
        try:
            raw_cat, _ = json.JSONDecoder().raw_decode(joined, cat_m.end())
            if isinstance(raw_cat, str):
                cat = raw_cat
        except ValueError:
            pass
    return info, cat


def to_row(info: dict, parent_cat: str | None, now: str) -> dict | None:
    """Fila de supermarket_products para productInformation de Condis, o None."""
    pid = str(info.get("ID") or "").strip()
    raw_desc = " ".join(str(info.get("description") or "").split())
    if not pid or not raw_desc:
        return None

    name = sentence_case_if_all_caps(raw_desc)
    brand_raw = " ".join(str(info.get("brand") or "").split())
    brand = None if not brand_raw or brand_raw.lower() == "sin marca" else brand_raw

    sale = info.get("sale_price")
    lst = info.get("list_price")
    price: float | None = None
    if (
        isinstance(sale, (int, float))
        and sale > 0
        and (info.get("on_sale") or not lst or sale < lst)
    ):
        price = round(float(sale) / 100, 2)
    elif isinstance(lst, (int, float)) and lst > 0:
        price = round(float(lst) / 100, 2)
    elif isinstance(sale, (int, float)) and sale > 0:
        price = round(float(sale) / 100, 2)

    size = extract_size(raw_desc)
    raw_up = None
    raw_unit = None
    um_price = (info.get("um_price") or "").strip()
    if um_price:
        m = re.search(r"([\d.,]+)\s*€\s*/\s*(.+)", um_price)
        if m:
            raw_up = _parse_num(m.group(1))
            raw_unit = m.group(2).strip()
    unit_price, unit = sanitize_unit_price(price, raw_up, raw_unit, size)

    category = (parent_cat or info.get("parent_category_description") or "").strip() or None
    return {
        "store": STORE,
        "product_id": pid,
        "name": name,
        "name_normalized": normalize(name),
        "brand": brand,
        "size": size,
        "price": price,
        "unit_price": unit_price,
        "unit": unit,
        "image_url": f"https://cdn.condis.es/fit-in/268x255/es/products/{pid}.jpg",
        "category": category,
        "updated_at": now,
    }


def _row_or_none(url: str, now: str, opener) -> dict | None:
    try:
        extracted = extract_page_info(_get(url, opener))
        if not extracted:
            return None
        return to_row(extracted[0], extracted[1], now)
    except Exception:
        return None


def collect(now: str, limit: int | None = None) -> list[dict]:
    opener = _make_opener()
    urls = product_urls(opener)
    if limit is not None:
        urls = urls[:limit]
    with ThreadPoolExecutor(WORKERS) as pool:
        rows = pool.map(lambda u: _row_or_none(u, now, opener), urls)
    return list({r["product_id"]: r for r in rows if r}.values())


def _self_check() -> None:
    payload = json.dumps({
        "parentCategoryName": "Alimentación",
        "productInformation": {
            "ID": "102284",
            "brand": "Olis Castello",
            "description": "ACEITE VIRGEN EXTRA OLI CASTELLÓ SELECCIÓN 500 ML",
            "parent_category_description": "Aceite de oliva virgen",
            "list_price": 549,
            "sale_price": 485,
            "on_sale": True,
            "um_price": "      9,70€/Litro",
        },
    })
    escaped = json.dumps(payload)
    html = f"<script>self.__next_f.push([1,{escaped}])</script>"
    info, pcat = extract_page_info(html)
    row = to_row(info, pcat, "t")
    assert row["product_id"] == "102284"
    assert row["name"] == "Aceite virgen extra oli castelló selección 500 ml"
    assert row["brand"] == "Olis Castello" and row["category"] == "Alimentación"
    assert row["price"] == 4.85 and row["size"] == "500 ml"
    assert (row["unit_price"], row["unit"]) == (9.7, "l")
    assert row["image_url"] == "https://cdn.condis.es/fit-in/268x255/es/products/102284.jpg"

    reg = to_row({
        "ID": "813113",
        "brand": "Sin Marca",
        "description": "BOLETUS 100% CEPS BOLSA 20 G",
        "list_price": 665,
        "sale_price": 0,
        "on_sale": False,
        "um_price": "332,50€/Kilo",
    }, "Frescos", "t")
    assert reg["brand"] is None and reg["price"] == 6.65
    assert (reg["unit_price"], reg["unit"]) == (332.5, "kg")
    assert reg["category"] == "Frescos"
    assert to_row({"ID": "", "description": "X"}, None, "t") is None


def main() -> None:
    _self_check()
    now = datetime.now(timezone.utc).isoformat()
    rows = collect(now)
    print(f"Condis: {len(rows)} productos")
    if len(rows) < MIN_PRODUCTS:
        sys.exit("Muy pocos productos: la web ha cambiado, no se toca la tabla.")
    if "--dry-run" not in sys.argv:
        save(rows, now, STORE)
        print("Catálogo guardado.")


if __name__ == "__main__":
    main()
