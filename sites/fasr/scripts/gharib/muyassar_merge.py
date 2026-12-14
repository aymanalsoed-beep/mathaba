"""يُلحق نقول «الميسر في غريب القرآن الكريم» (مجمع الملك فهد) بمداخل الغريب.

المصدر: muyassar.tsv (سورة|آية|لفظ|معنى)، تفريغ صاحب الموقع للكتاب المطبوع، بلا أرقام صفحات.
يُلحق النقل بالمدخل الذي يشمل الكلمة؛ وإن لم يكن للكلمة مدخل أُنشئ مدخل آلي درجته ٠
(الكتاب معاصر، core: false، فلا يُحسب في الدرجة). لا يغيّر ترقيم الكلمات ولا نقول الكتب الأخرى.
التشغيل: python3 muyassar_merge.py  (من هذا المجلد)
"""
import json, glob, os, re
from common import W, norm
from align import align2
from build import content

HERE = os.path.dirname(os.path.abspath(__file__))
G = os.path.join(HERE, '../../content/gharib/')
BOOK = 'majma_muyassar_gharib'

def wk(i): return tuple(map(int, i.split(':')))
def nk(t): return re.sub(r'[^ء-ي]', '', norm(t))

recs = []
for ln in open(os.path.join(HERE, 'muyassar.tsv'), encoding='utf-8'):
    s, a, lem, gl = ln.rstrip('\n').split('|', 3)
    recs.append(dict(s=int(s), a=int(a), lemma=lem, text=gl))

files = {f: json.load(open(f, encoding='utf-8')) for f in sorted(glob.glob(G + '*.json'))}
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

def nq(r, e, ids):
    d = {'book': BOOK, 'text': r['text'], 'voice': 'own', 'verified': False}
    if nk(r['lemma']) != nk(e['lafz']): d['note'] = 'تفسيرٌ لقوله: «' + ' '.join(W[x]['t'] for x in ids) + '».'
    return d

att = new = fail = skip = 0; newe = {}; failed = []
for r in recs:
    ids, _ = align2(r['s'], r['a'], r['lemma'])
    if not ids: fail += 1; failed.append(r); continue
    c = [i for i in ids if content(i)] or ids
    hit = []
    for w in c:
        for e in idx.get(w, []):
            if e not in hit: hit.append(e)
    if hit:
        for e in hit[:2]:
            if any(n.get('book') == BOOK for n in e['nuqul']): skip += 1; continue
            e['nuqul'].append(nq(r, e, ids)); att += 1
        continue
    s, a2, lo = wk(c[0]); kw = [x for x in c if wk(x)[:2] == (s, a2)]
    hi = wk(kw[-1])[2]
    locs = [f"{s}:{a2}:{k}" for k in range(lo, hi + 1)] if hi - lo <= 4 else kw
    eid = f"{s}-{a2}-{lo}"
    if eid in newe: skip += 1; continue
    e = {'id': eid, 'lafz': ' '.join(W[x]['t'] for x in locs), 'root': W[kw[0]].get('root'), 'locations': locs,
         'degree': 0, 'status': 'draft', 'auto': True, 'nuqul': []}
    e['nuqul'].append(nq(r, e, ids))
    if e['root'] and e['root'] in byroot: e['ishtiqaq'] = byroot[e['root']]
    newe[eid] = e
    for w in locs: idx.setdefault(w, []).append(e)
    new += 1
print('attached', att, 'skipped', skip, 'new', new, 'fail', fail)
with open(os.path.join(HERE, 'muyassar_unmatched.tsv'), 'w', encoding='utf-8') as f:
    for r in failed: f.write(f"{r['s']}|{r['a']}|{r['lemma']}|{r['text']}\n")
for e in newe.values(): files[surah_file(int(e['id'].split('-')[0]))].append(e)
for f, L in files.items():
    L.sort(key=lambda e: wk(e['locations'][0].replace('…', '0')) if e.get('locations') else (0, 0, 0))
    open(f, 'w', encoding='utf-8').write(json.dumps(L, ensure_ascii=False, indent=1) + '\n')
