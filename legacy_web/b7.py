from gen import *
def L(t,d=''): return '<div class="cd" style="padding:46px 48px;margin-bottom:26px"><h3 style="font-size:52px;margin:0 0 8px">%s</h3>%s</div>'%(t,('<p>%s</p>'%d) if d else '')
def tagc(t,c='#0B4C3D'): return '<div style="display:inline-block;background:%s;color:#FBF3DE;border-radius:40px;padding:14px 34px;font-size:32px;font-weight:600;margin:0 0 0 14px">%s</div>'%(c,t)
foot='<div class="doc">كل خطوة علاج «زي ما الدكتور كاتبه»</div>'
# A1
b='<div class="cd" style="padding:24px"><svg width="978" height="460" viewBox="0 0 978 460"><circle cx="250" cy="230" r="190" fill="#F7E7D0" stroke="#C8A24A" stroke-width="4"/><circle cx="250" cy="230" r="120" fill="#FBD9CC"/><circle cx="250" cy="230" r="60" fill="#FFF6EC"/><circle cx="728" cy="230" r="190" fill="#F7E7D0" stroke="#C8A24A" stroke-width="4"/><circle cx="728" cy="230" r="150" fill="#E58C78"/><circle cx="728" cy="230" r="26" fill="#FFF6EC"/></svg></div><div class="gap"></div>'
b+=L('مرض مزمن في الشعب الهوائية','بيزيد ويقل، ومحتاج متابعة مستمرة')+L('مش برد وبيعدّي','ومش بيتعدّى من شخص لشخص')+L('بيتحكم فيه','لما تمشي على خطة دكتورك')
page('a_what','إيه هو الربو؟','الوحدة ١',b,hh=500,bt=560,extra=mas('a1',40,2060,260,310))
# A3
def grp(t,items): return '<div class="cd" style="padding:44px 48px;margin-bottom:26px"><h3 style="font-size:50px;margin:0 0 24px">%s</h3><div>%s</div></div>'%(t,''.join(pill(i) for i in items))
b=grp('في البيت',['تراب','دخان','ريحة قوية','عفن'])+grp('في الشغل',['كيماويات','غبار','دخان'])+grp('الجو',['خماسين','برد','رطوبة'])+grp('المجهود',['جري','سلالم','ضحك كتير'])
page('a_trig','المحفزات','الوحدة ٢',b,hh=500,bt=560,extra=mas('a3',40,2060,260,310)+bubble('اختار اللي بيزعجك.',330,2130,72))
# A5 control
def q(t,y): return '<div class="cd" style="padding:40px 48px;margin-bottom:22px"><div class="row"><div style="flex:1"><h3 style="font-size:44px;margin:0;line-height:1.5">%s</h3></div>%s%s</div></div>'%(t,pill('لأ',not y).replace('margin:0 0 18px 18px','margin:0'),pill('أيوه',y).replace('margin:0 0 18px 18px','margin:0'))
b=q('في الأسبوع اللي فات، صحيت بالليل بسبب الربو؟',False)+q('كان عندك أعراض أكتر من مرتين؟',True)+q('الربو حدّ نشاطك؟',False)+q('محتاج علاج الإنقاذ أكتر من مرتين؟',False)
b+='<div class="cd" style="background:linear-gradient(180deg,#0D4A3B,#062E24);border-color:#E6C97F;text-align:center"><p style="color:#F3D99B">نتيجتك</p><h3 style="color:#FCF7EC;font-size:64px;margin:6px 0">متحكّم جزئيًا</h3><p style="color:rgba(247,238,220,.85)">ورّي النتيجة لدكتورك</p></div>'
page('a_ctrl','اختبار التحكم','٤ أسئلة بس',b,hh=500,bt=560,extra=mas('a5',40,2080,240,290))
# A7
def tst(t,d): return '<div class="cd" style="padding:44px 48px;margin-bottom:26px"><div class="row"><div class="ic" style="width:120px;height:120px">%s</div><div style="flex:1"><h3 style="font-size:50px;margin:0">%s</h3><p>%s</p></div></div></div>'%(ico('M4 12h4l2-6 4 12 2-6h4','#F3D99B'),t,d)
b=tst('قياس التنفس','بيقيس قد إيه الهوا بيطلع من رئتك')+tst('اختبار الاستجابة','بيشوف الشعب بترد ولا لأ')+tst('تحليل الزفير','بيقيس الالتهاب')+tst('ذروة الجريان','قياس بسيط في البيت')
b+='<div class="cd" style="background:linear-gradient(180deg,#0D4A3B,#062E24);border-color:#E6C97F"><p style="color:#F7EEDC;font-size:36px">التشخيص بيحتاج فحوصات عند الدكتور. مش تخمين ومش من التطبيق.</p></div>'
page('a_diag','التشخيص','الوحدة ٤',b,hh=500,bt=560,extra=mas('a7',40,2100,230,270))
# A9
def card2(t,d,c1,c2,s): return '<div style="border-radius:48px;overflow:hidden;margin-bottom:34px;background:linear-gradient(180deg,%s,%s);padding:60px 54px;box-shadow:0 30px 50px -28px rgba(60,40,10,.5);border:2px solid #E6C97F"><div style="font-size:34px;color:rgba(255,255,255,.8)">%s</div><h3 style="font-size:66px;margin:6px 0 12px;color:#FFF">%s</h3><p style="font-size:38px;color:#FFF;opacity:.92">%s</p></div>'%(c1,c2,s,t,d)
b=card2('الوقائي','بتاخده كل يوم حتى لو مفيش أعراض','#1E7A5A','#0A3D30','كل يوم')+card2('الإنقاذ','بتاخده عند الحاجة وبسرعة','#3C6E8F','#1B3B52','عند اللزوم')
b+='<div class="cd"><p>مين ياخد إيه وإمتى؟ دكتورك بيحدّد، والتطبيق بيذكّرك.</p></div>'
page('a_meds','العلاج','الوقاية والإنقاذ',b,hh=500,bt=560,extra=foot.replace('class="doc"','class="doc" style="position:absolute;left:0;right:0;top:1900px"')+mas('a9',40,2000,260,310))
# A15 attack
def num(n,t): return '<div class="cd" style="padding:40px 48px;margin-bottom:24px"><div class="row"><div style="flex:none;width:92px;height:92px;border-radius:50%%;background:radial-gradient(120%% 120%% at 32%% 24%%,#FF8E6B,#D8452B);color:#FFF6E6;font-size:52px;font-weight:700;display:flex;align-items:center;justify-content:center;box-shadow:0 0 0 2px #E6C97F">%s</div><h3 style="font-size:48px;margin:0;flex:1">%s</h3></div></div>'%(n,t)
b=num('١','اقعد واهدى')+num('٢','خد علاج الإنقاذ زي ما الدكتور كاتبه')+num('٣','راقب نفسك ٢٠ دقيقة')+num('٤','مفيش تحسن؟ اتصل ١٢٣')+num('٥','بعدها كلّم دكتورك')
b+='<div class="cd" style="background:linear-gradient(180deg,#FF8A66,#D8452B);border-color:#E6C97F;text-align:center"><h3 style="color:#FFF6E6;font-size:54px;margin:0">اتصل ١٢٣ دلوقتي</h3></div>'
page('a_attack','لو جتلك نوبة','خطوة بخطوة',b,hh=500,bt=560,extra=mas('a15',40,2090,230,280))
# A20 report
def kv(k,v,c='#0B4C3D'): return '<div style="display:flex;justify-content:space-between;align-items:center;padding:30px 0;border-bottom:1.5px solid rgba(200,162,74,.35)"><span style="font-size:40px;color:#4C5B53">%s</span><span style="font-size:48px;font-weight:700;color:%s">%s</span></div>'%(k,c,v)
b='<div class="cd" style="padding:50px 54px"><h3 style="font-size:50px;margin-bottom:10px">ملخص ٣ شهور</h3>'+kv('التحكم','جزئي','#B88720')+kv('عدد النوبات','٢')+kv('مرات استخدام الإنقاذ','٦')+kv('الالتزام بالعلاج','٨٥٪','#1E6A4B')+'</div><div class="gap"></div>'
b+='<div class="cd" style="padding:24px"><svg width="930" height="260" viewBox="0 0 930 260"><path d="M20 200 C 150 190 220 90 340 120 C 470 150 520 60 650 80 C 760 100 820 150 910 70" fill="none" stroke="#1E6A4B" stroke-width="10" stroke-linecap="round"/><path d="M20 230H910" stroke="#C8A24A" stroke-opacity=".5" stroke-width="3"/></svg></div>'
page('a_report','تقرير للدكتور','قبل الزيارة',b,hh=500,bt=560,extra=btn('صدّر PDF','gold',150)+'<div class="doc" style="position:absolute;left:0;right:0;top:1900px">التقرير بيلخّص تسجيلك، والدكتور هو اللي يقرر</div>'+mas('a20',40,1990,230,280))
