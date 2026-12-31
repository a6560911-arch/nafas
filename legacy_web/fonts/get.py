import re, urllib.request, os
UA="Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"
q="https://fonts.googleapis.com/css2?family=Aref+Ruqaa:wght@400;700&family=Lemonada:wght@400;600;700&family=Alexandria:wght@300;400;500;600;700&display=swap"
req=urllib.request.Request(q, headers={"User-Agent":UA})
css=urllib.request.urlopen(req).read().decode()
open("css2.txt","w").write(css)
blocks=re.split(r"/\*\s*([a-z-]+)\s*\*/", css)
faces=[]
i=1
while i < len(blocks)-1:
    subset=blocks[i]; body=blocks[i+1]
    fam=re.search(r"font-family:\s*'([^']+)'", body)
    wt=re.search(r"font-weight:\s*(\d+)", body)
    url=re.search(r"url\((https://[^)]+)\)", body)
    if fam and url:
        faces.append((fam.group(1), wt.group(1) if wt else "400", subset, url.group(1)))
    i+=2
os.makedirs("files", exist_ok=True)
out=[]
for fam,wt,subset,url in faces:
    if subset not in ("arabic","latin"): continue
    name=f"{fam.replace(' ','')}-{wt}-{subset}.woff2"
    urllib.request.urlretrieve(url, os.path.join("files",name))
    out.append(f"@font-face{{font-family:'{fam}';font-style:normal;font-weight:{wt};src:url('files/{name}') format('woff2');}}")
open("fonts.css","w").write("\n".join(out))
print(len(faces), "faces;", len(out), "saved")
for f in sorted(os.listdir("files")): print(f, os.path.getsize(os.path.join("files",f)))
