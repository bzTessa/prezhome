"""Importa a Supabase las fichas públicas de producto de un súper con web.

Muchas tiendas online publican en su sitemap todas sus fichas de producto y
cada ficha lleva un bloque JSON-LD de schema.org (nombre, marca, precio,
foto). Este script lee las fichas del súper indicado (ver STORES) con pocas
peticiones a la vez y guarda lo mismo que mercadona_sync.py en
public.supermarket_products. Solo fichas que el robots.txt permite. Lo lanza
cada semana .github/workflows/open-prices.yml. Uso local sin escribir:
  python scripts/jsonld_sync.py ahorramas --dry-run
"""

import gzip
import html
import json
import re
import sys
import urllib.request
import urllib.robotparser
from concurrent.futures import ThreadPoolExecutor
from datetime import datetime, timezone
from urllib.parse import urljoin

from catalog_utils import (
    clean_ean,
    extract_size,
    fetch_with_retry,
    normalize_unit_price,
    sanitize_unit_price,
)
from mercadona_sync import save
from open_prices_sync import normalize

HEADERS = {"User-Agent": "Mozilla/5.0 (PrezHome; prezhomeapp@gmail.com)"}
WORKERS = 6
MIN_PRODUCTS = 500

# súper -> (índice o sitemap, regex de fichas a leer). Si el índice tiene
# sitemaps "-product", solo se leen esos; si es un urlset directo, se filtra.
STORES = {
    "ahorramas": (
        "https://www.ahorramas.com/sitemap_index.xml",
        r"^https://www\.ahorramas\.com/.+-\d+\.html$",
    ),
    "aldi": (
        "https://www.aldi.es/.aldi-nord-sitemap.xml",
        r"^https://www\.aldi\.es/producto/.+\.html$",
    ),
    "pingodoce": (
        "https://www.pingodoce.pt/home/sitemap_index.xml",
        r"/home/produtos/(?!higiene|livraria|casa-e|animais|promocoes)[^/]+/",
    ),
    "auchan": (
        "https://www.auchan.pt/sitemap_index.xml",
        r"/pt/(alimentacao|bebidas-e-garrafeira|produtos-frescos|"
        r"limpeza-e-cuidados-do-lar|biologicos-e-alternativas)/",
    ),
    "carrefour_it": (
        "https://www.carrefour.it/sitemap_index.xml",
        r"^https://www\.carrefour\.it/p/.+\.html$",
    ),
    "coop_it": (
        "https://www.easycoop.com/sitemap/sitemap.xml",
        r"^https://www\.easycoop\.com/.+-\d{5,}\.html$",
    ),
    "konzum": (
        "https://www.konzum.hr/sitemap_products.xml",
        r"^https://www\.konzum\.hr/web/products/",
    ),
}


def _get(url: str) -> str:
    req = urllib.request.Request(url, headers=HEADERS)
    with fetch_with_retry(req, timeout=60) as resp:
        body = resp.read()
    if body[:2] == b"\x1f\x8b":
        body = gzip.decompress(body)
    return body.decode("utf-8", "replace")


def _locs(xml: str) -> list[str]:
    return [html.unescape(u) for u in re.findall(r"<loc>\s*([^<\s]+)\s*</loc>", xml)]


def product_urls(index: str, pattern: str) -> list[str]:
    host = re.match(r"https://[^/]+", index).group(0)
    robots = urllib.robotparser.RobotFileParser()
    robots.parse(_get(f"{host}/robots.txt").splitlines())
    xml = _get(index)
    if "<sitemapindex" in xml:
        sitemaps = _locs(xml)
        prod_sitemaps = [s for s in sitemaps if "-product" in s]
        urls = [
            u
            for sitemap in (prod_sitemaps or sitemaps)
            for u in _locs(_get(sitemap))
            if re.search(pattern, u)
        ]
    else:
        urls = [u for u in _locs(xml) if re.search(pattern, u)]
    return [u for u in dict.fromkeys(urls) if robots.can_fetch(HEADERS["User-Agent"], u)]


def product_ld(page: str) -> dict | None:
    """El bloque JSON-LD de tipo Product de una ficha, o None."""
    for block in re.findall(
        r"<script[^>]*application/ld\+json[^>]*>(.*?)</script>", page, re.S
    ):
        try:
            data = json.loads(block.strip())
        except ValueError:
            continue
        items = data if isinstance(data, list) else data.get("@graph", [data])
        for item in items:
            if isinstance(item, dict) and "Product" in str(item.get("@type")):
                return item
    return None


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


