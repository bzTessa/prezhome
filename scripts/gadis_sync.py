"""Importa el catálogo de Gadis online (gadisline.com) a Supabase.

Gadis publica cada categoría en Next.js (`__NEXT_DATA__`) con todos sus
productos: nombre, marca, precio, precio con tarjeta Gadis, precio por
kilo/litro/docena, categoría y foto oficial (storage.gadisline.com). Solo
lee URLs en castellano permitidas por robots.txt. Lo lanza cada semana
.github/workflows/open-prices.yml. Uso local sin escribir:
  python scripts/gadis_sync.py --dry-run
"""

import html
import json
import re
import sys
import urllib.parse
import urllib.request
import urllib.robotparser
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime, timezone

from catalog_utils import extract_size, fetch_with_retry, sanitize_unit_price
from mercadona_sync import save
from open_prices_sync import normalize

BASE = "https://www.gadisline.com"
SITEMAP = f"{BASE}/sitemaps/sitemap_categorias.xml"
HEADERS = {"User-Agent": "Mozilla/5.0 (PrezHome; prezhomeapp@gmail.com)"}
STORE = "gadis"
MIN_PRODUCTS = 2000
WORKERS = 4


def _get(url: str) -> str:
    req = urllib.request.Request(url, headers=HEADERS)
    with fetch_with_retry(req, timeout=60) as resp:
        return resp.read().decode("utf-8", "replace")


def category_urls() -> list[str]:
    robots = urllib.robotparser.RobotFileParser(f"{BASE}/robots.txt")
    robots.read()
    xml = _get(SITEMAP)
    es_urls = [
        html.unescape(u)
        for u in re.findall(r"<loc>\s*([^<\s]+)\s*</loc>", xml)
        if "/gl/" not in u and robots.can_fetch(HEADERS["User-Agent"], u)
    ]
    unique = list(dict.fromkeys(es_urls))
    paths = [urllib.parse.urlsplit(u).path.strip("/") for u in unique]
    deeper = {p for p in paths if "/" in p}
    selected: list[str] = []
    for u, p in zip(unique, paths):
        if "/" in p or not any(d.startswith(f"{p}/") for d in deeper):
            selected.append(u)
    return selected


def _es_text(entries) -> str | None:
    if isinstance(entries, str):
        return entries.strip() or None
    if not isinstance(entries, list):
        return None
    for lang in ("ES", "es"):
        for item in entries:
            if isinstance(item, dict) and item.get("language") == lang:
                val = (item.get("value") or "").strip()
                if val:
                    return val
    for item in entries:
        if isinstance(item, dict):
            val = (item.get("value") or "").strip()
            if val:
                return val
    return None


def _extract_products(node, out: list[dict]) -> None:
    if isinstance(node, dict):
        if "product_code" in node and "price" in node:
            out.append(node)
            return
        for v in node.values():
            _extract_products(v, out)
    elif isinstance(node, list):
        for v in node:
            _extract_products(v, out)


def page_products(page: str) -> list[dict]:
    m = re.search(r'<script id="__NEXT_DATA__"[^>]*>(.*?)</script>', page, re.S)
    if not m:
        return []
    try:
        nd = json.loads(m.group(1))
    except ValueError:
        return []
    pp = ((nd.get("props") or {}).get("pageProps")) or {}
    out: list[dict] = []
    _extract_products(pp, out)
    return out


def _top_category(item: dict) -> str | None:
    cats = [c for c in (item.get("categories") or []) if isinstance(c, dict)]
    cats.sort(key=lambda c: c.get("level") or 99)
    for c in cats:
        txt = _es_text(c.get("descriptions_translate")) or (c.get("name") or "").strip()
        if txt:
            return txt
    cat = item.get("category")
    if isinstance(cat, dict):
        return _es_text(cat.get("descriptions_translate")) or (cat.get("name") or "").strip() or None
    return None


