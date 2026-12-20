"""يُلحق «شرح المفردات» من «موسوعة التفسير البلاغي» (مجمع القرآن الكريم بالشارقة) بمداخل الغريب.

المصدر: data/balagha/hqsa/<سورة>.json في مثابة، باب «شرح المفردات» (k = mufradat) في كل مقطع.
في الباب كلمات مرقّمة «١) ﴿اللفظ﴾: الشرح…»، وقد تمتد الكلمة الواحدة أسطرًا؛ فيُقطع الباب عند كل رقم،
ويُبحث عن اللفظ في آيات المقطع نفسه، ثم يُلحق النقل بمدخل الكلمة، أو يُنشأ لها مدخل آلي درجته ٠
(الكتاب معاصر، core: false، فلا يُحسب في الدرجة). لا يغيّر ترقيم الكلمات ولا نقول الكتب الأخرى.
أرقام الحواشي [[n]] تُحذف من النص. غير المطابق في hqsa_unmatched.tsv.
التشغيل: python3 hqsa_merge.py  (من هذا المجلد؛ يُعاد تشغيله بأمان فيستبدل نقول الكتاب السابقة)
"""
import json, glob, os, re
from common import W
from align import TOK, find, ltoks, align2
from build import content

HERE = os.path.dirname(os.path.abspath(__file__))
G = os.path.join(HERE, '../../content/gharib/')
SRC = os.path.join(HERE, '../../../../data/balagha/hqsa/')
BOOK = 'hqsa_balagha'
HEAD = re.compile(r'^\s*\d+\s*[)\-–]\s*﴿([^﴾]+)﴾\s*[:：]?\s*')

def wk(i): return tuple(map(int, i.split(':')))
def clean(t): return re.sub(r'\s+', ' ', re.sub(r'\[\[\d+\]\]', '', t)).strip()

def blocks(item):
    """كلمات الباب: [(اللفظ، النص)]."""
    out = []
    for ln in item.get('p', []):
        m = HEAD.match(ln)
        if m:
            out.append([m.group(1), [ln[m.end():]]])
        elif out:
            out[-1][1].append(ln)
    return [(q, clean(' '.join(ps))) for q, ps in out if clean(' '.join(ps))]

MARKS = re.compile('[\u0610-\u061a\u064b-\u065f\u0670\u06d6-\u06ed\u0640\u08d3-\u08ff0-9\u0660-\u0669]')
def uskel(t):
    """هيكل الكلمة بالرسم العثماني: بلا حركات ولا ألف ولا واو ولا ياء ولا همزة (الصلوٰة = الصلاة)."""
    t = MARKS.sub('', t)
    t = re.sub('[ٱأإآاويىیءؤئ]', '', t).replace('ة', 'ه')
    return [x for x in re.sub(r'[^\u0621-\u064a ]', ' ', t).split()]

def locate_skel(s, a1, a2, lemma):
    q = uskel(lemma)
    if not q: return None
    for a in range(a1, a2 + 1):
        ws = [(w, uskel(W[w]['t'])) for w, _ in TOK.get(f"{s}:{a}", [])]
        ws = [(w, x[0] if x else '') for w, x in ws]
        for i in range(len(ws) - len(q) + 1):
            if all(ws[i + j][1] == q[j] or (j == 0 and ws[i][1].endswith(q[0]) and len(ws[i][1]) - len(q[0]) <= 2 and len(q[0]) >= 2)
                   for j in range(len(q))):
                return [w for w, _ in ws[i:i + len(q)]]
    return None

def locate(s, a1, a2, lemma):
    return locate_tok(s, a1, a2, lemma) or locate_skel(s, a1, a2, lemma)

def locate_tok(s, a1, a2, lemma):
    lemma = re.sub('[\u08d3-\u08ff\u0660-\u0669\u06d6-\u06ed0-9]', '', lemma).replace('\u0670', 'ا')
    lt = ltoks(lemma)
    if not lt: return None
    for tries in (lt, lt[:3], lt[:2], lt[:1]):
        for a in range(a1, a2 + 1):
            k = f"{s}:{a}"
            if k in TOK:
                r = find(TOK[k], tries)
                if r: return r
        if len(tries) == 1: break
    ids, x = align2(s, a1, lemma)
    return ids if ids and a1 - 1 <= x <= a2 + 1 else None

