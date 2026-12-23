"""فحص data/athar/*.json (أثر القراءتين): المفاتيح في words.tsv، والأقواس متوازنة، وكل آية بين ﴿﴾ بلفظها في المصحف.
ما بين القوسين مما ليس في رواية حفص (كلفظ قراءة أخرى) يُذكر تنبيهًا لا خطأً. التشغيل: python3 -I scripts/check_athar.py"""
import json, os, re, sys

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..')
words = [l.rstrip('\n').split('\t') for l in open(os.path.join(ROOT, '..', '..', 'data', 'core', 'words.tsv'), encoding='utf-8')][1:]
KEYS = {w[0] for w in words}
bare = lambda t: re.sub('[ۖ-ۜ۞۩]', '', t)
TEXT = ' ' + ' '.join(bare(w[3]) for w in words) + ' '

errors = warnings = n = 0
for f in sorted(os.listdir(os.path.join(ROOT, 'data', 'athar'))):
    d = json.load(open(os.path.join(ROOT, 'data', 'athar', f), encoding='utf-8'))
    for it in d['items']:
        n += 1
        at = f"{f} {it['keys'][0]}"
        for k in it['keys']:
            if k not in KEYS: errors += 1; print('مفتاح غير موجود', at, k)
        if not it['p'] or not it['topic']: errors += 1; print('ناقص', at)
        for p in it['p']:
            if p.count('﴿') != p.count('﴾') or '⟪' in p or re.search('[ﭐ-\ufbff\ue000-\uf8ff]', p): errors += 1; print('نص فاسد', at)
            for q in re.findall('﴿([^﴾]*)﴾', p):
                q = ' '.join(bare(q).replace('۝', ' ').split())
                if f' {q} ' not in TEXT: warnings += 1; print('ليس بلفظ حفص', at, q)
print(f'{n} موضعًا، أخطاء {errors}، تنبيهات {warnings}')
sys.exit(errors > 0)
