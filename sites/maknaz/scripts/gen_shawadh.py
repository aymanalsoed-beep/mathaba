#!/usr/bin/env python3
"""compact TSV -> data/shawadh JSON.  usage: shadh.py <in.tsv> <surah> <title> <out.json>
line: ref<TAB>class(s|m)<TAB>text<TAB>desc<TAB>who<TAB>page<TAB>quote[<TAB>extra json]
ref: a:word[#n] or a:N (word number) or a:word..a:word ; word matched on normalized Hafs text (substring); #n = nth match in ayah
who: names separated by '، ' ; 'x<y' via ; trailing '*' khulf ; empty -> anon must be in extra"""
import sys, json, re, pathlib
W = pathlib.Path(__file__).resolve().parents[3] / 'data' / 'core' / 'words.tsv'
def norm(s):
    s = re.sub('[\u0610-\u061A\u064B-\u065F\u0670\u06D6-\u06ED\u08D3-\u08FF\u0640]', '', s)
    s = s.replace('ٱ','ا').replace('أ','ا').replace('إ','ا').replace('آ','ا').replace('ى','ي').replace('ة','ه').replace('ؤ','').replace('ئ','').replace('ء','')
    return s.replace('ا','')  # ignore alifs (rasm differences)
inp, surah, title, out = sys.argv[1], int(sys.argv[2]), sys.argv[3], sys.argv[4]
words = {}
for l in W.read_text(encoding='utf-8').splitlines()[1:]:
    k, _, _, t = l.split('\t')
    s, a, w = map(int, k.split(':'))
    if s == surah: words.setdefault(a, []).append((k, norm(t)))
def one(r):
    a, w = r.split(':', 1); n = 1
    if w.isdigit(): return f'{surah}:{a}:{w}'
    if '#' in w: w, n = w.split('#'); n = int(n)
    hits = [k for k, t in words[int(a)] if norm(w) in t]
    if len(hits) < n: raise SystemExit(f'no match {r}')
    if len(hits) > 1 and '#' not in r and not any(t == norm(w) for k, t in words[int(a)] if k == hits[0]):
        exact = [k for k, t in words[int(a)] if t == norm(w)]
        if len(exact) == 1: return exact[0]
        if len(hits) > 1: raise SystemExit(f'ambiguous {r}: {hits}')
    return hits[n - 1]
def keys(ref):
    # «a..b» a span (first and last word); «x+y» separate places of one reading
    return [one(x) for part in ref.split('+') for x in part.split('..')]
def who(s):
    r = []
    for x in [y.strip() for y in s.split('،') if y.strip()]:
        d = {}
        if x.endswith('*'): d['khulf'] = True; x = x[:-1]
        if '<' in x: x, v = x.split('<', 1); d['via'] = v.strip()
        r.append({'p': x.strip(), **{k: d[k] for k in ('via', 'khulf') if k in d}})
    return r
items = []
for ln, l in enumerate(pathlib.Path(inp).read_text(encoding='utf-8').splitlines(), 1):
    if not l.strip() or l.startswith('#'): continue
    f = l.split('\t')
    if len(f) < 7: raise SystemExit(f'line {ln}: fields {len(f)}')
    it = {'keys': keys(f[0]), 'class': {'s': 'shadh', 'm': 'muwafiq'}[f[1]], 'text': f[2], 'desc': f[3], 'who': who(f[4])}
    ex = json.loads(f[7]) if len(f) > 7 and f[7].strip() else {}
    for k in ('ten', 'shadh_who'):
        if isinstance(ex.get(k), str): ex[k] = who(ex[k]) if k == 'shadh_who' else [x.strip() for x in ex[k].split('،')]
    it.update({k: v for k, v in ex.items() if k not in ('tawjih', 'note', 'anon')})
    for k in ('anon', 'tawjih', 'note'):
        if k in ex: it[k] = ex[k]
    v, pg = f[5].split(':') if ':' in f[5] else ('1', f[5])
    it['vol'] = v; it['page'] = pg; it['quote'] = f[6]
    items.append(it)
d = {'surah': surah, 'title': title, 'source': {'title': 'معجم القراءات', 'author': 'عبد اللطيف الخطيب', 'khizana_book_id': 1300153},
     'status': 'draft', 'items': items}
pathlib.Path(out).write_text(json.dumps(d, ensure_ascii=False, indent=1) + '\n', encoding='utf-8')
print(len(items), sum(i['class'] == 'shadh' for i in items))