def unit_price_of(page: str) -> tuple[float, str] | None:
    """Precio por kilo/litro/unidad que pinta la ficha, o None. Ahorramás:
    "2,49&euro;/Kg"; Aldi: "kg<!-- --> =<!-- --> 1.23"; Auchan: "19.47 &euro;/Kg"."""
    page = page.replace("<!-- -->", "")
    m = re.search(
        r'unit-price-per-unit grey">\s*([\d.,]+)\s*(?:&euro;|€)\s*/\s*([^<\n]+)',
        page,
    )
    if m:
        value, unit = m.group(1), m.group(2)
    else:
        m = re.search(
            r'tag__marker--base-price"[^>]*>\s*([^=<]*?)\s*=\s*([\d.,]+)\s*<',
            page,
        )
        if m:
            unit, value = m.group(1), m.group(2)
            if not unit.strip():
                return None
        else:
            m = re.search(
                r'auc-measures--price-per-unit"[^>]*>\s*([\d.,]+)\s*(?:&euro;|€)\s*/\s*([^<\n]+)',
                page,
            ) or re.search(
                r'Cijena za j\.m\.:\s*<strong>\s*([\d.,]+)\s*(?:&euro;|€)\s*/\s*([^<\n]+)',
                page,
            ) or re.search(
                r'(?<![\d.,])([\d.,]+)\s*(?:&euro;|€)\s*/\s*(kg|l|lt|pz|kom|100\s*g|100\s*ml)\b',
                page,
                re.I,
            )
            if not m:
                return None
            value, unit = m.group(1), m.group(2)
    num = _parse_num(value)
    norm_up, norm_u = normalize_unit_price(num, html.unescape(unit))
    if norm_up is not None and norm_u is not None:
        return norm_up, norm_u
    return None


def size_of(page: str) -> str | None:
    """Tamaño del envase que pinta la ficha (Aldi / Pingo Doce), o None."""
    m = re.search(r'tag__marker--salesunit"[^>]*>\s*([^<]+?)\s*<', page)
    if m:
        raw_su = re.sub(r"\s+", " ", html.unescape(m.group(1))).strip(" /")
        if re.search(r"precio\s*kg|/\s*kg\b", raw_su, re.I):
            return "1 kg"
        if re.search(r"\bunidad\s*$", raw_su, re.I):
            cleaned = re.sub(r"\s*(?:/\s*)?unidad\s*$", "", raw_su, flags=re.I).strip(" /")
            return cleaned or None
    m_pd = re.search(r'<h1 class="product-unit-measure"[^>]*>\s*([^<]+?)\s*</h1>', page)
    if m_pd:
        cleaned = re.sub(r"\s+", " ", html.unescape(m_pd.group(1))).strip()
        return cleaned or None
    return None


def unit_price_from_size(price: float | None, size: str | None) -> tuple[float, str] | None:
    """€/kg, €/l o €/ud a partir del precio y un tamaño como "400 g"."""
    from catalog_utils import unit_price_from_size as _calc

    return _calc(price, size)


def to_row(store: str, url: str, page: str, now: str) -> dict | None:
    """Fila de supermarket_products para una ficha de producto, o None."""
    p = product_ld(page)
    name = html.unescape(str((p or {}).get("name") or "")).strip()
    if not name:
        return None
    brand = p.get("brand")
    brand = (brand.get("name") if isinstance(brand, dict) else brand) or None
    offers = p.get("offers")
    offer = (offers[0] if isinstance(offers, list) and offers else offers) or {}
    try:
        price = float(offer.get("price") or offer.get("lowPrice"))
    except (TypeError, ValueError, AttributeError):
        price = None
    image = p.get("image")
    image = image[0] if isinstance(image, list) and image else image
    if isinstance(image, dict):
        image = image.get("url")
    pid = str(p.get("sku") or p.get("productID") or url.rstrip("/").rsplit("/", 1)[-1])
    ean = clean_ean(p.get("gtin13") or p.get("gtin") or p.get("gtin14"))
    size = size_of(page) or extract_size(name)
    per = unit_price_of(page)
    unit_price, unit = sanitize_unit_price(
        price,
        per[0] if per else None,
        per[1] if per else None,
        size,
    )
    return {
        "store": store,
        "product_id": pid,
        "name": name,
        "name_normalized": normalize(name),
        "brand": html.unescape(str(brand)).strip() if brand else None,
        "size": size,
        "ean": ean,
        "price": price,
        "unit_price": unit_price,
        "unit": unit,
        "image_url": urljoin(url, image) if isinstance(image, str) and image else None,
        "category": p.get("category") if isinstance(p.get("category"), str) else None,
        "updated_at": now,
    }


def _row_or_none(store: str, url: str, now: str) -> dict | None:
    try:
        return to_row(store, url, _get(url), now)
    except Exception:  # una ficha caída no tumba el catálogo
        return None


def collect(store: str, now: str) -> list[dict]:
    urls = product_urls(*STORES[store])
    with ThreadPoolExecutor(WORKERS) as pool:
        rows = pool.map(lambda u: _row_or_none(store, u, now), urls)
    return list({r["product_id"]: r for r in rows if r}.values())


