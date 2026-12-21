import gzip, re, urllib.request, urllib.robotparser, json, sys
H={"User-Agent":"Mozilla/5.0 (PrezHome; prezhomeapp@gmail.com)"}
def get(u):
    r=urllib.request.urlopen(urllib.request.Request(u,headers=H),timeout=60); b=r.read()
    if u.endswith('.gz') or b[:2]==b'\x1f\x8b': b=gzip.decompress(b)
    return b.decode('utf-8','replace')
rp=urllib.robotparser.RobotFileParser(); rp.set_url("https://www.lidl.es/robots.txt"); rp.read()
prod=get("https://www.lidl.es/p/export/ES/es/product_sitemap.xml.gz")
pl=re.findall(r'<loc>([^<]+)</loc>',prod); print("product urls",len(pl)); print(pl[:3])
print("ids starting a:", sum(1 for u in pl if re.search(r'/a\d{6,}',u)))
pages=get("https://www.lidl.es/explore/assets/s/pages_es-ES_es.xml.gz")
pg=re.findall(r'<loc>([^<]+)</loc>',pages); print("pages urls",len(pg))
from collections import Counter
print(Counter(u.split('/')[3] if len(u.split('/'))>3 else '' for u in pg).most_common(15))
food=[u for u in pg if re.search(r'alimentaci|leche|lacteo|despensa|bebida|fruta|carne|surtido|precio',u,re.I)]
print("food-ish",len(food)); print("\n".join(food[:60]))
cands=[u for u in food if rp.can_fetch(H["User-Agent"],u)][:4]
for u in cands:
    try: h=get(u)
    except Exception as e: print("ERR",u,e); continue
    print("==",u,len(h))
    print(" a-ids:",len(set(re.findall(r'a88\d{11}',h))), "prices:",len(re.findall(r'\d+,\d\d\s*€|"price"\s*:\s*[\d.]+',h)))
    print(" api hints:",sorted(set(re.findall(r'/(?:q|p|c|h)/api/[a-zA-Z0-9_/\-]+',h)))[:15])
    for m in re.finditer(r'a88\d{11}',h):
        print(" snip:",h[max(0,m.start()-300):m.start()+200].replace('\n',' ')[:500]); break
# check whether the known faltao id appears anywhere reachable
for u in ["https://www.lidl.es/p/a8807696476011","https://www.lidl.es/q/api/search?q=leche"]:
    print(u, "robots allows:", rp.can_fetch(H["User-Agent"],u))
