#!/usr/bin/env python3
"""يولّد «لمحات» الآيات: ملف صغير لكل سورة (dist/data/lamahat/{s}.json) تقرؤه لوحة الآية في مثابة،
فتعرض فوق تبويبات الأقسام سطرًا من كل قسم يشوّق القارئ إلى المزيد.

لا يؤلّف شيئًا: كل لمحة مقتطعة من بيانات الأقسام المنشورة في المستودع نفسه، وتُنسب إلى مصدرها:
  - الوقف (مرقوم): علامات الوقف في نص مصحف المدينة (data/core/words.tsv)، واختلاف مصاحف الروايات فيها،
    ونقول كتب الوقف والابتداء الموثّقة (sites/marqum/web/data/waqf.json).
  - الإعراب (فسر): أول ما في إعراب الآية من «التفصيل في إعراب آيات التنزيل» (sites/fasr/content/irab)،
    مقتطف قصير لأن حقوق الكتاب محفوظة.
  - الآثار (فسر): أثر واحد وعدد الآثار (sites/fasr/public/data/athar)، وعدد روايات الدر المنثور (durr).
أما أفنان والقراءات (مكنز) فتقرؤهما اللوحة من ملفاتهما مباشرة.
الاستعمال: python3 scripts/lamahat/build.py [مجلد الإخراج، الافتراضي dist/data/lamahat]
"""
import csv, json, re, sys
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
OUT = Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / 'dist' / 'data' / 'lamahat'
FASR = ROOT / 'sites' / 'fasr'
MARQUM = ROOT / 'sites' / 'marqum' / 'web' / 'data'
CUT = 150

def cut(t, n=CUT):
    t = re.sub(r'\s+', ' ', t).strip()
    return t if len(t) <= n else t[:n].rsplit(' ', 1)[0] + '…'

lam = defaultdict(lambda: defaultdict(dict))  # lam[s][a][نوع]

# ——— الوقف (مرقوم) ———
# علامات الوقف في نص المجمع لحفص، مرتبة من الأقوى إلى الأضعف
SIGNS = {'ۘ': 'م', 'ۛ': '∴', 'ۗ': 'قلى', 'ۚ': 'ج', 'ۖ': 'صلى'}
RANK = list(SIGNS.values())
MARKS = re.compile('[ۖ-ۭ]')
by_mid = {}
with open(ROOT / 'data/core/words.tsv', encoding='utf-8') as f:
    for r in csv.DictReader(f, delimiter='\t'):
        s, a, w = map(int, r['key'].split(':'))
        word = MARKS.sub('', r['text'])
        by_mid[r['marqum_id']] = (s, a, word)
        for ch, name in SIGNS.items():
            if ch in r['text']:
                lam[s][a].setdefault('waqf', {}).setdefault('signs', []).append([name, word])

wq = json.loads((MARQUM / 'waqf.json').read_text('utf-8'))
meta = json.loads((MARQUM / 'meta.json').read_text('utf-8'))
riw = {str(r['id']): r['name'] for r in meta['riwayat']}
for mid, s, a, w, text, marks in wq['mdiff']:
    lam[s][a].setdefault('waqf', {}).setdefault('diff', []).append(
        [MARKS.sub('', text), {riw.get(k, k): v for k, v in marks.items()}])
books = {b['key']: b for b in wq['books']}
for mid, quotes in wq['w'].items():
    s, a, w, text = wq['ctx'][mid]
    W = lam[s][a].setdefault('waqf', {})
    W['nq'] = W.get('nq', 0) + len(quotes)
    if 'q' not in W:
        q = quotes[0]; b = books.get(q['b'], {})
        W['q'] = {'w': MARKS.sub('', text), 'b': b.get('short', q['b']), 'd': b.get('death'), 'g': q['g'], 'q': cut(q['q']), 'l': q['l']}
for s in lam:
    for a, d in lam[s].items():
        W = d.get('waqf')
        if W and 'signs' in W:
            W['signs'].sort(key=lambda x: RANK.index(x[0]))

