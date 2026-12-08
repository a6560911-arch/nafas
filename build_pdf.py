from order import O
rows=[]
for c,p,cap in O:
    rows.append('<section><img src="jpg/%s.jpg"><div class="cap">%s</div></section>'%(c,cap))
html='''<!doctype html><html dir="rtl" lang="ar"><head><meta charset="utf-8">
<style>
@page{size:1080px 2500px;margin:0}
*{margin:0;padding:0;box-sizing:border-box}
body{background:#0B4C3D;font-family:"Noto Naskh Arabic","Amiri",serif}
section{width:1080px;height:2500px;page-break-after:always;background:linear-gradient(180deg,#0E5A48,#04211A);display:flex;flex-direction:column;align-items:center;justify-content:flex-start;padding:44px 0 0}
section img{width:1080px;height:2337px;display:block;border-radius:10px}
.cap{color:#F3E3BC;font-size:30px;line-height:1.5;margin-top:26px;text-align:center;width:960px}
section:last-child{page-break-after:auto}
</style></head><body>'''+''.join(rows)+'</body></html>'
open('final/pdf.html','w').write(html)
