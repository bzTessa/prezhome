import gzip, re, urllib.request
H={"User-Agent":"Mozilla/5.0 (PrezHome; prezhomeapp@gmail.com)"}
def get(u):
    try:
        r=urllib.request.urlopen(urllib.request.Request(u,headers=H),timeout=60); b=r.read(); st=r.status
    except urllib.error.HTTPError as e: return e.code, ""
    if b[:2]==b'\x1f\x8b': b=gzip.decompress(b)
    return st, b.decode('utf-8','replace')
for u in ["https://www.lidl.es/","https://www.lidl.es/c/alimentacion/s10068374"]:
    st,h=get(u); print("==",u,st,len(h))
    links=sorted(set(re.findall(r'href="(/[a-z]/[^"#?]+)"',h)))
    print(" links:",len(links)); print("\n".join("  "+l for l in links if re.search(r'^/(h|c|q|l)/',l))[:6000])
    print(" a-ids:",sorted(set(re.findall(r'\ba\d{13}\b',h)))[:5])
    print(" hosts:",sorted(set(re.findall(r'https://([a-z0-9.\-]+lidl[a-z0-9.\-]*)',h))))
