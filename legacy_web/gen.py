import sys,os
HEAD='''<!doctype html><html dir="rtl" lang="ar"><head><meta charset="utf-8">
<link rel="stylesheet" href="fonts/fonts.css"><link rel="stylesheet" href="base.css"><link rel="stylesheet" href="kit.css">
<style>
.page{background:linear-gradient(180deg,#FBF4E3,#F3E7CC)}
.hd{position:absolute;top:0;left:0;right:0;height:%(hh)spx;z-index:1}
.ttl{position:absolute;top:210px;left:96px;right:96px;z-index:20;color:#FCF7EC}
.ttl h1{font-family:'Aref Ruqaa';font-weight:700;font-size:92px;line-height:1.15;margin:0;
 background:linear-gradient(180deg,#FEF6DF,#EFD49A 60%%,#D9B466);-webkit-background-clip:text;background-clip:text;color:transparent}
.ttl p{margin:14px 0 0;font-size:34px;line-height:1.55;color:rgba(247,238,220,.82);font-weight:300;max-width:760px}
.body{position:absolute;left:72px;right:72px;z-index:10;top:%(bt)spx}
.cd{background:linear-gradient(180deg,#FFFCF4,#F8EEDA);border-radius:44px;border:1.5px solid rgba(200,162,74,.42);
 box-shadow:0 30px 50px -28px rgba(60,40,10,.38),0 1px 0 #fff inset;padding:40px 44px;position:relative}
.cd h3{margin:0 0 10px;font-size:40px;font-weight:700;color:#0B4C3D}
.cd p{margin:0;font-size:30px;line-height:1.6;color:#4C5B53}
.row{display:flex;align-items:center;gap:30px}
.ic{flex:none;width:112px;height:112px;border-radius:34px;display:flex;align-items:center;justify-content:center;
 background:linear-gradient(160deg,#145F4B,#0A3D30);box-shadow:0 14px 24px -12px rgba(5,40,30,.6),0 0 0 2px rgba(230,201,127,.6) inset}
.gap{height:28px}
.lbl{font-size:28px;color:#8A7439;font-weight:600;letter-spacing:1px;margin:0 8px 14px}
.doc{text-align:center;font-size:28px;color:#8A7439;margin-top:30px}
.msc{position:absolute;z-index:15}
</style></head><body><script src="kit.js"></script><script src="mascot.js"></script>
<div class="screen page grain">
<svg class="hd" viewBox="0 0 1170 %(hh)s" width="1170" height="%(hh)s"><defs>
<linearGradient id="hg" x1="0" y1="0" x2="0.3" y2="1"><stop offset="0" stop-color="#021510"/><stop offset=".55" stop-color="#06342A"/><stop offset="1" stop-color="#0E5A48"/></linearGradient></defs>
<path d="M0 0H1170V%(h1)s C 900 %(h2)s 600 %(h3)s 0 %(h1)s Z" fill="url(#hg)"/>
<path d="M0 %(h1)s C 300 %(h3)s 900 %(h2)s 1170 %(h1)s" fill="none" stroke="#E6C97F" stroke-opacity=".5" stroke-width="3"/>
<g id="st"></g></svg>
<script>document.getElementById('st').innerHTML=STARS(70,1170,%(hh)s,5);
document.write(SB('light'));document.write(SEAL('left:64px;top:110px','sm'));</script>
'''
def page(name,title,sub,body,hh=520,bt=560,nav=None,mascot=None,extra=''):
    h1=hh-70
    s=HEAD%dict(hh=hh,bt=bt,h1=h1,h2=h1+60,h3=h1-50)
    s+='<div class="ttl"><h1>%s</h1><p>%s</p></div>'%(title,sub)
    if mascot: s+='<div class="msc" id="mm" style="%s"></div><script>document.getElementById("mm").innerHTML=mascot("m1",{w:%d,h:%d})</script>'%mascot
    s+='<div class="body">%s</div>'%body+extra
    if nav is not None: s+='<script>document.write(NAV(%d))</script>'%nav
    s+='<script>document.write(HOME(%s))</script></div></body></html>'%('false' if nav is not None else 'false')
    open(name+'.html','w').write(s)
def ico(p,c='#F3D99B'): return '<svg width="62" height="62" viewBox="0 0 24 24" fill="none"><path d="%s" stroke="%s" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round"/></svg>'%(p,c)
def mas(i,x,y,w,h,flip=False):
    return '<div class="msc" id="%s" style="left:%dpx;top:%dpx"></div><script>document.getElementById("%s").innerHTML=mascot("%s",{w:%d,h:%d})</script>'%(i,x,y,i,i,w,h)
def bubble(t,x,y,r=72):
    return '<div style="position:absolute;z-index:16;left:%dpx;top:%dpx;right:%dpx;background:#FFFCF4;border:1.5px solid rgba(200,162,74,.5);border-radius:40px 40px 40px 8px;padding:30px 38px;font-size:36px;line-height:1.55;color:#0B4C3D;box-shadow:0 20px 40px -20px rgba(60,40,10,.4)">%s</div>'%(x,y,r,t)
def pill(t,on=False):
    st='background:linear-gradient(180deg,#145F4B,#0A3D30);color:#FBF3DE;border:1.5px solid #E6C97F' if on else 'background:#FFFCF4;color:#0B4C3D;border:1.5px solid rgba(200,162,74,.5)'
    return '<div style="%s;border-radius:50px;padding:22px 40px;font-size:36px;font-weight:600;display:inline-block;margin:0 0 18px 18px">%s</div>'%(st,t)
def btn(t,cls='',bottom=150):
    return '<div style="position:absolute;left:88px;right:88px;bottom:%dpx;z-index:25"><div class="btn %s">%s</div></div>'%(bottom,cls,t)
