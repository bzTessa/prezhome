import gzip, re, urllib.request, json
H={"User-Agent":"Mozilla/5.0 (PrezHome; prezhomeapp@gmail.com)"}
def get(u):
    try:
        r=urllib.request.urlopen(urllib.request.Request(u,headers=H),timeout=60); b=r.read(); st=r.status; fin=r.geturl()
    except urllib.error.HTTPError as e: return e.code, u, ""
    if b[:2]==b'\x1f\x8b': b=gzip.decompress(b)
    return st, fin, b.decode('utf-8','replace')
for u in ["https://www.lidl.es/p/a8807696476011","https://www.lidl.es/h/leche-y-nata/h10096075","https://www.lidl.es/h/despensa/h10096095"]:
    st,fin,h=get(u); print("==",u,st,fin,len(h))
    if not h: continue
    print(" a-ids:",sorted(set(re.findall(r'a\d{13}',h)))[:8], len(set(re.findall(r'a\d{13}',h))))
    print(" milbona count:",h.lower().count('milbona'))
    print(" euro prices:",len(re.findall(r'\d+[.,]\d\d\s*(?:€|&euro;)',h)), " price keys:",len(re.findall(r'"price"',h)))
    print(" urls with api:",sorted(set(re.findall(r'https?://[^"\'\s]*api[^"\'\s]{0,80}|/q/api/[^"\'\s]{0,80}',h)))[:12])
    print(" product links:",len(set(re.findall(r'/p/[a-z0-9\-]+/p\d+',h))), " a-links:",sorted(set(re.findall(r'/p/[^"\s]*a\d{10,}',h)))[:5])
    i=h.lower().find('milbona')
    if i>0: print(" snip:",re.sub(r'\s+',' ',h[i-400:i+600]))
    for k in ['erpNumber','productId','"fullTitle"','"gridbox','canonicalPath','itemId']:
        print("  key",k,h.count(k))
