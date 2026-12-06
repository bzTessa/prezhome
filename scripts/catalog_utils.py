"""Utilidades compartidas para normalizar catálogos de supermercados.

Solo biblioteca estándar de Python para que cualquier script en `scripts/`
pueda importarlo en GitHub Actions sin instalar dependencias.
"""

import re
import time
import urllib.error
import urllib.parse
import urllib.request
import urllib.robotparser

from open_prices_sync import normalize

_TRANSIENT_HTTP = {429, 502, 503, 504}
_RETRY_DELAYS = (2, 5, 12)

_KG_UNITS = {"kg", "kilo", "kilos", "el kilo", "1 kg", "1 kilo"}
_L_UNITS = {"l", "l.", "lt", "litro", "litros", "el litro", "1 l", "1 litro"}
_UD_UNITS = {
    "ud",
    "uds",
    "u",
    "u.",
    "un",
    "un.",
    "unidad",
    "unidades",
    "la unidad",
    "1 u",
    "1 u.",
    "1 ud",
    "1 un",
    "pieza",
    "piezas",
    "st",
    "stuck",
    "1 st",
    "1 stuck",
    "1 stk",
    "pz",
    "1 pz",
    "pezzo",
    "pezzi",
    "kom",
    "1 kom",
}
_100G_UNITS = {
    "100 g",
    "100g",
    "100 gr",
    "100gr",
    "100 grs",
    "100 gramos",
    "los 100 g",
    "los 100 gr",
    "100 g.",
}
_100ML_UNITS = {"100 ml", "100ml", "los 100 ml", "100 ml."}
_10ML_UNITS = {"10 ml", "10ml"}
_DOZEN_UNITS = {"dc", "1 dc", "docena", "la docena", "1 docena"}


def _fmt_qty(value: float) -> str:
    if value == int(value):
        return str(int(value))
    return f"{value:.3f}".rstrip("0").rstrip(".")


def _norm_unit_text(raw_unit: str) -> str:
    # normalize() quita acentos y pasa a minúsculas; conservamos el punto final
    # solo para distinguir "u." o "100 g." con limpieza uniforme.
    text = normalize(raw_unit)
    return " ".join(text.split())


def normalize_unit_price(
    unit_price: float | None,
    raw_unit: str | None,
) -> tuple[float | None, str | None]:
    """Convierte cualquier precio unitario a €/kg, €/l o €/ud."""
    if unit_price is None or not raw_unit:
        return None, None
    try:
        up = float(unit_price)
    except (TypeError, ValueError):
        return None, None
    if up <= 0:
        return None, None

    u = _norm_unit_text(raw_unit)
    if not u:
        return None, None

    if u in _KG_UNITS:
        return round(up, 2), "kg"
    if u in _L_UNITS:
        return round(up, 2), "l"
    if u in _UD_UNITS:
        return round(up, 2), "ud"
    if u in _100G_UNITS:
        return round(up * 10, 2), "kg"
    if u in _100ML_UNITS:
        return round(up * 10, 2), "l"
    if u in _10ML_UNITS:
        return round(up * 100, 2), "l"
    if u in _DOZEN_UNITS:
        return round(up / 12, 2), "ud"
    if u in {"g", "gr"}:
        return (round(up * 1000, 2), "kg") if up < 0.25 else (None, None)
    if u == "ml":
        return (round(up * 1000, 2), "l") if up < 0.25 else (None, None)
    return None, None


def _canon_measure_unit(raw: str) -> str:
    u = raw.lower()
    if u.startswith("gr") or u == "g":
        return "g"
    if u.startswith("litro") or u in ("l", "lt"):
        return "l"
    return u


def extract_size(text: str | None) -> str | None:
    """Extrae el formato del envase de un nombre o etiqueta ("6 x 125 g", "500 g", "12 ud")."""
    if not text:
        return None
    s = " ".join(text.split())
    unit_pat = r"(kg|gr?s?|ml|cl|litros?|lt|l)\b"

    multi = re.search(
        rf"(?<![a-zA-Z0-9.,])(\d+)\s*[x×]\s*(\d+(?:[.,]\d+)?)\s*{unit_pat}",
        s,
        re.I,
    )
    if multi:
        count = int(multi.group(1))
        qty = float(multi.group(2).replace(",", "."))
        if count > 0 and qty > 0:
            return f"{count} x {_fmt_qty(qty)} {_canon_measure_unit(multi.group(3))}"

    single = re.search(
        rf"(?<![a-zA-Z0-9.,])(\d+(?:[.,]\d+)?)\s*{unit_pat}",
        s,
        re.I,
    )
    if single:
        qty = float(single.group(1).replace(",", "."))
        if qty > 0:
            return f"{_fmt_qty(qty)} {_canon_measure_unit(single.group(2))}"

    count_m = re.search(
        r"(?<![a-zA-Z0-9.,])(\d+)\s*(?:uds?\.?|unidades|unid\.?|huevos|piezas)\b",
        s,
        re.I,
    )
    if count_m:
        n = int(count_m.group(1))
        if n > 0:
            return f"{n} ud"
    return None


