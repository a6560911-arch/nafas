from gen import *
def li(t,d='',p='M9 5l7 7-7 7'):
    return '<div class="cd" style="padding:44px 48px;margin-bottom:26px"><div class="row"><div style="flex:1"><h3 style="font-size:50px;margin:0">%s</h3>%s</div><svg width="44" height="44" viewBox="0 0 24 24" fill="none"><path d="M15 5l-7 7 7 7" stroke="#C8A24A" stroke-width="2.2" stroke-linecap="round"/></svg></div></div>'%(t,('<p>%s</p>'%d) if d else '')
# S11 settings
b=li('الملف الشخصي','سلمى · ١٠ سنين')+li('التذكيرات','٨:٠٠ مساءً')+li('اللغة والخط','عربي · حجم كبير')+li('بيانات دكتوري','للتقرير بس')+li('المصادر','من فين المعلومات')+li('الخصوصية','بياناتك على موبايلك')
page('s_settings','حسابي','',b,hh=420,bt=480,nav=3,extra=mas('s11',60,1930,300,360))
# S12 sources
def src(t,d): return '<div class="cd" style="padding:44px 48px;margin-bottom:26px"><h3 style="font-size:50px;margin:0 0 8px">%s</h3><p>%s</p></div>'%(t,d)
b=src('الدليل العالمي للربو','مبادرة عالمية لإدارة الربو والوقاية منه')+src('منظمة الصحة العالمية','معلومات عامة عن الربو')+src('الجمعيات الطبية للصدر','إرشادات للأطفال والكبار')
b+='<div class="cd" style="background:linear-gradient(180deg,#0D4A3B,#062E24);border-color:#E6C97F"><p style="color:#F7EEDC;font-size:36px">نَفَس للتوعية بس. مش بيشخّص ولا بيوصف علاج. كل علاج يمشي «زي ما الدكتور كاتبه».</p></div>'
page('s_sources','المصادر','معلومات موثوقة',b,hh=500,bt=560,extra=mas('s12',60,1880,330,390)+btn('فهمت','gold',150))
# C9 early signs
def sign(t,c): return '<div class="cd" style="padding:46px 48px;margin-bottom:26px;border-right:16px solid %s"><h3 style="font-size:52px;margin:0">%s</h3></div>'%(c,t)
b=sign('كحّة بالليل','#E3B54A')+sign('نفسي تقيل شوية','#E3B54A')+sign('تعبت بسرعة وأنا بلعب','#E3B54A')+sign('صدري بيصفّر','#E3B54A')
b+='<div class="cd" style="background:linear-gradient(180deg,#F3DCA6,#C29B45);margin-top:10px"><h3 style="color:#0B3B30;font-size:56px;text-align:center;margin:0">قول لأهلك فورًا</h3></div>'
page('c_early','اعرف قبل ما تيجي','محطة ٤',b,hh=500,bt=560,extra=bubble('لما تحس بحاجة منهم، قول لحد كبير.',470,2040)+mas('c9',40,1940,330,390))
# C11 danger
b=sign('مش قادر أتكلم جملة كاملة','#D8452B')+sign('نفسي تقيل أوي','#D8452B')+sign('شفايفي زرقا','#D8452B')
b+='<div class="cd" style="background:linear-gradient(180deg,#FF8A66,#D8452B);border-color:#E6C97F;margin-top:10px"><h3 style="color:#FFF6E6;font-size:62px;text-align:center;margin:0">اتصل بحد كبير فورًا</h3><p style="color:#FFF1E0;text-align:center;font-size:42px;margin-top:10px">أو اضغط زر الطوارئ</p></div>'
page('c_danger','علامات الخطر','محطة ٥',b,hh=500,bt=560,extra=mas('c11',40,1850,380,450)+bubble('دي أهم محطة. احفظها!',470,1980))
# C13 steps
def st(n,t): return '<div class="cd" style="padding:44px 48px;margin-bottom:26px"><div class="row"><div class="ic" style="width:120px;height:120px"><span style="font-size:64px;color:#F3D99B;font-weight:700">%s</span></div><div style="flex:1"><h3 style="font-size:50px;margin:0">%s</h3></div></div></div>'%(n,t)
b=st('١','هزّ الجهاز كويس')+st('٢','ركّب السبيسر')+st('٣','زفير هادي الأول')+st('٤','خُد نفس بطيء وعدّ ١٠')+st('٥','ريّح وكرّر زي ما الدكتور كاتب')
page('c_steps','البخاخ والسبيسر','محطة ٦',b,hh=500,bt=560,extra=bubble('تعالَ أوريك خطوة خطوة.',470,2090)+mas('c13',40,1990,330,390))
# C18 certificate
b='<div style="border-radius:56px;padding:20px;background:linear-gradient(135deg,#F3DCA6,#C29B45,#F3DCA6);box-shadow:0 40px 70px -30px rgba(60,40,10,.6)"><div style="border-radius:44px;background:linear-gradient(180deg,#FFFCF4,#F6EBD4);padding:70px 40px;text-align:center;border:3px solid #fff8"><div style="font-size:38px;color:#8A7439;letter-spacing:4px">شهادة</div><div style="font-family:Aref Ruqaa;font-size:130px;color:#0B4C3D;line-height:1.5;margin:10px 0">سفير النَفَس</div><div class="hair"></div><p style="font-size:42px;margin:34px 0 10px">بتشهد نَفَس إن</p><div style="font-size:90px;font-weight:700;color:#0B4C3D">سلمى</div><p style="font-size:38px;margin-top:20px">خلّصت كل محطات الرحلة بنجاح</p><div style="margin-top:36px;font-size:70px;color:#C8A24A;letter-spacing:12px">★★★</div></div></div>'
page('c_cert','مبروك يا بطل','',b,hh=420,bt=480,extra=mas('c18',40,1950,300,360)+btn('شارك مع أهلك','gold',150))
# C19 badges
def bd(t,on):
    bg='radial-gradient(circle at 35% 30%,#F8E3A8,#C29B45)' if on else '#E6DCC4'
    return '<div style="flex:1;text-align:center"><div style="width:230px;height:230px;border-radius:50%%;margin:0 auto 16px;background:%s;display:flex;align-items:center;justify-content:center;box-shadow:0 20px 34px -16px rgba(60,40,10,.5),0 0 0 4px rgba(255,255,255,.6) inset;font-size:100px;color:%s">%s</div><div style="font-size:36px;font-weight:600;color:#0B4C3D">%s</div></div>'%(bg,'#0B4C3D' if on else '#B5A888','★' if on else '؟',t)
b='<div style="display:flex;gap:20px;margin-bottom:60px">'+bd('متنفّس هادي',1)+bd('عارف المحفزات',1)+bd('بطل البخاخ',0)+'</div><div style="display:flex;gap:20px">'+bd('سفير النَفَس',0)+bd('صاحب الخطة',1)+bd('قوي كل يوم',0)+'</div>'
b+='<div class="cd" style="margin-top:60px;text-align:center"><h3>٣ من ٦ شارات</h3></div>'
page('c_badges','شاراتي','كمّل واكسب كلهم',b,hh=500,bt=600,extra=mas('c19',50,1950,300,360)+bubble('فاضل ٣ بس!',380,2060,72),nav=None)
