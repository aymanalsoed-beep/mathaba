#!/usr/bin/env python3
"""أصول النشر مستقلة: يبني من مواصفة مختصرة (specs/NNN.py) ملف data/usul/8NN_nashr_*.json ونصوص النشر الحرفية
data/usul/nashr/NNN.txt، ثم يشغل gen_usul. الاستعمال: nusul.py specs/800_mim_huwa.py [قاعدة البيانات]
المواصفة: SPEC = {'out':'800_nashr_mim_huwa','title':..,'q':{مفتاح:(pid,بداية,نهاية)},
  'rules':[{'base':('040_mim_jam',0) أو None,'title','bab','match','rule','text':مفتاح,'skip_overlap',
            'wujuh':[{'hafs':True,'desc','tay':[أبيات],'who':'قالون~:q1 ورش:q2 ...','form'..}]}]}
الراوي: «اسم~» بخلف، «:مفتاح» نص النشر، «!ملاحظة_بشرطات» ملاحظة، «@ك1,ك2» only، «-ك1,ك2» except."""
import json, os, re, subprocess, sys, urllib.request, importlib.util
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
ROOT = os.environ.get('ROOT', '/home/user/mathaba/sites/maknaz')
CACHE = os.environ.get('NCACHE', '/tmp/nashrp')
RAWI = {'قالون': 'نافع', 'ورش': 'نافع', 'البزي': 'ابن كثير', 'قنبل': 'ابن كثير', 'السوسي': 'أبو عمرو', 'هشام': 'ابن عامر',
        'ابن ذكوان': 'ابن عامر', 'شعبة': 'عاصم', 'حفص': 'عاصم', 'خلاد': 'حمزة', 'أبو الحارث': 'الكسائي',
        'ابن وردان': 'أبو جعفر', 'ابن جماز': 'أبو جعفر', 'رويس': 'يعقوب', 'روح': 'يعقوب', 'إسحاق': 'خلف', 'إدريس': 'خلف'}
TAG = re.compile(r'<[^>]+>'); DI = re.compile(r'[\u064B-\u0652\u0670\u0640]')
NM = {'أ': 'ا', 'إ': 'ا', 'آ': 'ا', 'ى': 'ي', 'ة': 'ه'}

def page(p):
    f = f'{CACHE}/{p}.json'
    if not os.path.exists(f):
        os.makedirs(CACHE, exist_ok=True)
        with urllib.request.urlopen(f'https://api.turath.io/page?book_id=22642&pg={p}&ver=3') as r: open(f, 'wb').write(r.read())
    import html
    d = json.load(open(f)); m = d['meta']; m = json.loads(m) if isinstance(m, str) else m
    t = re.split(r'<hr', d['text'])[0]
    return html.unescape(TAG.sub('', t)), m

def plainmap(t):
    out, idx = [], []
    for i, c in enumerate(t):
        if DI.match(c): continue
        out.append(NM.get(c, c)); idx.append(i)
    return ''.join(out), idx
plain = lambda s: ''.join(NM.get(c, c) for c in s if not DI.match(c))

def extract(pid, s, e):
    texts, metas = [], []
    for p in (pid, pid + 1, pid + 2):
        t, m = page(p); texts.append(t); metas.append(m)
    full = '\n'.join(texts); pt, idx = plainmap(full)
    a = pt.find(plain(s)); assert a >= 0, ('لا بداية', pid, s)
    b = pt.find(plain(e), a); assert b >= 0, ('لا نهاية', pid, e)
    b += len(plain(e))
    txt = full[idx[a]:idx[b - 1] + 1]
    # حركة آخر حرف
    j = idx[b - 1] + 1
    while j < len(full) and DI.match(full[j]): txt += full[j]; j += 1
    # الصفحة: صفحة البداية (وإن عبر الصفحة: من-إلى)
    lens = [len(x) + 1 for x in texts]
    def pg(i):
        n = 0
        for k, L in enumerate(lens):
            if i < n + L: return metas[k]
            n += L
    m1, m2 = pg(idx[a]), pg(idx[b - 1])
    txt = re.sub(r'\s*\(\d+\)|\s*[¬]\d+', '', txt.replace('\n', ' '))
    txt = re.sub(r'\s+', ' ', txt).replace(' ،', '،').strip()
    p1, p2 = str(m1['page']), str(m2['page'])
    return txt, str(m1.get('vol', '')), p1 if p1 == p2 else f'{p1}-{p2}'

