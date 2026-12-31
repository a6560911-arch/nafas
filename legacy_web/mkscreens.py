BROOM='<svg width="110" height="110" viewBox="0 0 24 24" fill="none" aria-hidden="true"><path d="M16.2 2.8 11.6 8.2" stroke="#0B4C3D" stroke-width="1.8" stroke-linecap="round"/><path d="M8.6 8.1 13.2 9.6 15.6 17.2 6.2 17.2 Z" fill="#F3D99B" stroke="#0B4C3D" stroke-width="1.4" stroke-linejoin="round"/><path d="M9.6 11.2 9.2 17.2 M11.4 11.8 11.4 17.2 M13.2 11.6 13.6 17.2" stroke="#0B4C3D" stroke-width="1.1" stroke-linecap="round"/></svg>'
import json,re,importlib.util,sys
sys.path.insert(0,'/home/sandbox/nafas')
import tagger
spec=importlib.util.spec_from_file_location('order','order.py');o=importlib.util.module_from_spec(spec);spec.loader.exec_module(o)
codes=[c for c,_,_ in o.O]
CORR = {
 "S06_7": "كمّل من هنا", "C01_7": "كمّل من هنا", "C05_10": "يلا نجرّب",
 "S03_11": "إيه اللي يفكّرك بالمواعيد؟", "S02_6": "ابني أو بنتي عندهم ربو",
 "A08_4": "نتائج الفحوصات", "A11_5": "أشيل الغطا وهزّ البخاخ",
 "A18_7": "خُد خطتك وعلاجك معاك", "P11_11": "نَفَس بطيء وعدّ ١٠",
 "S04_5": "نَفَسك النهاردة", "C14_9": "خُد نَفَس بطيء",
 "C13_11": "خُد نَفَس بطيء وعدّ ١٠", "C09_5": "نَفَسي تقيل شوية",
 "C11_5": "نَفَسي تقيل أوي", "C12_4": "نَفَسك تقيل أوي. تعمل إيه؟",
 "A16_3": "قايمة مراجعة", "P04_3": "قايمة المحفزات",
 "P08_3": "٤ أسئلة جاهزة", "P22_9": "٤ أسئلة",
}
def fix(t,v):
    v=CORR.get(t,v)
    return v.replace('كحة','كحّة')
raw={}
for c in codes: raw[c]=json.load(open('/tmp/bake_out/%s.json'%c))
PAIRS={}
for c,d in raw.items():
    for t,v in d['map'].items():
        nv=fix(t,v)
        if nv!=v: PAIRS[v]=nv
def apply_all(s):
    for old in sorted(PAIRS,key=len,reverse=True):
        s=s.replace(old,PAIRS[old])
    return s.replace('كحة','كحّة')
out=[];lines=['/* nafas content file */','window.CONTENT={']
for c in codes:
    d=raw[c]; html=d['html']; vals=dict(d['map'])
    toks=re.findall(r'\{\{([A-Z0-9_]+)\}\}',html)
    assert set(toks)<=set(vals),(c,sorted(set(toks)-set(vals))[:5])
    parts=html.split('<div ')
    for i,p in enumerate(parts):
        if 'data-correct' in p:
            for t in re.findall(r'\{\{([A-Z0-9_]+)\}\}',p):
                if vals.get(t,'').strip()=='\u2713':
                    parts[i]=parts[i].replace('{{%s}}'%t,''); vals.pop(t,None)
    html=apply_all('<div '.join(parts))
    if d['code']=='S04':
        out_styles=d['styles'].replace('.tools{top:1190px}','.tools{top:1256px}')
    else:
        out_styles=d['styles']
    html=tagger.tag(html,{'S02':3,'S04':4,'S05':4,'S11':6,'A19':4,'A13':3,'C19':6}.get(d['code']))
    if d['code']=='C08':
        html=html.replace('<div style="font-size:110px">{{C08_4}}</div>','<div>'+BROOM+'</div>')
    out.append({'code':d['code'],'title':apply_all(d['title']),'sub':apply_all(d['sub']),
                'cap':apply_all(d['cap']),'styles':out_styles,'html':html})
    lines.append('  /* == %s -- %s */'%(d['code'],apply_all(d['cap'])))
    for t in re.findall(r'\{\{([A-Z0-9_]+)\}\}',html):
        lines.append('  "%s": %s,'%(t,json.dumps(fix(t,vals[t]),ensure_ascii=False)))
lines.append('};')
open('www/content.js','w').write('\n'.join(lines)+'\n')
open('www/screens.js','w').write('window.SCREENS=['+','.join(json.dumps(x,ensure_ascii=False) for x in out)+'];')
json.dump(PAIRS,open('/tmp/pairs.json','w'),ensure_ascii=False)
keys=set(re.findall(r'"([A-Z0-9_]+)":',open('www/content.js').read()))
toks=set()
for x in out: toks|=set(re.findall(r'\{\{([A-Z0-9_]+)\}\}',x['html']))
print('screens',len(out),'tokens',len(toks),'keys',len(keys),'missing',sorted(toks-keys)[:5],'pairs',len(PAIRS))
