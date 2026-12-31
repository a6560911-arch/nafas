from gen import *
CSS='.body .cd{padding-top:60px!important;padding-bottom:60px!important;margin-bottom:30px!important}.body .cd p{font-size:38px!important}.body .cd h3{font-size:54px!important}'
def card(t,d=''): return '<div class="cd"><h3>%s</h3>%s</div>'%(t,('<p>%s</p>'%d) if d else '')
def step(n,t,red=False):
    bg='radial-gradient(120% 120% at 32% 24%,#FF8E6B,#D8452B)' if red else 'linear-gradient(160deg,#145F4B,#0A3D30)'
    return '<div class="cd" style="padding:40px 48px"><div class="row"><div style="flex:none;width:92px;height:92px;border-radius:50%%;background:%s;color:#FFF6E6;font-size:50px;font-weight:700;display:flex;align-items:center;justify-content:center;box-shadow:0 0 0 2px #E6C97F">%s</div><h3 style="font-size:46px!important;margin:0;flex:1">%s</h3></div></div>'%(bg,n,t)
def chk(t,on):
    box='<div style="flex:none;width:80px;height:80px;border-radius:24px;%s;display:flex;align-items:center;justify-content:center;color:#FFF;font-size:56px">%s</div>'%('background:linear-gradient(180deg,#3E9B6E,#1E6A4B);box-shadow:0 0 0 2px #E6C97F' if on else 'background:#FFFCF4;border:3px solid #C8A24A','✓' if on else '')
    return '<div class="cd" style="padding:40px 48px"><div class="row">%s<h3 style="font-size:46px!important;margin:0;flex:1">%s</h3></div></div>'%(box,t)
def lvl(t,d,c): return '<div class="cd" style="border-right:18px solid %s"><h3>%s</h3><p>%s</p></div>'%(c,t,d)
def opt(t,s=0):
    st='background:linear-gradient(180deg,#3E9B6E,#1E6A4B);border:2px solid #E6C97F;color:#FFF' if s else 'background:#FFFCF4;border:1.5px solid rgba(200,162,74,.5);color:#0B4C3D'
    return '<div style="%s;border-radius:44px;padding:50px 54px;font-size:50px;font-weight:600;margin-bottom:28px;box-shadow:0 22px 40px -24px rgba(60,40,10,.4);display:flex;justify-content:space-between"><span>%s</span><span>%s</span></div>'%(st,t,'✓' if s else '')
def quiz(q,opts,ok): return '<div class="cd" style="padding:60px 54px;margin-bottom:40px"><h3 style="font-size:58px!important;line-height:1.5;margin:0;text-align:center">%s</h3></div>'%q+''.join(opt(o,i==ok) for i,o in enumerate(opts))
def kv(k,v): return '<div style="display:flex;justify-content:space-between;align-items:center;padding:30px 0;border-bottom:1.5px solid rgba(200,162,74,.35)"><span style="font-size:40px;color:#4C5B53">%s</span><span style="font-size:46px;font-weight:700;color:#0B4C3D">%s</span></div>'%(k,v)
def chart(): return '<div class="cd" style="padding:24px!important"><svg width="930" height="300" viewBox="0 0 930 300"><path d="M20 220 C 150 200 220 100 340 130 C 470 160 520 70 650 90 C 760 110 820 160 910 80" fill="none" stroke="#1E6A4B" stroke-width="10" stroke-linecap="round"/><path d="M20 270H910" stroke="#C8A24A" stroke-opacity=".5" stroke-width="3"/></svg></div>'
def week(): 
    ds=['س','ح','ن','ث','ر','خ','ج']; on=[1,1,0,1,1,1,0]
    return '<div class="cd"><h3>آخر ٧ أيام</h3><div style="display:flex;gap:10px;margin-top:26px">'+''.join('<div style="flex:1;height:100px;border-radius:30px;display:flex;align-items:center;justify-content:center;font-size:40px;font-weight:700;%s">%s</div>'%('background:linear-gradient(180deg,#3E9B6E,#1E6A4B);color:#fff' if o else 'background:#E6DCC4;color:#8A7439',d) for d,o in zip(ds,on))+'</div></div>'
def tf(q,ans):
    return '<div class="cd" style="padding:60px 54px;margin-bottom:40px"><h3 style="font-size:58px!important;line-height:1.5;margin:0;text-align:center">%s</h3></div><div style="display:flex;gap:30px"><div style="flex:1;border-radius:50px;padding:70px 20px;text-align:center;background:linear-gradient(180deg,%s);color:#fff;font-size:62px;font-weight:700;border:2px solid #E6C97F">صح</div><div style="flex:1;border-radius:50px;padding:70px 20px;text-align:center;background:linear-gradient(180deg,%s);color:#fff;font-size:62px;font-weight:700;border:2px solid #E6C97F">غلط</div></div>'%(q,'#3E9B6E,#1E6A4B' if ans else '#B9AE92,#8F8468','#B9AE92,#8F8468' if ans else '#FF8A66,#D8452B')
def mk(name,title,sub,body,btn_t=None,btn_c='gold',mas_t=None,nav=None,hh=500):
    ex=''
    y=None
    if mas_t: ex+=mas('mx',50,mas_t[0],300,360)+bubble(mas_t[1],380,mas_t[0]+90,72)
    if btn_t: ex+=btn(btn_t,btn_c,150)
    page(name,title,sub,body,hh=hh,bt=560,extra=ex,nav=nav)
    s=open(name+'.html').read().replace('</style></head>',CSS+'</style></head>');open(name+'.html','w').write(s)
import sys
exec(open('specs.py').read())
