"""يكمل نص «التفصيل» للآيات التي خلت منه في content/irab/<س>.json.

مصدران:
١) آيات دخل إعرابها في أول نص الآية التالية (أخطأ التقسيم الأول موضعها): يُفصل أول النص إليها.
٢) آيات نُسخ إعرابها من نسخة الكتاب في خزانة المعارف (كتاب 1300243) إلى scripts/irab/khizana/<س>-<آ>.txt
   بصيغة: سطر «@pages من إلى»، ثم النص كما في المطبوع، ثم حواشي المحقق «@fn رقم نص».
يحوَّل النص إلى صيغة الموقع: **لفظ القرآن**: …، و※ لتنبيه الجمل، و[١] للإحالة، والأرقام عربية.
لا يمس معرّفات الكلمات ولا غير حقل tafseel. التشغيل: python3 scripts/irab/fill_tafseel.py (من مجلد فسر)
"""
import glob, json, os, re

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.join(HERE, '../..')
AR = '٠١٢٣٤٥٦٧٨٩'
ard = lambda s: re.sub(r'\d', lambda m: AR[int(m.group())], s)
HARAKA = re.compile(r'[\u064B-\u0652]')

# ١) فصلٌ من أول نص الآية التالية: الآية الناقصة ← (الآية التالية، عبارة يبدأ بها نص الناقصة أو None، عبارة يبدأ بها نص التالية، عبارة ينتهي قبلها نص الناقصة أو None)
SPLITS = {
    '4:131': ('4:132', '**وَلِلَّهِ مَا فِي السَّمَاوَاتِ وَمَا فِي الْأَرْضِ**: الواو', '**وَلِلَّهِ مَا فِي السَّمَاوَاتِ وَمَا فِي الْأَرْضِ وَكَفَىٰ', None),
    '5:1': ('5:2', None, '**يَا أَيُّهَا الَّذِينَ آمَنُوا لَا تُحِلُّوا', None),
    '55:13': ('55:16', None, '**فَبِأَيِّ آلَاءِ رَبِّكُمَا تُكَذِّبَانِ**: تقدم إعراب مثلها', 'خَلَقَ الْإِنسَنَ'),
    '55:50': ('55:51', 'فِيهِمَا', '**فَبِأَيِّ آلَاءِ رَبِّكُمَا تُكَذِّبَانِ**: تقدم إعراب مثل هذه', None),
    '55:64': ('55:65', 'مدهامتان', '**فَبِأَيِّ آلَاءِ رَبِّكُمَا تُكَذِّبَانِ**: تقدم إعراب مثلها', None),
}

# الصفحات الصحيحة بعد الفصل (من المطبوع في خزانة المعارف)
PAGES = {'4:131': [264, 267], '4:132': [267, 267], '55:13': [193, 194]}

# آيات نُسخ إعرابها من الخزانة، ونص الآية التالية يبدأ بنسخة مشوهة منه: يُحذف من أول التالية ما قبل هذه العبارة
TRIM = {'17:33': '**وَلَا تَقْتُلُوا النَّفْسَ الَّتِي حَرَّمَ'}

def refs(text): return {int(''.join(str(AR.index(c)) if c in AR else c for c in m)) for m in re.findall(r'\[([0-9٠-٩]+)\]', text)}

