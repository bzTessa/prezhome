"""Completa el catálogo de Lidl España con productos de Open Food Facts.

La web de Lidl España solo publica unas 800 fichas de comida (no vende
online), así que faltan muchos productos de sus marcas. En Open Food Facts
la gente sube fotos y datos de esos productos: aquí se buscan los vendidos
en España en Lidl o con marcas propias de Lidl, y se guardan en
supermarket_products con store "lidl" y product_id "off:<código>", sin
precio (OFF no tiene; el precio sigue saliendo de las fichas y de los
tickets). Así el buscador de Lidl, las fotos y el escáner los encuentran.

- Lo que ya está en las fichas oficiales (mismo código de barras) no se
  duplica: si a la ficha oficial le falta el formato, se le pone el de OFF.
- lidl_sync.py no borra las filas "off:"; este script borra las suyas que
  ya no salen en OFF.
- Datos de Open Food Facts bajo licencia ODbL; fotos CC BY-SA.

Lo lanza cada semana .github/workflows/open-prices.yml después de Lidl.
Uso local sin escribir:
  python scripts/lidl_off_sync.py --dry-run
"""

import json
import os
import sys
import time
import urllib.parse
import urllib.request
from datetime import datetime, timezone

from catalog_utils import (
    clean_ean,
    extract_size,
    fetch_with_retry,
    sanitize_unit_price,
    sentence_case_if_all_caps,
)
from mercadona_sync import _rest
from open_prices_sync import normalize

STORE = "lidl"
PREFIX = "off:"
SEARCH = "https://search.openfoodfacts.org/search"
HEADERS = {"User-Agent": "PrezHome/1.0 (catalog sync; openfoodfacts)"}
PAGE_SIZE = 100
MAX_PAGES = 100  # el buscador no pasa de 10.000 resultados
PAUSE = 1.0  # segundos entre páginas: OFF pide no machacar su API
MIN_PRODUCTS = 50
# Producto que nadie ha tocado en tantos años seguramente ya no se vende.
MAX_AGE_YEARS = 5
# Marcas propias de Lidl (etiquetas de marca de OFF, "xx:<marca>"). Con el filtro de país, una de
# estas marcas basta aunque nadie haya puesto la tienda.
LIDL_BRANDS = [
    "milbona", "snack-day", "deluxe", "freshona", "realvalle", "chef-select",
    "combino", "solevita", "belbake", "pikok", "alesto", "bellarom",
    "fin-carre", "vitasia", "italiamo", "sondey", "crownfield", "baresa",
    "mcennedy", "gelatelli", "favorina", "dulano", "nixe", "ocean-sea",
    "golden-seafood", "primadonna", "duc-de-coeur", "trattoria-alfredo",
    "lupilu", "oaklands", "perlenbacher", "cimarosa", "argus", "linessa",
    "bon-gelati", "tastino", "kania",
]
FIELDS = ",".join([
    "code", "product_name_es", "product_name", "lang", "brands", "quantity",
    "image_front_small_url", "image_front_url", "last_modified_t",
])


def query() -> str:
    # Campos del índice de search-a-licious: countries, stores, brands
    # (los *_tags de la API antigua dan 400).
    brands = " OR ".join(f'brands:"xx:{b}"' for b in LIDL_BRANDS)
    return f'countries:"en:spain" AND (stores:"lidl" OR {brands})'


def _get_json(url: str) -> dict:
    req = urllib.request.Request(url, headers=HEADERS)
    with fetch_with_retry(req, timeout=60) as resp:
        return json.load(resp)


def search_pages() -> list[dict]:
    hits: list[dict] = []
    for page in range(1, MAX_PAGES + 1):
        params = {"q": query(), "langs": "es", "page": page,
                  "page_size": PAGE_SIZE, "fields": FIELDS}
        data = _get_json(f"{SEARCH}?{urllib.parse.urlencode(params)}")
        batch = data.get("hits") or []
        hits += batch
        if page == 1:
            print(f"OFF dice que hay {data.get('count')} productos ({data.get('page_count')} páginas)")
        if not batch or page >= (data.get("page_count") or 0):
            break
        time.sleep(PAUSE)
    return hits


def _text(v) -> str | None:
    s = " ".join(str(v).split()) if v is not None else ""
    return s or None


