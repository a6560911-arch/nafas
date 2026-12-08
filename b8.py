from gen import *
import re
def L(t,d=''): return '<div class="cd"><h3>%s</h3>%s</div>'%(t,('<p>%s</p>'%d) if d else '')
def chk(t,on): 
    box='<div style="flex:none;width:80px;height:80px;border-radius:24px;%s;display:flex;align-items:center;justify-content:center;color:#FFF;font-size:56px">%s</div>'%('background:linear-gradient(180deg,#3E9B6E,#1E6A4B);box-shadow:0 0 0 2px #E6C97F' if on else 'background:#FFFCF4;border:3px solid #C8A24A','✓' if on else '')
    return '<div class="cd" style="padding:46px 48px;margin-bottom:26px"><div class="row">%s<h3 style="font-size:50px;margin:0;flex:1">%s</h3></div></div>'%(box,t)
def fin(name):
    s=open(name+'.html').read()
    s=s.replace('</style></head>','.body .cd{padding-top:64px!important;padding-bottom:64px!important;margin-bottom:32px!important}.body .cd p{font-size:38px!important}.body .cd h3{font-size:56px!important}</style></head>')
    open(name+'.html','w').write(s)
# P1
b='<div class="cd" style="padding:24px"><svg width="978" height="420" viewBox="0 0 978 420"><circle cx="250" cy="210" r="170" fill="#F7E7D0" stroke="#C8A24A" stroke-width="4"/><circle cx="250" cy="210" r="110" fill="#FBD9CC"/><circle cx="250" cy="210" r="50" fill="#FFF6EC"/><circle cx="728" cy="210" r="170" fill="#F7E7D0" stroke="#C8A24A" stroke-width="4"/><circle cx="728" cy="210" r="140" fill="#E58C78"/><circle cx="728" cy="210" r="22" fill="#FFF6EC"/></svg></div><div class="gap"></div>'
b+=L('ربو الطفل مش برد','بيرجع كل شوية ومحتاج متابعة')+L('شعب الطفل أضيق','فبتتأثر أسرع من الكبار')+L('بيتحكم فيه','بخطة دكتور الأطفال')
page('p_what','ربو الأطفال','الوحدة ١',b,hh=500,bt=560); fin('p_what')
# P2
def lv(t,d,c): return '<div class="cd" style="border-right:18px solid %s"><h3>%s</h3><p>%s</p></div>'%(c,t,d)
b=lv('تقدر تستنى وتراقب','كحة خفيفة من غير ضيق نفس','#3E9B6E')+lv('كلّم الدكتور النهاردة','كحة بالليل أو صفير مستمر','#E3B54A')+lv('طوارئ فورًا','كلام متقطع، شفايف زرقا، ضيق شديد','#D8452B')
page('p_worry','إمتى تقلق؟','الوحدة ١',b,hh=500,bt=560); fin('p_worry')
# P4
b=chk('غسيل المخدات والملايات بانتظام',True)+chk('تقليل السجاد والستاير',True)+chk('مفيش حيوانات في أوضة النوم',False)+chk('مفيش تدخين في البيت',True)+chk('تجنّب العطور القوية',False)
page('p_home','بيت أنضف','شيك ليست المحفزات',b,hh=500,bt=560); fin('p_home')
# P5
b=L('كحة بالليل','')+L('صفير في الصدر','')+L('بيتعب بسرعة وهو بيلعب','')+L('مش بيكمل الجملة','وده علامة خطر')
page('p_signs','اللي طفلك مش بيقوله','علامات تلاحظها',b,hh=500,bt=560); fin('p_signs')
# P6
def kv(k,v): return '<div style="display:flex;justify-content:space-between;align-items:center;padding:30px 0;border-bottom:1.5px solid rgba(200,162,74,.35)"><span style="font-size:40px;color:#4C5B53">%s</span><span style="font-size:46px;font-weight:700;color:#0B4C3D">%s</span></div>'%(k,v)
b='<div class="cd">'+kv('الوقت','٩:٣٠ مساءً')+kv('المدة','٢٠ دقيقة')+kv('المحفز','تراب')+kv('اللي اتعمل','الخطة زي ما الدكتور كاتبها')+kv('الاستجابة','اتحسّن')+'</div>'
page('p_log','سجل نوبة سلمى','دقيقة واحدة',b,hh=500,bt=560,extra=btn('احفظ','gold',150)); fin('p_log')
# P13 school
b=L('الأعراض اللي تظهر','كحة، صفير، تعب مع الحركة')+L('مين يتصل بمين','ماما أولًا، وبعدين الطبيب')+L('البخاخ في المدرسة','بإذن مكتوب من الأهل والدكتور')+L('لو النفس تقيل جدًا','اتصلوا ١٢٣ فورًا')
page('p_school','خطة المدرسة','للمدرّسة والممرّضة',b,hh=500,bt=560,extra=btn('شارك الخطة','gold',150)); fin('p_school')
# P18 attack
def num(n,t): return '<div class="cd" style="padding:40px 48px"><div class="row"><div style="flex:none;width:92px;height:92px;border-radius:50%%;background:radial-gradient(120%% 120%% at 32%% 24%%,#FF8E6B,#D8452B);color:#FFF6E6;font-size:52px;font-weight:700;display:flex;align-items:center;justify-content:center;box-shadow:0 0 0 2px #E6C97F">%s</div><h3 style="font-size:48px;margin:0;flex:1">%s</h3></div></div>'%(n,t)
b=num('١','اجلسي مع سلمى وطمّنيها')+num('٢','العلاج زي ما الدكتور كاتبه')+num('٣','راقبي ٢٠ دقيقة')+num('٤','مفيش تحسن؟ اتصلي ١٢٣')
page('p_attack','لو سلمى اتعبت','خطوة بخطوة',b,hh=500,bt=560,extra=btn('اتصل ١٢٣ دلوقتي','coral',150)); fin('p_attack')
