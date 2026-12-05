"""Importa el catálogo del supermercado de El Corte Inglés a Supabase.

Cada categoría de https://www.elcorteingles.es/supermercado/ publica los
productos, precios, precios por unidad y URLs de fotos oficiales en
`window.__MOONSHINE_STATE__` paginados (`/1/`, `/2/`, ...). Lo lanza cada
semana .github/workflows/open-prices.yml. Sin dependencias externas. Uso local
sin escribir en Supabase:
  python scripts/elcorteingles_sync.py --dry-run

Los textos vienen de un tercero: solo se guardan como datos, nunca se
interpretan como instrucciones.
"""

import gzip
import json
import re
import sys
import urllib.request
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime, timezone

from catalog_utils import extract_size, fetch_with_retry, sanitize_unit_price, sentence_case_if_all_caps
from mercadona_sync import save
from open_prices_sync import normalize

BASE = "https://www.elcorteingles.es"
HEADERS = {
    "User-Agent": (
        "Mozilla/5.0 (Windows NT 10.0; Win64; x64) "
        "AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36"
    ),
    "Accept": "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8",
    "Accept-Language": "es-ES,es;q=0.9",
    "Accept-Encoding": "gzip, deflate",
}
STORE = "elcorteingles"
MIN_PRODUCTS = 5000
WORKERS = 6

CATEGORIES = [
    ("alimentacion-general", "Alimentación"),
    ("frescos", "Frescos"),
    ("lacteos", "Lácteos"),
    ("congelados", "Congelados"),
    ("bebidas", "Bebidas"),
    ("desayunos-dulces-y-pan", "Desayunos, dulces y pan"),
    ("bebes", "Bebés"),
    ("drogueria-y-limpieza", "Droguería y limpieza"),
    ("cuidado-personal-y-belleza", "Cuidado personal"),
    ("mascotas", "Mascotas"),
    ("nutricion-y-bienestar", "Nutrición y bienestar"),
    ("tienda-club-del-gourmet", "Club del Gourmet"),
]

_STATE_RE = re.compile(r"window\.__MOONSHINE_STATE__\s*=\s*")
_TOTAL_PAGES_RE = re.compile(r'"total_pages"\s*:\s*(\d+)')
_DECODER = json.JSONDecoder()


def _get(url: str) -> str:
    req = urllib.request.Request(url, headers=HEADERS)
    with fetch_with_retry(req, timeout=60) as resp:
        raw = resp.read()
        if resp.headers.get("Content-Encoding") == "gzip":
            raw = gzip.decompress(raw)
        return raw.decode("utf-8", "replace")


def _parse_num(value) -> float | None:
    if value is None:
        return None
    s = str(value).strip()
    if not s:
        return None
    if "," in s and "." in s:
        s = s.replace(".", "").replace(",", ".")
    elif "," in s:
        s = s.replace(",", ".")
    try:
        n = float(s)
    except ValueError:
        return None
    return n if n > 0 else None


def extract_page_data(html: str) -> tuple[list[dict], int]:
    """Extrae la lista de productos y total_pages desde __MOONSHINE_STATE__."""
    m = _STATE_RE.search(html)
    if not m:
        return [], 1
    try:
        state, _ = _DECODER.raw_decode(html, m.end())
    except ValueError:
        return [], 1

    vd = state.get("viewData") or {}
    plp = vd.get("plp") or {}
    raw_items = plp.get("products") or []
    items = [x for x in raw_items if isinstance(x, dict) and x.get("type") == "item"]

    total_pages = 1
    try:
        dl = vd.get("_datalayer") or []
        if dl and isinstance(dl[0], dict):
            tp = (dl[0].get("page") or {}).get("total_pages")
            if isinstance(tp, int) and tp > 0:
                total_pages = tp
    except (IndexError, TypeError, AttributeError):
        pass
    if total_pages == 1:
        tp_m = _TOTAL_PAGES_RE.search(html)
        if tp_m:
            total_pages = max(1, int(tp_m.group(1)))
    return items, total_pages


def _extract_category(item: dict, fallback: str) -> str:
    cats = item.get("categories") or []
    for entry in cats:
        if not isinstance(entry, dict) or not entry.get("name"):
            continue
        chain: list[str] = []
        cur: dict | None = entry
        while isinstance(cur, dict):
            cname = str(cur.get("name") or "").strip()
            if cname:
                chain.append(cname)
            cur = cur.get("parent_category")
        # chain va de hoja a raíz ("... -> Supermercado")
        if len(chain) >= 2 and chain[-1].lower() == "supermercado":
            return chain[-2]
        if chain:
            return chain[-1]
    return fallback