def _first_brand(brands) -> str | None:
    if isinstance(brands, list):
        brands = brands[0] if brands else None
    elif isinstance(brands, str):
        brands = brands.split(",")[0]
    b = _text(brands)
    if b and b.startswith("xx:"):  # etiqueta: "xx:chef-select" -> "Chef Select"
        b = b[3:].replace("-", " ")
    return b.title() if b and (b.isupper() or b.islower()) else b


def _size(quantity: str | None) -> str | None:
    if not quantity:
        return None
    return extract_size(quantity) or (quantity if len(quantity) <= 20 else None)


def to_row(hit: dict, now: str, oldest: float) -> dict | None:
    """Fila de supermarket_products para un producto de OFF, o None si no
    sirve (sin código, nombre o foto, o sin tocar en años)."""
    ean = clean_ean(hit.get("code"))
    # Solo nombres en español: uno en alemán no lo encuentra nadie al buscar.
    name = _text(hit.get("product_name_es")) or (
        _text(hit.get("product_name")) if hit.get("lang") == "es" else None)
    image = _text(hit.get("image_front_small_url")) or _text(hit.get("image_front_url"))
    if not (ean and name and image):
        return None
    if (hit.get("last_modified_t") or 0) < oldest:
        return None
    name = sentence_case_if_all_caps(name)
    brand = _first_brand(hit.get("brands"))
    size = _size(_text(hit.get("quantity")))
    flat = normalize(name).replace(" ", "")
    parts = [name]
    if brand and normalize(brand).replace(" ", "") not in flat:
        parts.append(brand)
    if size and normalize(size).replace(" ", "") not in flat:
        parts.append(size)
    full = " ".join(parts)
    return {
        "store": STORE,
        "product_id": f"{PREFIX}{ean}",
        "name": full,
        "name_normalized": normalize(full),
        "brand": brand,
        "size": size,
        "ean": ean,
        "image_url": image,
        "updated_at": now,
    }


def _select(path: str) -> list[dict]:
    url = os.environ["SUPABASE_URL"].rstrip("/")
    key = os.environ["SUPABASE_SERVICE_ROLE_KEY"]
    out: list[dict] = []
    for offset in range(0, 100_000, 1000):
        req = urllib.request.Request(
            f"{url}/rest/v1/{path}&limit=1000&offset={offset}",
            headers={"apikey": key, "Authorization": f"Bearer {key}"},
        )
        with fetch_with_retry(req, timeout=120) as resp:
            rows = json.load(resp)
        out += rows
        if len(rows) < 1000:
            break
    return out


def official_rows() -> list[dict]:
    """Fichas de la web de Lidl (no las "off:")."""
    return _select(
        f"supermarket_products?select=product_id,ean,size,price,image_url"
        f"&store=eq.{STORE}&product_id=not.like.{PREFIX}*&order=product_id"
    )


def plan(rows: list[dict], official: list[dict]) -> tuple[list[dict], list[tuple[str, dict]]]:
    """(filas nuevas de OFF, arreglos de fichas oficiales). Un producto que ya
    tiene ficha oficial no se repite: solo se le completa formato o foto."""
    by_ean = {o["ean"]: o for o in official if o.get("ean")}
    # El mismo producto sale en OFF con varios códigos (cambios de envase):
    # uno por nombre, mejor el que trae formato.
    new: dict[str, dict] = {}
    fixes: dict[str, dict] = {}
    for r in rows:
        o = by_ean.get(r["ean"])
        if o is None:
            key = r["name_normalized"]
            if key not in new or (r["size"] and not new[key]["size"]):
                new[key] = r
            continue
        patch: dict = {}
        if not o.get("size") and r["size"]:
            patch["size"] = r["size"]
            unit_price, unit = sanitize_unit_price(o.get("price"), None, None, r["size"])
            if unit_price:
                patch.update(unit_price=unit_price, unit=unit)
        if not o.get("image_url"):
            patch["image_url"] = r["image_url"]
        if patch:
            fixes[o["product_id"]] = patch
    return list(new.values()), list(fixes.items())