# ——— الإعراب (فسر) ———
SEG = re.compile(r'\*\*(.+?)\*\*\s*:?')
FOOT = re.compile(r'\[[٠-٩0-9]+\]')
for f in sorted((FASR / 'content' / 'irab').glob('*.json')):
    d = json.loads(f.read_text('utf-8'))
    title = d['works'].get('tafseel', {}).get('title', '')
    if not d['works'].get('tafseel', {}).get('visible', True):
        continue
    for ay in d['ayat']:
        text = (ay.get('tafseel') or {}).get('text') or ''
        if not text:
            continue
        s, a = map(int, ay['id'].split(':'))
        parts = SEG.split(FOOT.sub('', text))[1:]   # [كلمة، شرحها، كلمة، شرحها…]
        segs = [(parts[i].strip(), parts[i + 1].strip()) for i in range(0, len(parts) - 1, 2)]
        if not segs:
            continue
        multi = [(w, t) for w, t in segs if re.search(r'(^|\n)\s*٢\s*-', t)]
        I = {'n': len(segs), 'multi': len(multi), 'b': title}
        if multi:
            # أول موضع فيه أكثر من وجه: الكلمة المختلف فيها هي ما قبل «١ -» مباشرة، والأوجه سطور مرقّمة
            w, t = multi[0]
            lines = t.split('\n')
            i = next((k for k, L in enumerate(lines) if re.match(r'\s*١\s*-', L)), None)
            if i is None:  # الوجه الأول في سطر الكلمة نفسه
                i = next(k for k, L in enumerate(lines) if re.match(r'\s*٢\s*-', L))
                lines[i - 1] = re.sub(r'^.*?١\s*-', '١ -', lines[i - 1]) if '١' in lines[i - 1] else '١ - ' + lines[i - 1]
                i -= 1
            lead = lines[i - 1].strip() if i else ''
            m = re.search(r'(?:^|[:،]\s*)([^:،]{1,30}?)\s*:\s*$', lead)
            subj = m.group(1).strip() if m and len(m.group(1).split()) <= 3 and not re.search(r'وجه|أعاريب|إعراب|أقوال', m.group(1)) else w
            opts = []
            for L in lines[i:]:
                mm = re.match(r'\s*[١-٩]\s*-\s*(.*)', L)
                if not mm:
                    break
                opts.append(re.sub(r'^(الأول|الثاني|الثالث|الرابع|والثاني|ويجوز أن يكون)\s*:?\s*', '', mm.group(1)))
            I.update({'w': subj, 'k': len(opts), 'o': [cut(o, 90) for o in opts[:2]]})
        else:
            w, t = segs[0]
            I.update({'w': w, 't': cut(t)})
        lam[s][a]['irab'] = I

# ——— الآثار (فسر) ———
PREF = ['nuzul', 'tafsir', 'ahkam', 'naskh', 'qiraat']
for f in sorted((FASR / 'public' / 'data' / 'athar').glob('*/*.json')):
    s, a = int(f.parent.name), int(f.stem)
    d = json.loads(f.read_text('utf-8'))
    items = [(sec['k'], it) for sec in d['sections'] for it in sec['items']]
    if not items:
        continue
    pick = None
    for k in PREF:
        pick = next((it for kk, it in items if kk == k and it.get('s') and it.get('x')), None)
        if pick:
            break
    A = {'n': len(items), 'span': d.get('span')}
    if pick:
        x = pick['x']
        A.update({'s': pick['s'], 'd': pick.get('d'), 'x': cut(re.sub(r'^قال:\s*', '', x)), 'qal': x.startswith('قال'),
                  'src': pick.get('src', [])[:3], 'k': next(kk for kk, it in items if it is pick)})
    lam[s][a]['athar'] = A

for f in (FASR / 'public' / 'data' / 'durr').glob('*/*.json'):
    d = json.loads(f.read_text('utf-8'))
    n = sum(1 for it in d.get('items', []) if it.get('t') != 'h')
    if n:
        for a in range(d['from'], d['to'] + 1):
            lam[d['s']][a]['durr'] = lam[d['s']][a].get('durr', 0) + n

OUT.mkdir(parents=True, exist_ok=True)
total = 0
for s in sorted(lam):
    body = {'s': s, 'ayat': {str(a): lam[s][a] for a in sorted(lam[s])}}
    (OUT / f'{s}.json').write_text(json.dumps(body, ensure_ascii=False, separators=(',', ':')), 'utf-8')
    total += (OUT / f'{s}.json').stat().st_size
print(f'لمحات: {len(lam)} سورة، {sum(len(v) for v in lam.values())} آية، {total // 1024} ك.ب في {OUT}')
