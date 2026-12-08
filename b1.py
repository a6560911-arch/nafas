from gen import *
# S2 track choice
def card(t,d,p,tag=''):
    return '<div class="cd"><div class="row"><div class="ic">%s</div><div style="flex:1"><h3>%s</h3><p>%s</p></div><svg width="40" height="40" viewBox="0 0 24 24" fill="none"><path d="M15 5l-7 7 7 7" stroke="#C8A24A" stroke-width="2.2" stroke-linecap="round"/></svg></div></div><div class="gap"></div>'%(ico(p),t,d)
b=card('أنا عندي ربو','نتعلم سوا ونمشي على خطة دكتورك','M12 3c2 3 5 5 5 9a5 5 0 01-10 0c0-4 3-6 5-9z')
b+=card('ابني أو بنتي عندها ربو','دليل لولي الأمر ومتابعة بسيطة','M12 12.4a3.4 3.4 0 100-6.8 3.4 3.4 0 000 6.8zM5 20c1.6-3.6 4-5.2 7-5.2s5.4 1.6 7 5.2')
b+=card('أنا طفل وعايز ألعب وأتعلم','رحلة ومحطات مع نَفَس','M12 3l2.5 5.5 6 .7-4.5 4 1.3 6L12 16.2 6.7 19.2 8 13.2 3.5 9.2l6-.7z')
b+='<div class="doc">تقدر تغيّر اختيارك في أي وقت من «حسابي»</div>'
page('s_track','تحب تبدأ إزاي؟','اختار اللي يناسبك، والباقي علينا',b,hh=560,bt=640,mascot=(('left:660px;top:250px;'),200,240) )