recs = []
for f in sorted(glob.glob(SRC + '*.json'), key=lambda p: int(os.path.basename(p)[:-5])):
    d = json.load(open(f, encoding='utf-8'))
    s = d['surah']
    for g in d['groups']:
        for sec in g['sections']:
            if sec['k'] != 'mufradat': continue
            for it in sec['items']:
                for q, t in blocks(it):
                    recs.append(dict(s=s, a1=g['from'], a2=g['to'], lemma=q, text=t))

files = {f: json.load(open(f, encoding='utf-8')) for f in sorted(glob.glob(G + '*.json'))}
for L in files.values():  # إعادة التشغيل: احذف نقول الكتاب ومداخله الآلية السابقة
    for e in L: e['nuqul'] = [n for n in e['nuqul'] if n.get('book') != BOOK]
    L[:] = [e for e in L if e['nuqul']]
byname = {os.path.basename(f): f for f in files}
def surah_file(s):
    for name, f in byname.items():
        m = re.fullmatch(r'(?:sample-)?(\d{3})(?:-(\d{3}))?\.json', name)
        if m and int(m.group(1)) <= s <= int(m.group(2) or m.group(1)): return f
    raise KeyError(s)

idx, byroot = {}, {}
for L in files.values():
    for e in L:
        for w in e.get('locations', []): idx.setdefault(w, []).append(e)
        if e.get('ishtiqaq') and e.get('root'): byroot.setdefault(e['root'], e['ishtiqaq'])

def nq(r, ids):
    return {'book': BOOK, 'text': r['text'], 'note': 'تفسيرٌ لقوله: ﴿' + r['lemma'] + '﴾.' if len(ids) > 1 else None,
            'voice': 'own', 'verified': False}

att = new = fail = skip = 0; newe = {}; failed = []
for r in recs:
    ids = locate(r['s'], r['a1'], r['a2'], r['lemma'])
    if not ids: fail += 1; failed.append(r); continue
    c = [i for i in ids if content(i)] or ids
    hit = []
    for w in c:
        for e in idx.get(w, []):
            if e not in hit: hit.append(e)
    n = {k: v for k, v in nq(r, ids).items() if v is not None}
    if hit:
        for e in hit[:2]:
            if any(x.get('book') == BOOK and x['text'] == n['text'] for x in e['nuqul']): skip += 1; continue
            e['nuqul'].append(n); att += 1
        continue
    s, a2, lo = wk(c[0]); kw = [x for x in c if wk(x)[:2] == (s, a2)]
    hi = wk(kw[-1])[2]
    locs = [f"{s}:{a2}:{k}" for k in range(lo, hi + 1)] if hi - lo <= 4 else kw
    eid = f"{s}-{a2}-{lo}"
    if eid in newe:
        newe[eid]['nuqul'].append(n); att += 1; continue
    e = {'id': eid, 'lafz': ' '.join(W[x]['t'] for x in locs), 'root': W[kw[0]].get('root'), 'locations': locs,
         'degree': 0, 'status': 'draft', 'auto': True, 'nuqul': [n]}
    if e['root'] and e['root'] in byroot: e['ishtiqaq'] = byroot[e['root']]
    newe[eid] = e
    for w in locs: idx.setdefault(w, []).append(e)
    new += 1
print('words', len(recs), 'attached', att, 'skipped', skip, 'new', new, 'fail', fail)
with open(os.path.join(HERE, 'hqsa_unmatched.tsv'), 'w', encoding='utf-8') as f:
    for r in failed: f.write(f"{r['s']}|{r['a1']}-{r['a2']}|{r['lemma']}|{r['text'][:200]}\n")
for e in newe.values(): files[surah_file(int(e['id'].split('-')[0]))].append(e)
for f, L in files.items():
    L.sort(key=lambda e: wk(e['locations'][0].replace('…', '0')) if e.get('locations') else (0, 0, 0))
    open(f, 'w', encoding='utf-8').write(json.dumps(L, ensure_ascii=False, indent=1) + '\n')