def convert(raw):
    lines = raw.strip().split('\n')
    pages = list(map(int, lines[0].split()[1:3]))
    body = [l for l in lines[1:] if not l.startswith('@fn ')]
    fns = [l[4:].split(' ', 1) for l in lines[1:] if l.startswith('@fn ')]
    out = []
    for ln in body:
        ln = ln.strip()
        if not ln: continue
        if ln.startswith('{') and ln.endswith('}'):
            ln = '**' + re.sub(r'\s*\(\d+\)\s*', ' ', ln[1:-1]).strip() + '**'
        elif ln.startswith('* '):
            ln = '※ ' + ln[2:]
        elif ln.startswith('{') and '}:' in ln:
            ln = re.sub(r'\{([^}]*)\}:', r'**\1**:', ln)
        else:
            # لفظ القرآن قبل النقطتين في أول السطر أو بعد نقطة
            def bold(m):
                lab = m.group(2)
                return m.group(1) + (f'**{lab}**:' if HARAKA.search(lab) and len(lab) <= 60 else lab + ':')
            ln = re.sub(r'(^|(?<=\.)\s)([^:.،"«»*\d][^:.،"«»*]{0,60}?):', bold, ln)
        ln = re.sub(r'\{([^}]*)\}', r'﴿\1﴾', ln)
        # علامات التنصيص «»
        if ln.count('"') % 2 == 0:
            ln = re.sub(r'"([^"]*)"', r'«\1»', ln)
        ln = re.sub(r'\s?\((\d{1,2})\)', lambda m: f'[{m.group(1)}]', ln)
        out.append(ard(ln))
    return {'pages': pages, 'text': '\n'.join(out), 'footnotes': [{'n': int(n), 'text': ard(t)} for n, t in fns]}

files = {}
def surah(s):
    p = os.path.join(ROOT, f'content/irab/{s}.json')
    if p not in files: files[p] = json.load(open(p, encoding='utf-8'))
    return {a['id']: a for a in files[p]['ayat']}, files[p]

def put(aid, tafseel):
    s = int(aid.split(':')[0]); m, f = surah(s)
    if aid in m:
        if m[aid].get('tafseel'): raise SystemExit(f'{aid} has tafseel already')
        m[aid]['tafseel'] = tafseel
    else:
        f['ayat'].append({'id': aid, 'words': [], 'tafseel': tafseel})
        f['ayat'].sort(key=lambda a: int(a['id'].split(':')[1]))

done = []
for aid, (nid, mstart, nstart, mend) in SPLITS.items():
    m, _ = surah(int(aid.split(':')[0]))
    t = m[nid]['tafseel']; txt = t['text']
    pos = txt.find(nstart, 1)
    if pos < 0: raise SystemExit(f'{aid}: no split point in {nid}')
    head, rest = txt[:pos].rstrip(), txt[pos:]
    if mstart: head = head[head.find(mstart):]
    if mend: head = head[:head.find(mend)].rstrip()
    fh, fr = refs(head), refs(rest)
    fn = t.get('footnotes', [])
    put(aid, {'pages': list(t['pages']), 'text': head, 'footnotes': [x for x in fn if x['n'] in fh],
              'note': f'فُصل من نص الآية {ard(nid.split(":")[1])} حيث وقع في التقسيم الأول'})
    t['text'] = rest; t['footnotes'] = [x for x in fn if x['n'] in fr]
    done.append(aid)

for nid, nstart in TRIM.items():
    m, _ = surah(int(nid.split(':')[0]))
    t = m[nid]['tafseel']; pos = t['text'].find(nstart)
    if pos <= 0: raise SystemExit(f'{nid}: no trim point')
    t['text'] = t['text'][pos:]; fr = refs(t['text'])
    t['footnotes'] = [x for x in t.get('footnotes', []) if x['n'] in fr]

for aid, pg in PAGES.items():
    s_, _ = surah(int(aid.split(':')[0])); s_[aid]['tafseel']['pages'] = pg

for p in sorted(glob.glob(os.path.join(HERE, 'khizana/*.txt'))):
    s, a = os.path.basename(p)[:-4].split('-')
    tf = convert(open(p, encoding='utf-8').read())
    tf['source'] = 'خزانة المعارف، كتاب 1300243'
    put(f'{s}:{a}', tf); done.append(f'{s}:{a}')

for p, f in files.items():
    open(p, 'w', encoding='utf-8').write(json.dumps(f, ensure_ascii=False, indent=1) + '\n')
print(len(done), 'ayat filled')
