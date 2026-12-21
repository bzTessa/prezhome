import gzip, re, urllib.request, urllib.robotparser
H={"User-Agent":"Mozilla/5.0 (PrezHome; prezhomeapp@gmail.com)"}
rp=urllib.robotparser.RobotFileParser(); rp.set_url("https://www.lidl.es/robots.txt"); rp.read()
def get(u):
    try:
        r=urllib.request.urlopen(urllib.request.Request(u,headers=H),timeout=60); b=r.read(); st=r.status
    except urllib.error.HTTPError as e: return e.code, ""
    if b[:2]==b'\x1f\x8b': b=gzip.decompress(b)
    return st, b.decode('utf-8','replace')
for p in ["/c/alimentacion/s10068374","/c/megaprecios-lidl-compara-articulos-calidad-precio/s10089417","/c/store/ofertas-semanales/a10089449","/c/frescos-carne/s10089402","/c/marcas-lidl/s10088869","/c/store/tus-otras-marcas-de-siempre/a10089613","/c/descubre-nuevas-ofertas-cada-semana-folletos-lidl/s10087402"]:
    u="https://www.lidl.es"+p; st,h=get(u)
    pl=set(re.findall(r'/p/[a-z0-9\-]+/p(\d+)',h))
    print("==",p,st,len(h),"robots",rp.can_fetch(H["User-Agent"],u),"| product links",len(pl),"| euro",len(re.findall(r'\d+[.,]\d\d\s*(?:€|&euro;|\\u20ac)',h)),"| price keys",len(re.findall(r'"price"\s*:',h)),"| milbona",h.lower().count('milbona'))
    print("  other hosts:",sorted(set(re.findall(r'https://([a-z0-9.\-]+\.(?:lidl|schwarz)[a-z0-9.\-]*)',h)))[:10])
    print("  api paths:",sorted(set(re.findall(r'"(/[a-z]/api/[^"]{0,80})"',h)))[:10])
