/* نَفَس — shared HTML fragments */
function SB(theme){
  const c = theme==='dark' ? '#0B3B30' : '#F7EEDC';
  return '<div class="sb '+theme+'"><div>٩:٤١</div><div class="icons">'
   +'<svg width="34" height="22" viewBox="0 0 34 22"><rect x="0" y="14" width="5" height="8" rx="1.5" fill="'+c+'"/><rect x="8" y="10" width="5" height="12" rx="1.5" fill="'+c+'"/><rect x="16" y="6" width="5" height="16" rx="1.5" fill="'+c+'"/><rect x="24" y="2" width="5" height="20" rx="1.5" fill="'+c+'"/></svg>'
   +'<svg width="30" height="22" viewBox="0 0 30 22" fill="none"><path d="M15 19.4l-2.6-2.6a3.7 3.7 0 015.2 0L15 19.4z" fill="'+c+'"/><path d="M8.6 13a9.2 9.2 0 0112.8 0" stroke="'+c+'" stroke-width="2" stroke-linecap="round"/><path d="M3.4 7.8a16.4 16.4 0 0123.2 0" stroke="'+c+'" stroke-width="2" stroke-linecap="round"/></svg>'
   +'<svg width="46" height="22" viewBox="0 0 46 22"><rect x="1" y="2" width="38" height="18" rx="5" stroke="'+c+'" stroke-opacity=".55" stroke-width="2" fill="none"/><rect x="4" y="5" width="30" height="12" rx="3" fill="'+c+'"/><rect x="41" y="7" width="3" height="8" rx="1.5" fill="'+c+'" opacity=".55"/></svg>'
   +'</div></div>';
}
function SEAL(style, size){
  return '<div class="seal '+(size||'')+'" style="'+(style||'')+'">'
   +'<svg width="30" height="30" viewBox="0 0 24 24" fill="none"><path d="M12 3v9" stroke="#FFF6E6" stroke-width="2.6" stroke-linecap="round"/><circle cx="12" cy="17.5" r="2.4" fill="#FFF6E6"/><path d="M4.5 6.5C3 8.3 2 10.6 2 13" stroke="#FFF6E6" stroke-width="2" stroke-linecap="round" opacity=".55"/><path d="M19.5 6.5C21 8.3 22 10.6 22 13" stroke="#FFF6E6" stroke-width="2" stroke-linecap="round" opacity=".55"/></svg>طوارئ</div>';
}
function BACK(theme){
  const c = theme==='dark' ? '#0B3B30' : '#F7EEDC';
  return '<div class="back '+(theme==='dark'?'onlight':'ondark')+'"><svg width="34" height="34" viewBox="0 0 24 24" fill="none"><path d="M9 5l7 7-7 7" stroke="'+c+'" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"/></svg></div>';
}
function NAV(active){
  const items=[
    ['النهاردة','M4 10.5L12 4l8 6.5V20a1 1 0 01-1 1h-4v-6H9v6H5a1 1 0 01-1-1z'],
    ['سجلي','M4 18V9M9 18V5M14 18v-6M19 18v-9'],
    ['خطتي','M6 3.5h9l4 4v13H6z'],
    ['حسابي','M12 12.4a3.4 3.4 0 100-6.8 3.4 3.4 0 000 6.8zM5 20c1.6-3.6 4-5.2 7-5.2s5.4 1.6 7 5.2']
  ];
  let out='<div class="nav">';
  items.forEach(function(it,i){
    const on=i===active, c=on?'#0B4C3D':'#8A968E';
    out+='<div class="it '+(on?'on':'')+'"><div class="g"><svg width="34" height="34" viewBox="0 0 24 24" fill="none"><path d="'+it[1]+'" stroke="'+c+'" stroke-width="1.9" stroke-linejoin="round" stroke-linecap="round"/></svg></div>'+it[0]+'</div>';
  });
  return out+'</div>';
}
function STARS(n, w, h, seed){
  let s=seed||99; const r=function(){ s=(s*1664525+1013904223)>>>0; return s/4294967296; };
  let out='<g>';
  for(let i=0;i<n;i++){
    out+='<circle cx="'+(r()*w).toFixed(1)+'" cy="'+(r()*h).toFixed(1)+'" r="'+(r()*1.7+.4).toFixed(2)+'" fill="#FBF3DE" opacity="'+(.12+r()*.5).toFixed(2)+'"/>';
  }
  return out+'</g>';
}
function HOME(light){ return '<div class="homebar '+(light?'light':'')+'"></div>'; }

