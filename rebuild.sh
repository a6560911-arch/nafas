#!/bin/bash
# one-shot rebuild + proof pass. usage: bash rebuild.sh [outapk]
set -e
OUT=${1:-/downloads/Nafas-1.0.apk}
cd /home/sandbox/nafas
for f in index.html app.js app.css base.css kit.css screens.js content.js content-en.js mascot.js grain.png; do cp www/$f android/assets/www/$f; done
cp -r www/fonts/. android/assets/www/fonts/
bash build.sh 2>&1 | tail -2
cp nafas.apk "$OUT"
echo "APK_MD5 $(md5sum "$OUT" | cut -d' ' -f1)  $OUT"
echo "APK_CONTENT $(unzip -p nafas.apk assets/www/content.js | md5sum | cut -d' ' -f1) $(unzip -p nafas.apk assets/www/content-en.js | md5sum | cut -d' ' -f1)"
cd www
python3 -m http.server 8951 >/tmp/srv_rebuild.log 2>&1 &
SRV=$!
sleep 1
timeout 110 google-chrome --headless --disable-gpu --incognito --user-data-dir=/tmp/crW --window-size=1080,2340 --virtual-time-budget=200000 --dump-dom "http://127.0.0.1:8951/_walk.html" 2>/dev/null > /tmp/walkF.html || true
timeout 60 google-chrome --headless --disable-gpu --incognito --user-data-dir=/tmp/crV --window-size=1080,2340 --virtual-time-budget=60000 --dump-dom "http://127.0.0.1:8951/_vis.html" 2>/dev/null > /tmp/visF.html || true
echo "WALK $(grep -o '{"visited"[^<]*' /tmp/walkF.html | head -1 | cut -c1-260)"
echo "VIS $(grep -o '"code":"S01"[^<]*' /tmp/visF.html | head -1 | cut -c1-60)"
python3 - <<'PY'
import re,json
h=open('/tmp/visF.html',encoding='utf-8').read()
m=re.search(r'(\[\{"code":"S01".*?\}\])',h,re.S)
if m:
    d=json.loads(m.group(1))
    tot=sum(x['texts'] for x in d); hid=[x for x in d if x['hidden']]
    print("VIS_SCREENS",len(d),"TEXTS",tot,"SCREENS_WITH_HIDDEN",len(hid))
    for x in hid[:5]: print("  hidden",x['code'],x['hidden'][:4])
else:
    print("VIS_PARSE_FAIL")
PY
for c in S07 A05 A14 S04 P06 A01; do timeout 25 google-chrome --headless --disable-gpu --incognito --user-data-dir=/tmp/crS --window-size=1080,2340 --screenshot=/downloads/fin-$c.png --virtual-time-budget=9000 "http://127.0.0.1:8951/_still.html#$c" >/dev/null 2>&1 || true; done
kill $SRV 2>/dev/null || true
ls -la /downloads/fin-*.png | wc -l
