import time, urllib.request, urllib.robotparser
UA = "Mozilla/5.0 (PrezHome; prezhomeapp@gmail.com)"


def robots(base, paths):
    rp = urllib.robotparser.RobotFileParser(base + "/robots.txt")
    try:
        raw = urllib.request.urlopen(urllib.request.Request(base + "/robots.txt", headers={"User-Agent": UA}), timeout=30).read().decode("utf-8", "replace")
        rp.parse(raw.splitlines())
        print("ROBOTS", base, "\n" + raw[:1500])
    except Exception as e:
        print("ROBOTS ERR", base, e)
        return
    for p in paths:
        print("  can_fetch", p, rp.can_fetch(UA, base + p))


def hit(u, extra=None):
    h = {"User-Agent": UA, "Accept-Language": "es-ES"}
    h.update(extra or {})
    t = time.time()
    try:
        r = urllib.request.urlopen(urllib.request.Request(u, headers=h), timeout=40)
        b = r.read()
        print("HIT", r.status, u, len(b), round(time.time() - t, 1), "s", b[:300].decode("utf-8", "replace").replace("\n", " "))
    except urllib.error.HTTPError as e:
        print("HIT", e.code, u, round(time.time() - t, 1), "s", e.read()[:300].decode("utf-8", "replace").replace("\n", " "))
    except Exception as e:
        print("HIT ERR", u, repr(e))


XHR = {"X-Requested-With": "XMLHttpRequest"}
robots("https://supermercado.eroski.es", ["/es/supermarket:loadpage?t:ac=2059698-frescos&pageNumber=0"])
hit("https://supermercado.eroski.es/es/supermarket:loadpage?t:ac=2059698-frescos&pageNumber=0", XHR)
hit("https://supermercado.eroski.es/es/")
robots("https://www.capraboacasa.com", ["/es/supermarket:loadpage?t:ac=2059698-frescos&pageNumber=0"])
hit("https://www.capraboacasa.com/es/supermarket:loadpage?t:ac=2059698-frescos&pageNumber=0", XHR)
robots("https://www.compraonline.alcampo.es", ["/products/leche-123", "/categories/frescos/OC2112", "/sitemap.xml"])
hit("https://www.compraonline.alcampo.es/sitemap.xml")
robots("https://www.carrefour.es", ["/supermercado/", "/supermercado/leche/cat20039/c", "/sitemap.xml"])
hit("https://www.carrefour.es/supermercado/")
robots("https://www.dia.es", ["/api/v1/plp-back/reduced?navigation=L101"])
hit("https://www.dia.es/api/v1/plp-back/reduced?navigation=L101")
robots("https://www.elcorteingles.es", ["/supermercado/alimentacion-general/"])
hit("https://prices.openfoodfacts.org/api/v1/locations?osm_address_country__like=Espa&size=100")
