#!/bin/bash
f=$1; r=out/_raw_$f.png
google-chrome --headless --no-sandbox --disable-gpu --hide-scrollbars --user-data-dir=/tmp/ch_$f --force-device-scale-factor=2 --window-size=1170,2532 --screenshot="$r" "file://$HOME/nafas/$f.html" >/dev/null 2>&1
python3 -c "
from PIL import Image
Image.open('$r').resize((1170,2532),Image.LANCZOS).save('out/$f.png')"
rm -rf $r /tmp/ch_$f
