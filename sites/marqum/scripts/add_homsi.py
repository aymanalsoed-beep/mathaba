"""يضيف العدّ الحمصي إلى بيانات الموقع المبنية (web/data) دون إعادة بناء قاعدة البيانات.

الطريقة: رؤوس الآي في الدمشقي (رمزه 4) كما في صفحات المصحف، ثم يُطبَّق عليها data/count/homsi_overrides.tsv
(وفيه كل موضع يخالف فيه الحمصيُّ الدمشقيَّ، وفيه أيضًا موضعا مصحف هشام فيرجع الحمصي فيهما إلى ما عند الداني).
ثم تُرقَّم آيات كل سورة في الحمصي، وتُعاد مواضع الخلاف (d) لكل كلمة على الأعداد السبعة.

يكتب: web/data/v1/*.json وweb/data/v2/*.json (الحقل a يزيد عنصرًا، وe وd يزيدان المفتاح 7)،
وweb/data/meta.json (العدّ في count_systems ومجموع كل سورة في surahs[].ayat).
ويتحقق من أن المجموع 6232 (الفرائد الحسان للقاضي ص26)، ومن مجاميع السور المنصوص عليها في «القول الوجيز».
يمكن تشغيله أكثر من مرة: يحذف الحمصي القديم أولًا.

الاستعمال: python3 -I scripts/add_homsi.py [--check]
"""
import glob, json, os, sys
from collections import defaultdict
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from count_from_dani import skel, rows

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..')
WEB = os.path.join(ROOT, 'web', 'data')
SH, HM = 4, 7
TOTAL = 6232
# مجاميع نص عليها المحقق في «القول الوجيز»: السورة ← (المجموع، الصفحة)
STATED = {2: (285, 164), 9: (130, 201), 35: (44, 268), 40: (84, 282), 42: (53, 285)}


def load_pages(lay):
    return {p: json.load(open(p, encoding='utf8')) for p in glob.glob(os.path.join(WEB, lay, '*.json'))}


def tokens(page):
    for L in page['l']:
        if L.get('t') == 'a':
            for w in L['k']:
                if 'i' in w:
                    yield w


def main(check_only=False):
    meta_p = os.path.join(WEB, 'meta.json')
    meta = json.load(open(meta_p, encoding='utf8'))
    cs = [c for c in meta['count_systems'] if c['id'] != HM]
    n_old = len(cs)
    pages = {lay: load_pages(lay) for lay in ('v1', 'v2')}

    # الكلمات من v1 (فيها كل الكلمات)
    words = {}
    for page in pages['v1'].values():
        for w in tokens(page):
            words[w['i']] = w
    order = sorted(words)
    by_surah = defaultdict(list)
    for i in order:
        by_surah[words[i]['s']].append(i)

    def ends_of(w, c):
        return bool(w.get('e') and str(c) in w['e'])

    hm = {i for i in order if ends_of(words[i], SH)}

    problems = []

    def find(surah, phrase, occ):
        target = ''.join(skel(x) for x in phrase.split())
        ws = by_surah[surah]; sk = [skel(words[i]['h'] or '') for i in ws]  # كلمة ليست في حفص: نصها فارغ
        hits = []
        for a in range(len(ws)):
            acc, j = '', a
            while j < len(ws) and len(acc) < len(target):
                acc += sk[j]; j += 1
            if acc == target:
                hits.append(j - 1)
        if len(hits) < occ:
            problems.append(f'لم أجد «{phrase}» (الورود {occ}) في السورة {surah}، وُجد {len(hits)}')
            return None
        return ws[hits[occ - 1]]

    changed = 0
    for surah, phrase, occ, counted, source in rows(os.path.join(ROOT, 'data/count/homsi_overrides.tsv')):
        i = find(int(surah), phrase, int(occ))
        if i is None:
            continue
        before = i in hm
        (hm.add if counted == '1' else hm.discard)(i)
        changed += before != (i in hm)

    # الترقيم
    sh_i = [c['id'] for c in cs].index(SH)
    num, ends = {}, {}
    totals = {}
    for s, ws in by_surah.items():
        n = 1
        for i in ws:
            w = words[i]
            if w.get('bas') and w['a'][sh_i] is None:  # البسملة حيث لا يعدّها الدمشقي
                num[i] = None
                continue
            num[i] = n
            if i in hm:
                ends[i] = n; n += 1
        totals[s] = n - 1
        if ws[-1] not in hm:
            problems.append(f'السورة {s}: آخر كلمة ليست رأس آية في الحمصي')

    total = sum(totals.values())
    print(f'المواضع المطبَّقة: غيّرت {changed} موضعًا عن الدمشقي. مجموع الحمصي {total}')
    if total != TOTAL:
        problems.append(f'المجموع {total} والمنصوص {TOTAL}')
    for s, (t, p) in STATED.items():
        if totals[s] != t:
            problems.append(f'السورة {s}: الحمصي عندنا {totals[s]} و«القول الوجيز» ص{p} {t}')
    diff = {s: (totals[s], meta['surahs'][s - 1]['ayat'][str(SH)]) for s in totals if totals[s] != meta['surahs'][s - 1]['ayat'][str(SH)]}
    print('السور التي يخالف مجموعُها الدمشقيَّ:', '، '.join(f'{s}: {a} (دم {b})' for s, (a, b) in sorted(diff.items())))
    if problems:
        print('مشكلات:'); [print(' -', p) for p in problems]
        return 1
    if check_only:
        return 0

    ids = [c['id'] for c in cs] + [HM]

    def patch(w):
        i = w['i']
        w['a'] = w['a'][:n_old] + [num[i]]
        e = {k: v for k, v in (w.get('e') or {}).items() if k != str(HM)}
        if i in ends:
            e[str(HM)] = ends[i]
        if e: w['e'] = e
        else: w.pop('e', None)
        on = {c for c in ids if str(c) in e}
        if 0 < len(on) < len(ids):
            w['d'] = {str(c): c in on for c in ids}
        else:
            w.pop('d', None)

    for lay, ps in pages.items():
        for p, page in ps.items():
            for w in tokens(page):
                patch(w)
            json.dump(page, open(p, 'w', encoding='utf8'), ensure_ascii=False, separators=(',', ':'))
    meta['count_systems'] = cs + [{'id': HM, 'name': 'الحمصي', 'provisional': False}]
    for s in meta['surahs']:
        s['ayat'][str(HM)] = totals[s['n']]
    json.dump(meta, open(meta_p, 'w', encoding='utf8'), ensure_ascii=False, separators=(',', ':'))
    print('كُتبت البيانات.')
    return 0


if __name__ == '__main__':
    sys.exit(main('--check' in sys.argv))
