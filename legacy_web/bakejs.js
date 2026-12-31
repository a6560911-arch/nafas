(function(){
 var CODE="__CODE__", QUIZ=__QUIZ__, TF=__TF__;
 var NEU='background:#FFFCF4;border:1.5px solid rgba(200,162,74,.5);color:#0B4C3D';
 var h1=document.querySelector('.ttl h1'), pp=document.querySelector('.ttl p');
 var TITLE=h1?h1.textContent:'', SUB=pp?pp.textContent:'';
 document.querySelectorAll('.btn').forEach(function(b){b.setAttribute('data-btn','1')});
 document.querySelectorAll('.nav .it').forEach(function(n,i){n.setAttribute('data-nav',i)});
 document.querySelectorAll('.seal').forEach(function(s){s.setAttribute('data-seal','1')});
 document.querySelectorAll('.back').forEach(function(s){s.setAttribute('data-back','1')});
 document.querySelectorAll('.body > .cd').forEach(function(c,i){
   if(c.querySelector('svg path[d^="M15 5l-7 7"]')) c.setAttribute('data-card',i);
   var box=c.querySelector('div[style*="border-radius:24px"]');
   if(box){c.setAttribute('data-chk','1'); box.setAttribute('data-box','1');}
 });
 var opts=[].slice.call(document.querySelectorAll('.body > div')).filter(function(d){return /border-radius:44px/.test(d.getAttribute('style')||'')});
 if(QUIZ!==null&&opts.length){
   opts.forEach(function(d,i){
     d.setAttribute('data-opt',i);
     d.setAttribute('style',NEU+';border-radius:44px;padding:50px 54px;font-size:50px;font-weight:600;margin-bottom:28px;box-shadow:0 22px 40px -24px rgba(60,40,10,.4);display:flex;justify-content:space-between');
     /* keep span in place so token indices stay stable; tick is stripped later */
     if(i===QUIZ) d.setAttribute('data-correct','1');
   });
 }
 if(TF!==null){
   var tfs=[].slice.call(document.querySelectorAll('.body div[style*="border-radius:50px"]')).filter(function(d){return /^(صح|غلط)$/.test(d.textContent.trim())});
   tfs.forEach(function(d){
     var v=d.textContent.trim()==='صح';
     d.setAttribute('data-tf',v?'1':'0');
     d.setAttribute('style','flex:1;border-radius:50px;padding:70px 20px;text-align:center;background:#FFFCF4;color:#0B4C3D;font-size:62px;font-weight:700;border:2px solid rgba(200,162,74,.6)');
     if(v===TF) d.setAttribute('data-correct','1');
   });
 }
 function finish(){
   var map={},n=0;
   var walk=document.createTreeWalker(document.querySelector('.screen'),NodeFilter.SHOW_TEXT,{acceptNode:function(t){
      if(t.parentElement.closest('script')) return NodeFilter.FILTER_REJECT;
      if(t.parentElement.hasAttribute('data-box')) return NodeFilter.FILTER_REJECT;
      if(!t.nodeValue.trim()) return NodeFilter.FILTER_REJECT;
      return NodeFilter.FILTER_ACCEPT;}});
   var nodes=[]; while(walk.nextNode()) nodes.push(walk.currentNode);
   nodes.forEach(function(t){var k=CODE+'_'+(n++); map[k]=t.nodeValue; t.nodeValue='{{'+k+'}}';});
   var st=[].map.call(document.querySelectorAll('head style'),function(x){return x.textContent}).join('\n');
   var payload={code:CODE,title:TITLE,sub:SUB,html:document.querySelector('.screen').innerHTML,styles:st,map:map};
   document.title='OUT:'+btoa(unescape(encodeURIComponent(JSON.stringify(payload))));
 }
 var ready=(document.fonts&&document.fonts.ready)?document.fonts.ready:Promise.resolve();
 ready.then(function(){return new Promise(function(r){setTimeout(r,900);});}).then(finish);
})();