def _self_check() -> None:
    page = (
        '<script type="application/ld+json">{"@context":"https://schema.org",'
        '"@type":"Product","sku":"52360","name":"Pimentón picante 75g",'
        '"brand":{"@type":"Brand","name":"Vega Cáceres"},'
        '"image":["/on/a.jpg"],'
        '"offers":{"@type":"Offer","price":"2.35"}}</script>'
    )
    row = to_row("ahorramas", "https://www.ahorramas.com/x-52360.html", page, "t")
    assert row["product_id"] == "52360" and row["price"] == 2.35
    assert row["size"] == "75 g" and (row["unit_price"], row["unit"]) == (31.33, "kg")
    assert row["brand"] == "Vega Cáceres" and row["image_url"] == "https://www.ahorramas.com/on/a.jpg"
    graph = '<script type="application/ld+json">{"@graph":[{"@type":"WebPage"},' \
        '{"@type":"Product","name":"Leite","gtin13":"8412345678901","offers":[{"price":0.9}]}]}</script>'
    g_row = to_row("auchan", "https://x/1.html", graph, "t")
    assert g_row["price"] == 0.9 and g_row["ean"] == "8412345678901"
    assert to_row("auchan", "https://x/1.html", "<html></html>", "t") is None
    # Ahorramás: lo que se vende a peso trae su precio por kilo o por 100g.
    kilo = (
        page.replace("Pimentón picante 75g", "Tomate ensalada")
        .replace('"2.35"', '"2.49"')
        .replace(
            "</script>",
            '</script><span class="unit-price-per-unit grey">\n 2,49&euro;/Kg\n</span>',
        )
    )
    k_row = to_row("ahorramas", "https://www.ahorramas.com/x-1.html", kilo, "t")
    assert (k_row["unit_price"], k_row["unit"]) == (2.49, "kg")
    assert unit_price_of('unit-price-per-unit grey">0,96&euro;/LITRO') == (0.96, "l")
    assert unit_price_of('unit-price-per-unit grey">1,20&euro;/100g') == (12.0, "kg")
    # Aldi: tamaño del envase, granel y unidades 100 g.
    aldi = page.replace(
        "</script>",
        '</script><span class="tag__marker tag__marker--salesunit">400 g unidad</span>',
    ).replace('"2.35"', '"0.49"')
    a_row = to_row("aldi", "https://www.aldi.es/producto/x.html", aldi, "t")
    assert a_row["size"] == "400 g" and (a_row["unit_price"], a_row["unit"]) == (1.22, "kg")
    assert unit_price_from_size(1.03, "1 l") == (1.03, "l")
    assert unit_price_from_size(1.0, "pack 4") is None
    aldi_kg = '<span class="tag__marker tag__marker--salesunit" data-testid="x">750 g  aprox. / unidad</span>' \
        '<span class="tag__marker tag__marker--base-price" data-testid="y">kg<!-- --> =<!-- --> <!-- -->7.85</span>'
    assert size_of(aldi_kg) == "750 g aprox." and unit_price_of(aldi_kg) == (7.85, "kg")
    aldi_bulk = (
        page.replace("Pimentón picante 75g", "Tomate pera")
        .replace(
            "</script>",
            '</script><span class="tag__marker tag__marker--salesunit">precio kg (a granel)</span>'
            '<span class="tag__marker tag__marker--base-price">= 2.35</span>',
        )
    )
    b_row = to_row("aldi", "https://www.aldi.es/producto/b.html", aldi_bulk, "t")
    assert b_row["size"] == "1 kg" and (b_row["unit_price"], b_row["unit"]) == (2.35, "kg")
    assert unit_price_of('<span class="tag__marker--base-price">100 g = 0.95</span>') == (9.5, "kg")
    # Pingo Doce & Auchan PT
    pd = (
        page.replace("Pimentón picante 75g", "Azeite Virgem")
        .replace('"2.35"', '"3.00"')
        .replace("</script>", '</script><h1 class="product-unit-measure">0.75 L</h1>')
    )
    pd_row = to_row("pingodoce", "https://www.pingodoce.pt/home/produtos/x.html", pd, "t")
    assert pd_row["size"] == "0.75 L" and (pd_row["unit_price"], pd_row["unit"]) == (4.0, "l")
    au = (
        page.replace("Pimentón picante 75g", "Queijo")
        .replace('"2.35"', '"3.89"')
        .replace("</script>", '</script><span class="auc-measures--price-per-unit">19.47 &euro;/Kg</span>')
    )
    au_row = to_row("auchan", "https://www.auchan.pt/pt/alimentacao/x.html", au, "t")
    assert (au_row["unit_price"], au_row["unit"]) == (19.47, "kg")


def main() -> None:
    _self_check()
    store = sys.argv[1]
    now = datetime.now(timezone.utc).isoformat()
    rows = collect(store, now)
    print(f"{store}: {len(rows)} productos")
    if len(rows) < MIN_PRODUCTS:
        sys.exit("Muy pocos productos: la web ha cambiado, no se toca la tabla.")
    if "--dry-run" in sys.argv:
        print(rows[:3])
    else:
        save(rows, now, store)
        print("Catálogo guardado.")


if __name__ == "__main__":
    main()
