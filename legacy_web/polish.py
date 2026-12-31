import re,sys,os,glob
BUB=['أنا معاك في كل خطوة.','برافو عليك!','خطوة صغيرة كل يوم بتفرق.','اسأل دكتورك في أي وقت.','كمّل، أنت ماشي صح.','نَفَس جنبك دايمًا.']
CSS='''
.cd{background:linear-gradient(180deg,#FFFEF8,#F8EDD6)!important;border:1.5px solid rgba(200,162,74,.55)!important;
 box-shadow:0 40px 60px -32px rgba(40,26,6,.55),0 2px 0 #fff inset,0 -10px 24px -14px rgba(200,162,74,.35) inset!important;overflow:hidden}
.cd:before{content:"";position:absolute;inset:11px;border-radius:34px;border:1px solid rgba(200,162,74,.4);pointer-events:none}
.cd:after{content:"";position:absolute;left:-60px;bottom:-80px;width:300px;height:300px;border-radius:50%;
 background:radial-gradient(circle,rgba(230,201,127,.28),rgba(230,201,127,0) 70%);pointer-events:none}
.med{flex:none;width:128px;height:128px;border-radius:50%;position:relative;display:flex;align-items:center;justify-content:center;
 background:radial-gradient(120% 120% at 30% 22%,#1C7A60,#0A3D30 70%);box-shadow:0 16px 26px -12px rgba(5,40,30,.7),0 0 0 3px #E6C97F,0 0 0 8px rgba(230,201,127,.28),0 1px 0 rgba(255,255,255,.35) inset}
.med svg{filter:drop-shadow(0 2px 3px rgba(0,0,0,.4))}
.flex2{display:flex;align-items:center;gap:34px}
.flex2>.tx{flex:1;min-width:0}
'''
ICONS=['M12 3c4 2 6 6 5 11-1 4-4 6-8 6 0-5 1-9 3-17zM12 20c0-5 1-9 4-12','M12 3l2.4 5.6 6 .6-4.6 4 1.4 6-5.2-3.2L6.8 19.2l1.4-6-4.6-4 6-.6z','M12 3l8 3v6c0 5-3.5 8-8 9-4.5-1-8-4-8-9V6z M8.5 12l2.5 2.5 4.5-5','M12 20s-7-4.4-7-10a4 4 0 017-2.6A4 4 0 0119 10c0 5.6-7 10-7 10z','M3 9c3-3 6 3 9 0s6-3 9 0M3 15c3-3 6 3 9 0s6-3 9 0']
JS=r'''
<script>
(function(){
const ICONS=%s, BUB=%s, TXT=%s;
function run(){
 // header moon + flourish
 const scr=document.querySelector('.screen'); const hd=document.querySelector('.hd');
 if(hd){const hh=+hd.getAttribute('height');
  scr.insertAdjacentHTML('beforeend','<div style="position:absolute;left:300px;top:'+(hh-260)+'px;width:110px;height:110px;border-radius:50%%;z-index:2;background:radial-gradient(circle at 38%% 34%%,#FFF6DA,#F2D99B 70%%,#E0BB6B);box-shadow:0 0 90px 30px rgba(246,224,160,.35)"></div>'+
  '<svg style="position:absolute;right:96px;top:'+(hh-112)+'px;z-index:21" width="420" height="30" viewBox="0 0 420 30"><path d="M420 15H60" stroke="#E6C97F" stroke-opacity=".7" stroke-width="2"/><path d="M30 15l12-9 12 9-12 9z" fill="#E6C97F"/><path d="M0 15h18" stroke="#E6C97F" stroke-opacity=".7" stroke-width="2"/></svg>');}
 // medallions on simple cards
 let k=0;
 document.querySelectorAll('.body > .cd').forEach(function(c){
  if(c.querySelector('.row,svg,.hair')||c.dataset.nomed) return;
  const h=c.querySelector('h3'); if(!h||c.children.length>2) return;
  if(c.style.background||c.getAttribute('style')&&/linear-gradient\(180deg,#(0D4A|FF8A|F3DC)/.test(c.getAttribute('style'))) return;
  const w=document.createElement('div'); w.className='flex2';
  const m=document.createElement('div'); m.className='med';
  m.innerHTML='<svg width="64" height="64" viewBox="0 0 24 24" fill="none"><path d="'+ICONS[k++%%ICONS.length]+'" stroke="#F3D99B" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"/></svg>';
  const t=document.createElement('div'); t.className='tx';
  while(c.firstChild) t.appendChild(c.firstChild);
  w.appendChild(t); w.appendChild(m); c.appendChild(w);
 });
 // bottom scene
 const body=document.querySelector('.body'); if(!body) return;
 const bottom=body.getBoundingClientRect().bottom;
 const nav=document.querySelector('.nav'); const floor=nav?2532-196:2532;
 const hasBtn=!!document.querySelector('.btn');
 const reserve=hasBtn?400:(nav?140:60);
 const top=Math.round(bottom+40); const avail=floor-top;
 if(avail-reserve<300) return;
 const H=avail; const mh=Math.min(560,avail-reserve-70); const mw=Math.round(mh*0.84);
 let st=''; let s=7; const r=function(){s=(s*1664525+1013904223)>>>0;return s/4294967296;};
 for(let i=0;i<60;i++) st+='<circle cx="'+(r()*1170).toFixed(0)+'" cy="'+(r()*H*0.7).toFixed(0)+'" r="'+(r()*1.6+.5).toFixed(1)+'" fill="#FBF3DE" opacity="'+(.2+r()*.5).toFixed(2)+'"/>';
 let ff=''; for(let i=0;i<10;i++){const x=60+r()*1050,y=H*0.35+r()*H*0.55;ff+='<circle cx="'+x+'" cy="'+y+'" r="16" fill="#F0C176" opacity=".16"/><circle cx="'+x+'" cy="'+y+'" r="4" fill="#FBEBBF" opacity=".9"/>';}
 const hy=H-reserve+40;
 const svg='<svg width="1170" height="'+H+'" viewBox="0 0 1170 '+H+'" style="position:absolute;inset:0"><defs><linearGradient id="sg" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#0E5A48"/><stop offset=".35" stop-color="#06342A"/><stop offset="1" stop-color="#021510"/></linearGradient><linearGradient id="hl" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#17795C"/><stop offset="1" stop-color="#07382A"/></linearGradient><radialGradient id="gl" cx="50%%" cy="50%%" r="50%%"><stop offset="0" stop-color="#FFF0CC" stop-opacity=".35"/><stop offset="1" stop-color="#F0D49B" stop-opacity="0"/></radialGradient></defs>'+
  '<path d="M0 60 C 300 0 870 0 1170 60 V'+H+' H0Z" fill="url(#sg)"/><path d="M0 60 C 300 0 870 0 1170 60" fill="none" stroke="#E6C97F" stroke-opacity=".75" stroke-width="3"/>'+st+
  '<circle cx="900" cy="'+(H*0.3)+'" r="230" fill="url(#gl)"/><circle cx="900" cy="'+(H*0.3)+'" r="44" fill="#F6E7C4"/>'+
  '<path d="M0 '+(hy-30)+' C 250 '+(hy-90)+' 520 '+(hy-50)+' 760 '+(hy-80)+' C 940 '+(hy-100)+' 1080 '+(hy-60)+' 1170 '+(hy-70)+' V'+H+' H0Z" fill="url(#hl)"/>'+
  '<path d="M0 '+(hy-30)+' C 250 '+(hy-90)+' 520 '+(hy-50)+' 760 '+(hy-80)+' C 940 '+(hy-100)+' 1080 '+(hy-60)+' 1170 '+(hy-70)+'" fill="none" stroke="#F3D99B" stroke-opacity=".3" stroke-width="3"/>'+ff+'</svg>';
 const d=document.createElement('div'); d.style.cssText='position:absolute;left:0;top:'+top+'px;width:1170px;height:'+H+'px;z-index:4;overflow:hidden';
 d.innerHTML=svg+'<div id="pm" style="position:absolute;left:70px;top:'+(hy-mh-10)+'px;filter:drop-shadow(0 24px 24px rgba(0,0,0,.5))"></div>'+
  '<div style="position:absolute;left:'+(70+mw+30)+'px;right:72px;top:'+(hy-mh+60)+'px;background:linear-gradient(180deg,#FFFEF8,#F8EDD6);border:2px solid #E6C97F;border-radius:40px 40px 40px 8px;padding:30px 38px;font-size:38px;line-height:1.55;color:#0B4C3D;box-shadow:0 22px 40px -18px rgba(0,0,0,.6)">'+TXT+'</div>';
 scr.appendChild(d);
 document.getElementById('pm').innerHTML=mascot('pm1',{w:mw,h:mh});
 // keep seal and button above
 const bt=document.querySelector('.btn'); if(bt&&bt.parentElement) bt.parentElement.style.zIndex=30;
}
(document.fonts&&document.fonts.ready?document.fonts.ready:Promise.resolve()).then(run);
})();
</script>'''
import json
def polish(src,dst,idx):
    s=open(src).read()
    m=re.search(r'<div style="position:absolute;z-index:16;[^>]*>(.*?)</div>',s)
    txt=m.group(1) if m else BUB[idx%len(BUB)]
    s=re.sub(r'<div class="msc"[^>]*></div><script>[^<]*</script>','',s)
    s=re.sub(r'<div style="position:absolute;z-index:16;[^>]*>.*?</div>','',s)
    s=s.replace('</style></head>',CSS+'</style></head>',1)
    js=JS%(json.dumps(ICONS),json.dumps(BUB),json.dumps(txt))
    s=s.replace('</body>',js+'</body>')
    open(dst,'w').write(s)
if __name__=='__main__':
    for i,n in enumerate(sys.argv[1:]):
        polish(n+'.html','Z_'+n+'.html',i)