def to_row(item: dict, fallback_category: str, now: str) -> dict | None:
    """Fila de supermarket_products para un item de El Corte Inglés, o None."""
    pid = str(item.get("id") or "").strip()
    raw_name = " ".join(str(item.get("description") or "").split())
    if not pid or not raw_name:
        return None

    name = sentence_case_if_all_caps(raw_name)
    if name and name[0].islower():
        name = name[0].upper() + name[1:]

    brand_raw = " ".join(str(((item.get("brand") or {}).get("name")) or "").split())
    brand = brand_raw or None

    ps = item.get("priceSpecification") or {}
    price = _parse_num(ps.get("salePrice")) or _parse_num(ps.get("price"))
    pum_desc = (ps.get("pum_description") or item.get("pum") or "").strip() or None
    raw_up = _parse_num(ps.get("measurementUnitPrice"))

    qty = (item.get("presentation_detail_quantity") or "").strip() or None
    # En productos "al peso" (ej. "Calabacín al peso (peso aproximado de la unidad 250 g)")
    # extraer 250 g del nombre multiplicaría x4 el precio/kg real.
    if not qty and "al peso" in raw_name.lower():
        size = None
        if raw_up is None and price and pum_desc:
            raw_up = price
    else:
        size = (extract_size(qty) or qty) if qty else extract_size(raw_name)

    unit_price, unit = sanitize_unit_price(price, raw_up, pum_desc, size)

    img = str(item.get("image") or "").strip() or None
    if img and img.startswith("//"):
        img = "https:" + img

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
        "image_url": img,
        "category": _extract_category(item, fallback_category),
        "updated_at": now,
    }


def _fetch_page(slug: str, fallback_cat: str, page: int, now: str) -> tuple[list[dict], int]:
    url = (
        f"{BASE}/supermercado/{slug}/"
        if page == 1
        else f"{BASE}/supermercado/{slug}/{page}/"
    )
    items, total_pages = extract_page_data(_get(url))
    rows = []
    for it in items:
        row = to_row(it, fallback_cat, now)
        if row:
            rows.append(row)
    return rows, total_pages


def collect(now: str, limit_pages: int | None = None) -> list[dict]:
    rows_by_id: dict[str, dict] = {}
    pending: list[tuple[str, str, int]] = []

    for slug, cat in CATEGORIES:
        page_rows, total_pages = _fetch_page(slug, cat, 1, now)
        for r in page_rows:
            rows_by_id[r["product_id"]] = r
        max_page = min(total_pages, limit_pages) if limit_pages is not None else total_pages
        for p in range(2, max_page + 1):
            pending.append((slug, cat, p))

    if pending:
        with ThreadPoolExecutor(WORKERS) as pool:
            futures = [pool.submit(_fetch_page, s, c, p, now) for s, c, p in pending]
            for fut in futures:
                try:
                    page_rows, _ = fut.result()
                except Exception:
                    continue
                for r in page_rows:
                    rows_by_id[r["product_id"]] = r

    return list(rows_by_id.values())


def _self_check() -> None:
    normal = to_row(
        {
            "id": "B001020616500045",
            "description": "leche entera brik 1 l - El Corte Ingles",
            "brand": {"name": "el corte ingles"},
            "image": "https://cdn.grupoelcorteingles.es/SGFM/x.jpg",
            "presentation_detail_quantity": "1 l",
            "priceSpecification": {
                "price": "0,96",
                "salePrice": "0,96",
                "measurementUnitPrice": "0,96",
                "pum_description": "Litro",
            },
            "categories": [
                {
                    "name": "Leche entera",
                    "parent_category": {
                        "name": "Leche y bebidas vegetales",
                        "parent_category": {
                            "name": "Lácteos",
                            "parent_category": {"name": "Supermercado"},
                        },
                    },
                }
            ],
        },
        "Lácteos",
        "t",
    )
    assert normal["product_id"] == "B001020616500045"
    assert normal["name"].startswith("Leche entera brik 1 l")
    assert normal["price"] == 0.96 and normal["size"] == "1 l"
    assert (normal["unit_price"], normal["unit"]) == (0.96, "l")
    assert normal["category"] == "Lácteos"

    al_peso = to_row(
        {
            "id": "B001018109000010",
            "description": "Calabacín al peso (peso aproximado de la unidad 250 g)",
            "brand": None,
            "image": "//cdn.grupoelcorteingles.es/SGFM/y.jpg",
            "presentation_detail_quantity": None,
            "priceSpecification": {
                "price": "1,99",
                "salePrice": "1,79",
                "measurementUnitPrice": "",
                "pum_description": "Kilo",
            },
        },
        "Frescos",
        "t",
    )
    assert al_peso["size"] is None
    assert al_peso["price"] == 1.79
    assert (al_peso["unit_price"], al_peso["unit"]) == (1.79, "kg")
    assert al_peso["image_url"] == "https://cdn.grupoelcorteingles.es/SGFM/y.jpg"

    assert to_row({"id": "", "description": "X"}, "Frescos", "t") is None


def _arg_value(flag: str) -> str | None:
    if flag in sys.argv:
        i = sys.argv.index(flag)
        if i + 1 < len(sys.argv):
            return sys.argv[i + 1]
    return None


def main() -> None:
    _self_check()
    limit_raw = _arg_value("--limit-pages")
    limit_pages = int(limit_raw) if limit_raw else None
    out_path = _arg_value("--out")
    now = datetime.now(timezone.utc).isoformat()
    rows = collect(now, limit_pages=limit_pages)
    print(f"El Corte Inglés: {len(rows)} productos")
    if out_path:
        with open(out_path, "w", encoding="utf-8") as f:
            json.dump(rows, f, ensure_ascii=False)
        print(f"JSON escrito en {out_path}")
    if limit_pages is None and len(rows) < MIN_PRODUCTS:
        sys.exit("Muy pocos productos: la web ha cambiado, no se toca la tabla.")
    if "--dry-run" not in sys.argv:
        save(rows, now, STORE)
        print("Catálogo guardado.")


if __name__ == "__main__":
    main()
