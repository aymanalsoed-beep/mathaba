"""يُلحق مقدمات السور ومناسباتها من «موسوعة التفسير البلاغي» (مجمع القرآن الكريم بالشارقة) بعلوم أفنان.

المصدر: data/balagha/hqsa/<سورة>.json في مثابة (من الموقع الرقمي للموسوعة).
- «التعريف العام بالسورة» (k = tarif): كل فقرة معنونة تُلحق نقلًا بمدخل السورة في علمها:
  اسم السورة ← asma، المكي والمدني وترتيب النزول وعد الآي ← makan، مناسبة السورة لما قبلها ← munasabat،
  المحور والموضوعات والخصائص والمقاصد وما لا عنوان له ← maqasid. والفضائل لا تُنقل (أحاديثها تحتاج درجة).
  في الموقع يأتي تعريف السورة أحيانًا في آخر مقطع من السورة التي قبلها، فتُعرف سورته من فقرة «اسم السورة».
- «مناسبة الآية/الآيات لما قبلها» (k = munasaba) في كل مقطع ← tanasub (مدخل أول آية في المقطع)،
  ومناسبة المقطع الأول من السورة ← munasabat (مناسبة السورة لما قبلها).
النقول بلا أرقام صفحات، وأرقام الحواشي [[n]] تُحذف.
السور التي لا تعريف لها في الموقع تُنسخ مقدماتها يدويًا من المطبوع (الخزانة، الكتاب 1100001) في khizana/NNN.txt:
  «@page ج/ص» الصفحة، «@to علم» يوجّه ما بعده (makan|asma|maqasid|munasabat)، «> ملخص» ملاحظة للفقرة التالية،
  وكل سطر فقرة، والسطر المبدوء بـ«+ » تتمة الفقرة السابقة بعد فاصل الصفحة. وتأخذ النقول رقم الصفحة (loc). إعادة التشغيل تستبدل نقول الكتاب السابقة.
التشغيل: python3 scripts/hqsa/merge.py  (من sites/afnan)
"""
import json, os, re

HERE = os.path.dirname(os.path.abspath(__file__))
C = os.path.join(HERE, '../../content')
SRC = os.path.join(HERE, '../../../../data/balagha/hqsa')
BOOK = 'hqsa'
AR = str.maketrans('0123456789', '٠١٢٣٤٥٦٧٨٩')
SUR = json.load(open(os.path.join(HERE, '../../../../packages/mushaf/data/surahs.json'), encoding='utf-8'))
NAME = {x['n']: x['name'] for x in SUR}

def P(t): return re.sub('[\u064b-\u065f\u0670\u0640]', '', t or '').translate(str.maketrans('أإآٱ', 'اااا'))
def clean(t): return re.sub(r'\s+', ' ', re.sub(r'\[\[\d+\]\]', '', t)).strip()
def text(it): return clean(' '.join(it.get('p', [])))

def kind_of(h):
    h = P(h)
    if 'فضائل' in h: return None
    if 'مناسب' in h and 'قبل' in h: return 'munasabat'
    if 'اسم' in h or 'اسماء' in h: return 'asma'
    if 'المكي' in h or 'المدني' in h or 'ترتيب' in h or 'عد' in h.split(): return 'makan'
    return 'maqasid'

def whose(s, sec):
    """سورة التعريف: السورة المذكورة أولًا في فقرة «اسم السورة»، وإلا موضعه."""
    items = [it for it in sec['items'] if 'اسم' in P(it.get('h'))] or sec['items']
    txt = P(' '.join((it.get('sum') or '') + ' ' + ' '.join(it['p']) for it in items))
    pos = {}
    for t in (s, s + 1):
        if t > 114: continue
        n = re.sub('^ال', '', P(NAME[t]))
        m = re.search(r'(?<![\u0621-\u064a])(ال)?' + re.escape(n) + r'(?![\u0621-\u064a])', txt)
        if m: pos[t] = m.start()
    return min(pos, key=pos.get) if pos else None

# ---------- ملفات العلوم ----------
files = {}
def load(sci, s):
    p = os.path.join(C, sci, f'{s:03d}.json')
    if p not in files:
        if os.path.exists(p):
            raw = open(p, encoding='utf-8').read()
            files[p] = [json.loads(raw), raw.endswith('\n'), raw.startswith('[\n{')]
        else:
            files[p] = [None, True, False]
    return p

def entries(p):
    d = files[p][0]
    return d if isinstance(d, list) else [d] if d else []

def strip_old(p):
    for e in entries(p):
        if e.get('evidence'): e['evidence'] = [v for v in e['evidence'] if v.get('book') != BOOK]

def find(sci, s, eid):
    p = load(sci, s)
    for e in entries(p):
        if e['id'] == eid: return e
    return None

def ensure(sci, s, eid, make):
    e = find(sci, s, eid)
    if e: return e
    p = files[load(sci, s)]
    e = make()
    if p[0] is None: p[0] = e
    elif isinstance(p[0], list): p[0].append(e)
    else: p[0] = [p[0], e]
    return e

def ev(e, t, note=None):
    v = {'book': BOOK, 'text': t, 'verified': False}
    if note: v['note'] = note
    e.setdefault('evidence', []).append(v)

stats = {}
def count(k): stats[k] = stats.get(k, 0) + 1