def to_row(item: dict, now: str) -> dict | None:
    """Fila de supermarket_products para un producto de __NEXT_DATA__, o None."""
    pid = str(item.get("product_code") or "").strip()
    name = _es_text(item.get("commercial_description"))
    if not pid or not name:
        return None
    name = " ".join(name.split())

    try:
        raw_price = float(item["price"])
    except (TypeError, ValueError, KeyError):
        raw_price = None
    price = raw_price if raw_price and raw_price > 0 else None

    fid = item.get("fidelity_offer_price")
    member_price = None
    try:
        if fid is not None and price is not None and 0 < float(fid) < price:
            member_price = round(float(fid), 2)
    except (TypeError, ValueError):
        member_price = None

    brand = (item.get("brand_description") or "").strip()
    if not brand and isinstance(item.get("brand"), dict):
        brand = (item["brand"].get("name") or item["brand"].get("description") or "").strip()

    size = extract_size(name)
    suffix = _es_text(item.get("price_kilo_litre_suffix"))
    unit_price, unit = sanitize_unit_price(
        price,
        item.get("price_kilo_litre"),
        suffix,
        size,
    )

    img_obj = item.get("image")
    if not isinstance(img_obj, dict):
        imgs = item.get("images") or []
        img_obj = imgs[0] if imgs and isinstance(imgs[0], dict) else {}
    image_url = (img_obj.get("image_thumbnails") or img_obj.get("image") or "").strip() or None

    return {
        "store": STORE,
        "product_id": pid,
        "name": name,
        "name_normalized": normalize(name),
        "brand": brand or None,
        "size": size,
        "price": price,
        "member_price": member_price,
        "unit_price": unit_price,
        "unit": unit,
        "image_url": image_url,
        "category": _top_category(item),
        "updated_at": now,
    }


def _page_rows(url: str, now: str) -> list[dict]:
    try:
        return [r for p in page_products(_get(url)) if (r := to_row(p, now))]
    except Exception:
        return []


def collect(now: str, limit_cats: int | None = None) -> list[dict]:
    urls = category_urls()
    if limit_cats is not None:
        urls = urls[:limit_cats]
    rows: dict[str, dict] = {}
    with ThreadPoolExecutor(WORKERS) as pool:
        for batch in pool.map(lambda u: _page_rows(u, now), urls):
            for r in batch:
                rows[r["product_id"]] = r
    return list(rows.values())


def _self_check() -> None:
    nd = {
        "props": {
            "pageProps": {
                "pageData": {
                    "sections": [{
                        "elements": [{
                            "product_code": 7451102,
                            "commercial_description": [{"language": "ES", "value": "Huevos DOÑA YEMA M 12 unidades"}],
                            "brand_description": "DOÑA YEMA",
                            "price": 2.85,
                            "price_kilo_litre": 2.85,
                            "price_kilo_litre_suffix": [{"language": "ES", "value": "la docena"}],
                            "fidelity_offer_price": 2.50,
                            "categories": [
                                {"level": 1, "descriptions_translate": [{"language": "ES", "value": "Alimentación"}]},
                            ],
                            "image": {
                                "image": "https://storage.gadisline.com/catalog/big",
                                "image_thumbnails": "https://storage.gadisline.com/catalog/thumb",
                            },
                        }],
                    }],
                },
            },
        },
    }
    html_page = f'<script id="__NEXT_DATA__" type="application/json">{json.dumps(nd)}</script>'
    prods = page_products(html_page)
    assert len(prods) == 1
    row = to_row(prods[0], "t")
    assert row["product_id"] == "7451102"
    assert row["name"] == "Huevos DOÑA YEMA M 12 unidades"
    assert row["brand"] == "DOÑA YEMA" and row["size"] == "12 ud"
    assert (row["price"], row["member_price"]) == (2.85, 2.50)
    assert (row["unit_price"], row["unit"]) == (0.24, "ud")
    assert row["image_url"] == "https://storage.gadisline.com/catalog/thumb"
    assert row["category"] == "Alimentación"
    assert to_row({"product_code": "", "price": 1.0}, "t") is None


def main() -> None:
    _self_check()
    now = datetime.now(timezone.utc).isoformat()
    rows = collect(now)
    print(f"Gadis: {len(rows)} productos")
    if len(rows) < MIN_PRODUCTS:
        sys.exit("Muy pocos productos: la web ha cambiado, no se toca la tabla.")
    if "--dry-run" not in sys.argv:
        save(rows, now, STORE)
        print("Catálogo guardado.")


if __name__ == "__main__":
    main()
