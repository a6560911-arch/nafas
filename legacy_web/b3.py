from gen import *
# S7 emergency card
def step(n,t,d=''):
    return '<div class="cd" style="padding:38px 44px;margin-bottom:26px"><div class="row"><div style="flex:none;width:96px;height:96px;border-radius:50%%;background:radial-gradient(120%% 120%% at 32%% 24%%,#FF8E6B,#D8452B);color:#FFF6E6;font-size:54px;font-weight:700;display:flex;align-items:center;justify-content:center;box-shadow:0 12px 22px -10px rgba(120,26,10,.6),0 0 0 2px #E6C97F">%s</div><div style="flex:1"><h3 style="font-size:46px;margin:0">%s</h3>%s</div></div></div>'%(n,t,('<p>%s</p>'%d) if d else '')
b=step('١','اقعد في وضع مريح','وعدّل ضهرك، ومتنامش على ضهرك')+step('٢','خد العلاج السريع','زي ما الدكتور كاتبه بالظبط')+step('٣','تنفّس بهدوء','شهيق من مناخيرك، وزفير بطيء')
b+='<div class="cd" style="background:linear-gradient(180deg,#FF8A66,#D8452B);border-color:#E6C97F;margin-top:10px"><h3 style="color:#FFF6E6;font-size:46px">لو مفيش تحسّن، أو الكلام صعب، أو الشفايف زرقا</h3><p style="color:#FFF1E0;font-size:40px;font-weight:600;margin-top:8px">اتصل بالإسعاف ١٢٣ فورًا</p></div>'
ex='<div style="position:absolute;left:88px;right:88px;bottom:150px;z-index:25"><div class="btn coral" style="gap:24px">'+'اتصل ١٢٣ دلوقتي'+'</div></div>'
page('s_emerg','لو التعب زاد','اهدى، وخطوة ورا خطوة',b,hh=500,bt=560,extra=ex)
# S8 action plan (three zones)
def zone(c1,c2,t,d,i):
    return '<div style="display:flex;margin-bottom:26px;border-radius:44px;overflow:hidden;border:1.5px solid rgba(200,162,74,.5);box-shadow:0 26px 44px -26px rgba(60,40,10,.4);background:#FFFCF4"><div style="width:170px;background:linear-gradient(180deg,%s,%s);display:flex;align-items:center;justify-content:center;color:#FFF;font-size:70px;font-weight:700;flex:none">%s</div><div style="padding:38px 44px;flex:1"><h3 style="margin:0 0 8px;font-size:48px;color:#0B4C3D">%s</h3><p style="font-size:34px;line-height:1.6;color:#4C5B53;margin:0">%s</p></div></div>'%(c1,c2,i,t,d)
b=zone('#3E9B6E','#1E6A4B','الأخضر: كويس','بتتنفس عادي وتلعب وتنام من غير كحّة. كمّل على خطتك زي ما الدكتور كاتبها.','✓')
b+=zone('#E3B54A','#B88720','الأصفر: انتبه','كحّة أو صفير أو ضيق بسيط. اعمل اللي في خطتك زي ما الدكتور كاتبه، وراقب.','!')
b+=zone('#FF7A57','#C93E22','الأحمر: طوارئ','ضيق شديد أو كلام متقطّع. افتح بطاقة الطوارئ واتصل بالإسعاف.','!!')
b+='<div class="doc" style="margin-top:6px">الخطة دي بتتكتب مع دكتورك، مش من التطبيق</div>'
page('s_plan','خطة العمل','٣ ألوان بتقولك تعمل إيه',b,hh=500,bt=560,extra=mas('m8',60,1980,300,350)+bubble('احفظها وورّيها لدكتورك.',390,2060,72),nav=2)