def surah_entry(sci, s):
    if sci == 'munasabat':
        if s == 1: return None
        for q in sorted(os.listdir(os.path.join(C, 'entries'))):  # مداخل مراجَعة قديمة (entries/) أولى
            pq = os.path.join(C, 'entries', q)
            if pq not in files:
                raw = open(pq, encoding='utf-8').read(); files[pq] = [json.loads(raw), raw.endswith('\n'), False]; strip_old(pq)
            for e in entries(pq):
                if e['id'] == f'mun-{s-1}-{s}': return e
        return ensure('munasabat', s, f'mun-{s-1}-{s}', lambda: {
            'id': f'mun-{s-1}-{s}', 'kind': 'munasaba', 'scope': 'surah_surah', 'title': f'{NAME[s-1]} و{NAME[s]}',
            'status': 'draft', 'anchors': [{'s': s - 1, 'role': 'from'}, {'s': s, 'role': 'to'}], 'evidence': []})
    pre = {'asma': 'asma', 'makan': 'makan', 'maqasid': 'maqsad'}[sci]
    return find(sci, s, f'{pre}-{s}')

# امسح نقول الكتاب السابقة من كل الملفات المعنية
for s in range(1, 115):
    for sci in ('asma', 'makan', 'maqasid', 'munasabat', 'tanasub'):
        strip_old(load(sci, s))

done_intro = set()
for s in range(1, 115):
    d = json.load(open(os.path.join(SRC, f'{s}.json'), encoding='utf-8'))
    for gi, g in enumerate(d['groups']):
        for sec in g['sections']:
            if sec['k'] == 'tarif':
                t = whose(s, sec) or (s + 1 if gi == len(d['groups']) - 1 and gi > 0 else s)
                if t in done_intro: continue  # مكرر في الموقع
                done_intro.add(t)
                for it in sec['items']:
                    body = text(it)
                    if not body: continue
                    h = clean(it.get('h') or '')
                    sci = kind_of(h) if h else 'maqasid'
                    if not sci: count('fadail_skipped'); continue
                    e = surah_entry(sci, t)
                    if not e: count('no_entry'); continue
                    note = '«' + h + '»' + (': ' + clean(it['sum']) if it.get('sum') else '') if h else (clean(it['sum']) if it.get('sum') else None)
                    ev(e, body, note); count(sci)
            elif sec['k'] == 'munasaba':
                for it in sec['items']:
                    body = text(it)
                    if not body: continue
                    note = clean(it['sum']) if it.get('sum') else None
                    if g['from'] == 1:
                        e = surah_entry('munasabat', s)
                        if e: ev(e, body, note); count('munasabat_first_group')
                        continue
                    a = g['from']
                    e = ensure('tanasub', s, f'tan-{s}-{a}', lambda: {
                        'id': f'tan-{s}-{a}', 'kind': 'munasaba', 'scope': 'ayah', 'status': 'draft',
                        'title': f'مناسبة الآية {str(a).translate(AR)} لما قبلها' if g['to'] == a else
                                 f'مناسبة الآيات {str(a).translate(AR)}–{str(g["to"]).translate(AR)} لما قبلها',
                        'anchors': [{'s': s, 'a': a, 'role': 'main'}] + ([{'s': s, 'a': a, 'to': g['to'], 'role': 'main'}][:0]),
                        'evidence': []})
                    ev(e, body, note); count('tanasub')

def khizana(s, path):
    paras, page, sci, note = [], None, None, None
    for ln in open(path, encoding='utf-8').read().split('\n'):
        ln = ln.strip()
        if not ln: continue
        if ln.startswith('@page '): page = ln[6:].strip(); continue
        if ln.startswith('@to '): sci = ln[4:].strip(); continue
        if ln.startswith('> '): note = ln[2:].strip(); continue
        if ln.startswith('+ ') and paras:
            q = paras[-1]; q['t'] += ' ' + ln[2:].strip()
            if page != q['p'][-1]: q['p'].append(page)
            continue
        paras.append({'t': ln, 'p': [page], 'sci': sci, 'note': note}); note = None
    for q in paras:
        e = surah_entry(q['sci'], s)
        if not e: count('no_entry'); continue
        a, b = q['p'][0], q['p'][-1]
        loc = a if a == b else a + '–' + b.split('/')[-1].replace('ص', '')
        ev(e, clean(q['t']), q['note'])
        e['evidence'][-1]['loc'] = loc
        count(q['sci'] + '_khizana')

KZ = os.path.join(HERE, 'khizana')
for f in sorted(os.listdir(KZ)) if os.path.isdir(KZ) else []:
    s = int(f[:3])
    if s in done_intro: continue
    done_intro.add(s)
    khizana(s, os.path.join(KZ, f))

def key(e):
    a = e['anchors'][0]
    return (a.get('a') or 0)
for p, (d, nl, compact) in files.items():
    if d is None: continue
    if isinstance(d, list) and p.split(os.sep)[-2] == 'tanasub': d.sort(key=key)
    if compact or p.split(os.sep)[-2] == 'tanasub':
        out = '[\n' + ',\n'.join(json.dumps(e, ensure_ascii=False) for e in (d if isinstance(d, list) else [d])) + '\n]\n'
    else:
        out = json.dumps(d, ensure_ascii=False, indent=1) + ('\n' if nl else '')
    old = open(p, encoding='utf-8').read() if os.path.exists(p) else None
    if out != old:
        os.makedirs(os.path.dirname(p), exist_ok=True)
        open(p, 'w', encoding='utf-8').write(out)
print(stats, 'surahs with intro', len(done_intro), 'missing', [s for s in range(1, 115) if s not in done_intro])