def unit_price_from_size(
    price: float | None,
    size: str | None,
) -> tuple[float, str] | None:
    """Calcula €/kg, €/l o €/ud a partir del precio y el tamaño ("400 g", "6 x 125 g", "12 ud")."""
    if not price or price <= 0 or not size:
        return None
    s = size.strip().lower()
    factors = {"kg": 1.0, "g": 1000.0, "l": 1.0, "ml": 1000.0, "cl": 100.0}
    unit_pat = r"(kg|gr?s?|ml|cl|litros?|lt|l)\b"

    multi = re.search(rf"(\d+)\s*[x×]\s*(\d+(?:[.,]\d+)?)\s*{unit_pat}", s)
    if multi:
        count = int(multi.group(1))
        qty = float(multi.group(2).replace(",", "."))
        u = _canon_measure_unit(multi.group(3))
        if count > 0 and qty > 0 and u in factors:
            amount = (count * qty) / factors[u]
            base = "kg" if u in ("kg", "g") else "l"
            return round(price / amount, 2), base

    single = re.search(rf"(\d+(?:[.,]\d+)?)\s*{unit_pat}", s)
    if single:
        qty = float(single.group(1).replace(",", "."))
        u = _canon_measure_unit(single.group(2))
        if qty > 0 and u in factors:
            amount = qty / factors[u]
            base = "kg" if u in ("kg", "g") else "l"
            return round(price / amount, 2), base

    cnt = re.search(
        r"(\d+)\s*(?:uds?\.?|unidades|unid\.?|huevos|piezas)\b",
        s,
    )
    if cnt:
        n = int(cnt.group(1))
        if n > 0:
            return round(price / n, 2), "ud"
    return None


def sanitize_unit_price(
    price: float | None,
    unit_price: float | None,
    raw_unit: str | None,
    size: str | None,
) -> tuple[float | None, str | None]:
    """Normaliza unit_price y corrige errores de escala (>5x frente al envase)."""
    norm_up, norm_u = normalize_unit_price(unit_price, raw_unit)
    derived = unit_price_from_size(price, size)
    if norm_up is not None and derived is not None and norm_u == derived[1] and derived[0] > 0:
        ratio = norm_up / derived[0]
        if ratio > 5.0 or ratio < 0.2:
            return derived
    if norm_up is None and derived is not None:
        return derived
    return norm_up, norm_u


def clean_ean(raw) -> str | None:
    """Primer EAN/GTIN válido (8/12/13/14 cifras) sin códigos de peso variable (2...)."""
    if raw is None:
        return None
    if isinstance(raw, (list, tuple)):
        tokens = [str(x).strip() for x in raw]
    else:
        tokens = re.split(r"[\s,;]+", str(raw).strip())
    for ean in tokens:
        if (
            ean.isdigit()
            and len(ean) in (8, 12, 13, 14)
            and not (len(ean) == 13 and ean.startswith("2"))
        ):
            return ean
    return None


def sentence_case_if_all_caps(name: str) -> str:
    """Convierte títulos enteros en mayúsculas a mayúscula inicial."""
    cleaned = " ".join(name.split())
    if not cleaned:
        return cleaned
    has_alpha = any(c.isalpha() for c in cleaned)
    if has_alpha and not any(c.islower() for c in cleaned):
        chars = list(cleaned.lower())
        for i, ch in enumerate(chars):
            if ch.isalpha():
                chars[i] = ch.upper()
                break
        return "".join(chars)
    return cleaned


# Los importadores se identifican siempre como PrezHome (nunca como un
# navegador) y solo leen lo que robots.txt permite. Si una web bloquea esta
# identidad, el importador falla y no se intenta esquivar el bloqueo.
HONEST_UA = "Mozilla/5.0 (PrezHome; prezhomeapp@gmail.com)"
_ROBOTS: dict[str, urllib.robotparser.RobotFileParser] = {}