def who_list(s, texts, deftext):
    out = []
    for tok in s.split():
        m = re.match(r'^([^~:!@\-]+)(~?)(?::(\w+))?(?:!([^@\-]+))?(?:@([\d:,]+))?(?:-([\d:,]+))?$', tok)
        assert m, tok
        name, kh, tk, note, only, exc = m.groups()
        name = name.replace('_', ' ')
        if '/' in name: name, qari = name.split('/')
        else: qari = RAWI.get(name)
        a = {'p': name}
        if qari: a['qari'] = qari
        if kh: a['khulf'] = True
        a['text'] = tk or deftext
        assert a['text'] in texts, a['text']
        if note: a['note'] = note.replace('_', ' ')
        if only: a['only'] = only.split(',')
        if exc: a['except'] = exc.split(',')
        out.append(a)
    return out

def build(spec_file, db):
    sp = importlib.util.spec_from_file_location('s', spec_file); mod = importlib.util.module_from_spec(sp); sp.loader.exec_module(mod)
    S = mod.SPEC; name = S['out']
    lines, texts = [], {}
    os.makedirs(f'{ROOT}/data/usul/nashr', exist_ok=True)
    tf = f'data/usul/nashr/{name}.txt'
    for k, (pid, s, e) in S['q'].items():
        t, vol, p = extract(pid, s, e)
        lines.append(t); texts[k] = {'source': 'النشر', 'volume': vol or '1', 'page': p, 'file': tf, 'line': len(lines)}
    open(f'{ROOT}/{tf}', 'w', encoding='utf-8').write('\n'.join(lines) + '\n')
    rules = []
    for r in S['rules']:
        base = {}
        if r.get('base'):
            f, i = r['base']; base = json.load(open(f'{ROOT}/data/usul/{f}.json'))['rules'][i]
        ru = {'title': r.get('title', base.get('title')), 'bab': r.get('bab', base.get('bab')), 'text': r['text'], 'rule': r['rule'],
              'match': r.get('match', base.get('match'))}
        if r.get('skip_overlap', base.get('skip_overlap')): ru['skip_overlap'] = True
        ws = []
        for j, w in enumerate(r['wujuh']):
            bw = base['wujuh'][w['bw']] if 'bw' in w else {}
            x = {k: v for k, v in bw.items() if k in ('hafs', 'desc', 'form', 'forms')}
            x.update({k: v for k, v in w.items() if k in ('hafs', 'desc', 'form', 'forms')})
            x['shahid'] = [['الطيبة', n] for n in w.get('tay', [])]
            x['who'] = who_list(w['who'], texts, r['text'])
            ws.append(x)
        ru['wujuh'] = ws
        rules.append(ru)
    seed = f"db/seed/{name.replace('_nashr_', '_nusul_')}.sql"
    J = {'title': S['title'], 'marja': 'tayyiba', 'out': seed, 'texts': texts, 'rules': rules}
    if S.get('abwab'): J['abwab'] = S['abwab']
    jp = f'{ROOT}/data/usul/{name}.json'
    open(jp, 'w', encoding='utf-8').write(json.dumps(J, ensure_ascii=False, indent=1) + '\n')
    if db:
        subprocess.run(['python3', 'scripts/gen_usul.py', db, f'data/usul/{name}.json'], cwd=ROOT, check=True)
    return lines

if __name__ == '__main__':
    ls = build(sys.argv[1], sys.argv[2] if len(sys.argv) > 2 else None)
    for i, l in enumerate(ls, 1): print(i, len(l), l[:80], '…', l[-50:])
