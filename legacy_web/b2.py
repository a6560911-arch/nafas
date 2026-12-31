from gen import *
# S3 setup
b='<p class="lbl">اسمك أو اسم بطل الحكاية</p><div class="cd" style="padding:44px 52px"><div style="font-size:48px;font-weight:600;color:#0B4C3D;display:flex;align-items:center;justify-content:space-between"><span>سلمى</span><span style="width:4px;height:58px;background:#C8A24A"></span></div></div><div class="gap"></div>'
b+='<p class="lbl">السن تقريبًا</p><div style="margin-top:6px">'+pill('٦–٩')+pill('١٠–١٣',True)+pill('١٤–١٧')+pill('١٨+')+'</div><div class="gap"></div>'
b+='<p class="lbl">إيه اللي يفتكّرك بالمواعيد؟</p><div class="cd" style="padding:40px 52px"><div class="row"><div style="flex:1"><h3 style="font-size:44px;margin:0">تذكير يومي</h3><p style="font-size:32px">الساعة ٨:٠٠ مساءً</p></div><div style="width:130px;height:74px;border-radius:40px;background:linear-gradient(180deg,#145F4B,#0A3D30);position:relative;box-shadow:0 0 0 2px #E6C97F inset"><i style="position:absolute;left:8px;top:8px;width:58px;height:58px;border-radius:50%;background:#FBEBBF"></i></div></div></div>'
ex=bubble('هنجهّز كل حاجة على مقاسك.',520,1900)+mas('m3',60,1810,430,510)+btn('كمّل','gold',150)
page('s_setup','نظبّط الأول','دقيقة واحدة بس',b,hh=520,bt=590,extra=ex)
# S5 parent home
def stat(n,t): return '<div class="cd" style="flex:1;padding:40px 24px;text-align:center"><div style="font-family:Aref Ruqaa;font-size:92px;color:#0B4C3D;line-height:1">%s</div><p style="font-size:30px;margin-top:8px">%s</p></div>'%(n,t)
b='<div class="cd" style="background:linear-gradient(180deg,#0D4A3B,#062E24);border-color:#E6C97F"><p style="color:#F3D99B;font-size:32px">النهاردة</p><h3 style="color:#FCF7EC;font-size:56px;margin-top:6px">سلمى كويسة الحمد لله</h3><p style="color:rgba(247,238,220,.8)">ما سجّلناش أي أعراض من الصبح</p><div style="margin-top:28px;display:flex;gap:16px"><span class="chip ondark">رحلة سلمى: المحطة ٣</span></div></div><div class="gap"></div>'
b+='<div style="display:flex;gap:24px">'+stat('٧','أيام كويسة')+stat('٢','ليالي فيها كحّة')+stat('٥','مرات خدت العلاج')+'</div><div class="gap"></div>'
b+='<div class="cd"><div class="row"><div class="ic">'+ico('M6 3.5h9l4 4v13H6z M9 12h6 M9 16h6')+'</div><div style="flex:1"><h3>خطة سلمى</h3><p>زي ما الدكتور كاتبها</p></div></div></div><div class="gap"></div>'
b+='<div class="cd"><div class="row"><div class="ic">'+ico('M12 3c2 3 5 5 5 9a5 5 0 01-10 0c0-4 3-6 5-9z')+'</div><div style="flex:1"><h3>سجّل عرض جديد</h3><p>٣٠ ثانية بس</p></div></div></div>'
page('s_phome','أهلًا يا ماما','صحة سلمى في مكان واحد',b,hh=500,bt=560,nav=0)
