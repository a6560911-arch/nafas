#!/bin/bash
# shot.sh file.html out.png
f=$1; o=$2
google-chrome --headless --no-sandbox --disable-gpu --hide-scrollbars --force-device-scale-factor=2 --window-size=1170,2532 --screenshot="out/_raw.png" "file://$HOME/nafas/$f" 2>/dev/null | tail -1
python3 -c "
from PIL import Image
im=Image.open('out/_raw.png')
im.resize((1170,2532),Image.LANCZOS).save('$o')
print('$o',im.size)"
