#!/bin/bash
cd ~/nafas; end=$((SECONDS+100))
for f in $(ls Z_*.html | sed 's/.html//'); do
 [ $SECONDS -gt $end ] && break
 if [ ! -f out/$f.png ]; then timeout 25 ./shot2.sh $f; python3 -c "
from PIL import Image;import os
try: Image.open('out/$f.png').convert('RGB')
except Exception: os.path.exists('out/$f.png') and os.remove('out/$f.png')"; fi
done
ls out/Z_*.png | wc -l