def save(rows: list[dict], fixes: list[tuple[str, dict]], now: str) -> None:
    for i in range(0, len(rows), 500):
        _rest("POST", "supermarket_products?on_conflict=store,product_id", rows[i:i + 500])
    for product_id, patch in fixes:
        pid = urllib.parse.quote(product_id)
        _rest("PATCH", f"supermarket_products?store=eq.{STORE}&product_id=eq.{pid}", patch)
    stamp = now.replace("+", "%2B")
    _rest("DELETE", f"supermarket_products?store=eq.{STORE}"
          f"&product_id=like.{PREFIX}*&updated_at=lt.{stamp}")


def _self_check() -> None:
    hit = {
        "code": "4056489123456", "product_name_es": "YOGUR GRIEGO NATURAL",
        "brands": ["xx:milbona", "xx:lidl"], "quantity": "4 x 125 g",
        "image_front_small_url": "https://images.openfoodfacts.org/images/products/405/648/912/3456/front_es.3.200.jpg",
        "last_modified_t": 2_000_000_000,
    }
    row = to_row(hit, "t", 0)
    assert row["product_id"] == "off:4056489123456" and "price" not in row
    assert row["name"] == "Yogur griego natural Milbona 4 x 125 g", row["name"]
    assert row["brand"] == "Milbona" and row["size"] == "4 x 125 g"
    assert row["name_normalized"] == "yogur griego natural milbona 4 x 125 g"
    assert to_row(dict(hit, image_front_small_url=None), "t", 0) is None
    assert to_row(dict(hit, code="2269780000000"), "t", 0) is None  # peso variable
    assert to_row(dict(hit, product_name_es="", product_name="Joghurt"), "t", 0) is None
    assert to_row(dict(hit, product_name_es="", product_name="Yogur", lang="es"), "t", 0)
    assert _first_brand(["xx:chef-select"]) == "Chef Select" and _first_brand("MILBONA,Lidl") == "Milbona"
    assert to_row(dict(hit, last_modified_t=10), "t", 100) is None
    # La marca o el formato ya en el nombre no se repiten.
    row2 = to_row(dict(hit, product_name_es="Milbona yogur 500g", quantity="500 g"), "t", 0)
    assert row2["name"] == "Milbona yogur 500g", row2["name"]
    official = [{"product_id": "11000881", "ean": "4056489123456", "size": None,
                 "price": 2.0, "image_url": "https://www.lidl.es/a.png"},
                {"product_id": "11000882", "ean": "20099763", "size": "1 kg",
                 "price": 1.0, "image_url": "x"}]
    other = dict(row, product_id="off:20099763", ean="20099763")
    third = dict(row, product_id="off:8480000000000", ean="8480000000000")
    twin = dict(third, product_id="off:8480000000001", ean="8480000000001", size=None)
    new, fixes = plan([twin, row, other, third, third], official)
    assert new == [third], new
    assert fixes == [("11000881", {"size": "4 x 125 g", "unit_price": 4.0, "unit": "kg"})], fixes
    assert 'stores:"lidl"' in query() and 'brands:"xx:milbona"' in query()


def main() -> None:
    _self_check()
    now = datetime.now(timezone.utc).isoformat()
    oldest = time.time() - MAX_AGE_YEARS * 365 * 86400
    hits = search_pages()
    rows = [r for r in (to_row(h, now, oldest) for h in hits) if r]
    print(f"Open Food Facts: {len(hits)} productos de Lidl en España, "
          f"{len(rows)} con código, nombre, foto y recientes")
    if len(rows) < MIN_PRODUCTS:
        sys.exit("Muy pocos productos: el buscador de OFF ha cambiado, no se toca la tabla.")
    have_db = bool(os.environ.get("SUPABASE_URL") and os.environ.get("SUPABASE_SERVICE_ROLE_KEY"))
    official = official_rows() if have_db else []
    new, fixes = plan(rows, official)
    print(f"Fichas oficiales: {len(official)}; nuevos de OFF: {len(new)}; "
          f"fichas oficiales completadas: {len(fixes)}")
    if "--dry-run" in sys.argv or not have_db:
        for r in new[:20]:
            print(" ", r["name"], "|", r["image_url"])
        for f in fixes[:5]:
            print("  arreglo", f)
        return
    save(new, fixes, now)
    print("Catálogo de Lidl completado.")


if __name__ == "__main__":
    main()
