import subprocess, json, base64, os, sys, re, glob, importlib.util
from concurrent.futures import ThreadPoolExecutor
os.chdir('/home/sandbox/nafas')
spec = importlib.util.spec_from_file_location('order', 'order.py')
om = importlib.util.module_from_spec(spec); spec.loader.exec_module(om)
HERO = {'/downloads/Nafas-hero-01-journey.png': 's1.html',
        '/downloads/Nafas-hero-02-lesson-v2.png': 's2.html',
        '/downloads/Nafas-hero-03-home.png': 's3.html',
        'out/S1.png': 'screens/S1.html'}
MAP = []
for code, png, cap in om.O:
    f = HERO.get(png) or ('Z_' + png[6:-4] + '.html')
    MAP.append((code, f, cap))

src = ''.join(open(f).read() for f in sorted(glob.glob('b[0-9].py')) + ['specs.py'])
QUIZ = {}; TF = {}
for line in src.split('\n'):
    m = re.match(r"\s*mk\('([A-Z0-9]+)'.*?quiz\(.*?\],\s*(\d+)\)", line)
    if m: QUIZ[m.group(1)] = int(m.group(2))
    m = re.match(r"\s*mk\('([A-Z0-9]+)'.*?tf\(.*?,\s*(True|False)\)", line)
    if m: TF[m.group(1)] = (m.group(2) == 'True')
JSBODY = open('bakejs.js').read()

def bake(item):
    code, f, cap = item
    out = '/tmp/bake_out/%s.json' % code
    if os.path.exists(out):
        return code + ' cached'
    try:
        s = open(f).read()
    except Exception as e:
        return code + ' NOFILE ' + f
    js = '<script>' + JSBODY.replace('__CODE__', code).replace('__QUIZ__', json.dumps(QUIZ.get(code))).replace('__TF__', json.dumps(TF.get(code))) + '</script>'
    s = s.replace('</body>', js + '</body>')
    tmp = 'bake_%s.html' % code
    open(tmp, 'w').write(s)
    try:
        r = subprocess.run(['google-chrome', '--headless', '--no-sandbox', '--disable-gpu', '--hide-scrollbars',
                            '--window-size=1170,2532', '--virtual-time-budget=4000', '--dump-dom',
                            'file:///home/sandbox/nafas/' + tmp],
                           capture_output=True, text=True, timeout=90)
        m = re.search(r'<title>OUT:([A-Za-z0-9+/=]+)</title>', r.stdout)
        if not m:
            return code + ' FAIL notitle'
        d = json.loads(base64.b64decode(m.group(1)).decode())
        d['cap'] = cap
        json.dump(d, open(out, 'w'), ensure_ascii=False)
        return code + ' ok %d texts' % len(d['map'])
    except Exception as e:
        return code + ' ERR ' + str(e)[:90]

if __name__ == '__main__':
    only = sys.argv[1:]
    todo = [x for x in MAP if not only or x[0] in only]
    with ThreadPoolExecutor(max_workers=5) as ex:
        for r in ex.map(bake, todo):
            print(r)