def ensure_allowed(url: str, user_agent: str = HONEST_UA) -> None:
    """Lanza PermissionError si robots.txt del sitio no permite leer [url]."""
    parts = urllib.parse.urlsplit(url)
    base = f"{parts.scheme}://{parts.netloc}"
    robots = _ROBOTS.get(base)
    if robots is None:
        robots = urllib.robotparser.RobotFileParser(f"{base}/robots.txt")
        robots.read()
        _ROBOTS[base] = robots
    if not robots.can_fetch(user_agent, url):
        raise PermissionError(f"robots.txt no permite leer {url}")


def fetch_with_retry(
    url_or_req,
    *,
    headers: dict | None = None,
    timeout: int = 60,
    retries: int = 3,
    opener=None,
    accept_statuses: tuple[int, ...] = (),
):
    """Abre URL/Request reintentando errores transitorios (429, 5xx, timeouts)."""
    req = (
        url_or_req
        if isinstance(url_or_req, urllib.request.Request)
        else urllib.request.Request(url_or_req, headers=headers or {})
    )
    open_fn = opener.open if opener is not None else urllib.request.urlopen

    for attempt in range(retries + 1):
        try:
            return open_fn(req, timeout=timeout)
        except urllib.error.HTTPError as e:
            if e.code in accept_statuses:
                return e
            if e.code in _TRANSIENT_HTTP and attempt < retries:
                retry_after = (e.headers.get("Retry-After") or "").strip() if e.headers else ""
                e.close()
                delay = (
                    min(max(float(retry_after), 1.0), 30.0)
                    if retry_after.isdigit()
                    else _RETRY_DELAYS[min(attempt, len(_RETRY_DELAYS) - 1)]
                )
                time.sleep(delay)
                continue
            raise
        except (urllib.error.URLError, TimeoutError, OSError):
            if attempt < retries:
                time.sleep(_RETRY_DELAYS[min(attempt, len(_RETRY_DELAYS) - 1)])
                continue
            raise


def _self_check() -> None:
    assert normalize_unit_price(1.25, "1 Kg") == (1.25, "kg")
    assert normalize_unit_price(0.96, "1 L") == (0.96, "l")
    assert normalize_unit_price(0.75, "100 ml") == (7.5, "l")
    assert normalize_unit_price(1.45, "100 Gr") == (14.5, "kg")
    assert normalize_unit_price(2.88, "1 Dc") == (0.24, "ud")
    assert normalize_unit_price(0.25, "UNIDAD") == (0.25, "ud")
    assert normalize_unit_price(0.18, "1 Lv") == (None, None)
    assert normalize_unit_price(0.05, "g") == (50.0, "kg")
    assert normalize_unit_price(0.75, "ml") == (None, None)

    assert extract_size("Yogur natural 6 x 125 g") == "6 x 125 g"
    assert extract_size("Cerveza pack 4×33cl") == "4 x 33 cl"
    assert extract_size("Leche Semidesnatada Brik 1 L") == "1 l"
    assert extract_size("Huevos frescos 12 unidades") == "12 ud"
    assert extract_size("Zanahorias bolsa") is None

    assert unit_price_from_size(1.5, "6 x 125 g") == (2.0, "kg")
    assert unit_price_from_size(2.64, "4 x 33 cl") == (2.0, "l")
    assert unit_price_from_size(2.88, "12 ud") == (0.24, "ud")

    assert sanitize_unit_price(2.99, 0.75, "100 ml", "400 ml") == (7.5, "l")
    # Dato antiguo corrupto (ml a 0.75) frente a 2.99 / 400ml (~7.48)
    assert sanitize_unit_price(2.99, 0.75, "ml", "400 ml") == (7.48, "l")
    # Peso escurrido (~2x) no se pisa
    assert sanitize_unit_price(1.80, 12.0, "kg", "300 g") == (12.0, "kg")

    assert clean_ean("2269780000000,8410297111303") == "8410297111303"
    assert clean_ean(["2269780000000", "20099763"]) == "20099763"
    assert clean_ean("2269780000000") is None

    assert (
        sentence_case_if_all_caps("ACEITE VIRGEN EXTRA 500 ML")
        == "Aceite virgen extra 500 ml"
    )
    assert (
        sentence_case_if_all_caps("6 HUEVOS FRESCOS CAMPEROS")
        == "6 Huevos frescos camperos"
    )
    assert sentence_case_if_all_caps("Leche Entera Brik") == "Leche Entera Brik"


if __name__ == "__main__":
    _self_check()
    print("catalog_utils OK")
