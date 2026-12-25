"""Comprueba que los catálogos de súper se han importado de verdad.

Lo lanza .github/workflows/open-prices.yml al final de la importación semanal.
Para cada súper de EXPECTED mira cuántos productos hay en
supermarket_products y cuándo se actualizó el más reciente. Escribe una tabla
en el resumen del trabajo de GitHub y falla (el aviso de "workflow fallido"
llega por correo) si algún súper se ha quedado a 0 o lleva más de MAX_AGE_DAYS
sin actualizarse. La app ya deja de usar precios de catálogo de más de 21 días
(catalogPriceMaxAgeDays), así que esto avisa antes de que se note.

Uso local (solo lee):
  SUPABASE_URL=... SUPABASE_SERVICE_ROLE_KEY=... python scripts/catalog_health.py
"""

import os
import sys
import urllib.request
from datetime import datetime, timezone

from catalog_utils import fetch_with_retry

# Súper -> nombre para el aviso. Solo los que la importación semanal lee.
EXPECTED = {
    "mercadona": "Mercadona",
    "consum": "Consum",
    "bm": "BM",
    "hiperdino": "HiperDino",
    "gadis": "Gadis",
    "bonarea": "bonÀrea",
    "lidl": "Lidl",
    "ahorramas": "Ahorramás",
    "aldi": "Aldi",
    "condis": "Condis",
    "rewe": "REWE (DE)",
    "morrisons": "Morrisons (UK)",
    "pingodoce": "Pingo Doce (PT)",
    "auchan": "Auchan (PT)",
    "konzum": "Konzum (HR)",
    "dm_ba": "dm (BA)",
    "dm_de": "dm (DE)",
}
# La importación es semanal: con 8 días se ve la que ha fallado este lunes.
MAX_AGE_DAYS = 8


def store_status(store: str) -> tuple[int, datetime | None]:
    """(nº de productos, última actualización) de un súper."""
    url = os.environ["SUPABASE_URL"].rstrip("/")
    key = os.environ["SUPABASE_SERVICE_ROLE_KEY"]
    req = urllib.request.Request(
        f"{url}/rest/v1/supermarket_products?store=eq.{store}"
        "&select=updated_at&order=updated_at.desc&limit=1",
        headers={
            "apikey": key,
            "Authorization": f"Bearer {key}",
            "Prefer": "count=exact",
        },
    )
    with fetch_with_retry(req, timeout=60) as resp:
        total = parse_total(resp.headers.get("Content-Range"))
        body = resp.read().decode()
    stamp = None
    if '"updated_at":"' in body:
        raw = body.split('"updated_at":"', 1)[1].split('"', 1)[0]
        stamp = datetime.fromisoformat(raw)
    return total, stamp


def parse_total(content_range: str | None) -> int:
    """'0-0/4457' -> 4457; '*/0' -> 0."""
    if not content_range or "/" not in content_range:
        return 0
    tail = content_range.rsplit("/", 1)[1]
    return int(tail) if tail.isdigit() else 0


def problem(total: int, stamp: datetime | None, now: datetime) -> str | None:
    if total == 0 or stamp is None:
        return "0 productos"
    days = (now - stamp).days
    if days > MAX_AGE_DAYS:
        return f"sin actualizar desde hace {days} días"
    return None


def _self_check() -> None:
    assert parse_total("0-0/4457") == 4457
    assert parse_total("*/0") == 0
    assert parse_total(None) == 0
    now = datetime(2026, 12, 28, tzinfo=timezone.utc)
    assert problem(0, None, now) == "0 productos"
    assert problem(10, datetime(2026, 12, 27, tzinfo=timezone.utc), now) is None
    assert problem(10, datetime(2026, 12, 5, tzinfo=timezone.utc), now) == (
        "sin actualizar desde hace 23 días"
    )


def main() -> None:
    _self_check()
    now = datetime.now(timezone.utc)
    lines = ["| Súper | Productos | Última vez | Estado |", "|---|---|---|---|"]
    bad: list[str] = []
    for store, label in EXPECTED.items():
        total, stamp = store_status(store)
        issue = problem(total, stamp, now)
        when = stamp.strftime("%d/%m") if stamp else "nunca"
        lines.append(f"| {label} | {total} | {when} | {issue or 'bien'} |")
        print(f"{label}: {total} productos, {when}, {issue or 'bien'}")
        if issue:
            bad.append(f"{label} ({issue})")
    summary = os.environ.get("GITHUB_STEP_SUMMARY")
    if summary:
        with open(summary, "a", encoding="utf-8") as f:
            f.write("## Catálogos de súper\n\n" + "\n".join(lines) + "\n")
    if bad:
        sys.exit("Catálogos con problemas: " + ", ".join(bad))


if __name__ == "__main__":
    main()
