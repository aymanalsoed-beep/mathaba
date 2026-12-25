"""يجهّز الكتابين اللذين أرسلتهما «خزانة المعارف» (الاستغناء للأدفوي، والتحرير والتحبير لابن النقيب) على صورة ملفات «تراث»،
ليقسمهما build_turath_tafsir.py على الآيات كسائر الكتب.

الاستعمال: python3 -I sites/fasr/scripts/khizana_raw.py مجلد_ملفات_الخزانة مجلد_الناتج [adfuwi|naqib …]
يقرأ <الكتاب>.json (pages: id، part، page، text، footnotes؛ وtoc) ويكتب <رقمه>.json و<رقمه>.idx.

ما يُصنع بالنص:
- حواشي المحققين لا تُنقل، ومنها ما التصق بالمتن في بعض أجزاء الأدفوي (١٠ و١١ و٢٧ و٢٩ وبعض غيرها) فيُفصل:
  أول الحواشي حيث يعود الترقيم إلى (١) ويبلغ ما بلغته الإحالات قبله، وتتمة حاشية الصفحة السابقة تبدأ بعلامة «=»،
  أو من أول كلماتها في NOTE حيث خلت من العلامة (عُيّنت بالنظر).
- أرقام الإحالات ولوحات المخطوط تُحذف، ورموز خطوط الطباعة (¢ © ®) تُردّ إلى معناها.
- ما أقحمه الناسخ في كتاب الأدفوي من «التبيان» للعكبري (ت ٦١٦هـ) بنص المحقق (ALIEN) لا يُنسب إلى المؤلف، فيُترك.
"""
import collections, json, os, re, sys

D = '٠١٢٣٤٥٦٧٨٩'
num = lambda t: int(''.join(str(D.index(c)) for c in t))
REF = re.compile(r'\(\s*([٠-٩]{1,2})\s*\)')
LEAF = re.compile(r'\s?[\[<>(]{1,2}\s*(?:ج[٠-٩]+\s*/\s*)?(?:[٠-٩]+\s*/\s*)?(?:ل\s*)?(?:[٠-٩]+\s*م?\s*/{0,2}\s*(?:أب|[أبوظ])|[أب]\s*/\s*[٠-٩]+)\s*[\]<>)]{1,2}(?:\s*/(?=\s))?')

# ---------------------------------------------------------------- الحواشي الملتصقة بالمتن
NOTE = {7766: ' الجمعة لإحدى عشرة', 7770: ' رسول الله ﷺ وأديت إليه', 7789: 'قال إنه مات سنة', 7798: ' مات أفقه الناس', 7810: ' فراسٍ، مات', 7825: ' المصري مولى لآل',
        7873: ' وتهذيب التهذيب', 7990: ' وعشرين ومائة، ويقال', 8013: '؛ ثلاث وتسعين', 8030: 'الٓمٓ﴾ [السجدة]', 8041: '(نحن معاشر الأنبياء', 8053: 'قلبت الواو ياء للكسرة',
        8055: 'رواية الطبري فهي', 8057: 'وابن عمر، وغيرهم. روى', 8058: 'مقعدك الذي ترى', 8092: 'الامام أحمد مسند', 8098: 'هذا القول يجب أن يكون نصب', 8112: ' انظر:شرح الشواهد',
        8113: 'بكسر اللام، وقرأ عاصم', 8117: ' ١- هل رفع', 8119: 'فصار المعنى: لم يحافظوا', 8126: 'عمرو بن العلاء وحماد', 8137: 'وكان من جلة أصحابه', 8144: 'قال: هي: لا إله إلا الله'}
NOT_NOTES = {6187, 8250, 8266, 8267}  # عاد فيها ترقيم الإحالات في المتن نفسه

def chain(n, xs):
    """آخر العدّ المتصل بعد n في الأرقام xs، وموضعه."""
    at = None
    for p, x in xs:
        if x == n + 1: n, at = x, p
    return n, at

def cut_notes(i, t, has):
    """متن الصفحة بلا حواش ملتصقة. has: أرقام الحواشي المفصولة عنه في الأصل."""
    if i in NOT_NOTES or has and has[0] == 1: return t
    if re.match(r'\s*=', t) and not has: return ''  # صفحة كلها تتمة حاشية
    T = [(m.start(), num(m[1]), t[m.start() - 1] if m.start() else '\n') for m in REF.finditer(t)]
    best = None
    for k, (p, n, c) in enumerate(T):
        if n > 2 or c not in '\n ' or not k or not t[p + 3:].strip(): continue
        w, last = chain(T[0][1], [x[:2] for x in T[1:k]])
        m = chain(n, [x[:2] for x in T[k + 1:] if x[2] in '\n .،:'])[0]
        if has:
            if m + 1 != has[0]: continue
            m = has[-1]
        if abs(w - m) > (2 if c == '\n' or n == 1 else 1): continue
        s = (abs(w - m), n != 1, c != '\n', p)
        if best is None or s < best[0]: best = s, p, T[0][0] if last is None else last
    if not best: return t
    p, last = best[1:]
    if i in NOTE: p = t.index(NOTE[i])
    e = t.find('=', last, p)
    return t[:e if e >= 0 else p]

# ---------------------------------------------------------------- التنظيف
def quran(q):
    """نص الآية بترميز خط المصحف المستعمل في الموقع، وبعض الأجزاء بترميز «تنزيل»."""
    if 'ۡ' in q or not re.search('[ْ۟]|ـٰ|[ًٌٍ][ۭۢ]', q): return q
    for a, b in (('ـٰ', 'ٰ'), ('ْ', 'ۡ'), ('۟', 'ْ'), ('ًۭ', 'ٗ'), ('ٌۭ', 'ٞ'), ('ٍۢ', 'ٖ'), ('ًۢ', 'َۢ'), ('ٌۢ', 'ُۢ'), ('ٍۭ', 'ِۭ')): q = q.replace(a, b)
    return q

def clean(t, notes):
    t = re.sub(r'\d', lambda m: D[int(m[0])], t)
    t = t.replace('\xa0', ' ').replace('\u200c', '').replace('©', '«').replace('®', '»').replace('◌', '')
    t = re.sub(r'\s*¢', ' رضي الله عنه', t).replace('عائشة >', 'عائشة رضي الله عنها').replace('[I]', 'رضي الله عنه')
    t = re.sub(r'\s*(?:\*\s*){2,}\s*', '\n', re.sub(r'(?:⁕\s*)+|✸ ?|\[بسملة مصورة\]', '', t))
    leaf = bool(LEAF.search(t)); t = LEAF.sub('', t)
    if leaf: t = re.sub(r'(?<![٠-٩])\s*/،?(?=\s|$)|(?<=\s)/', '', t)  # علامة أول اللوحة في السطر
    # رقم الإحالة: ما له حاشية، أو اتصل بما قبله، أو بقي وحده في سطر
    for _ in 0, 1: t = re.sub(r'(^|\s*)\(\s*([٠-٩]{1,2})\s*\)', lambda m: '\n' * ('\n' in m[1] and notes != {0}) if num(m[2]) in notes or not m[1] and m.start() or notes == {0} else m[0], t)
    t = re.sub(r'\}\s*﴾', '﴾', re.sub(r'﴿\s*\{', '﴿', t))
    t = re.sub(r'﴿([^﴿﴾]*)﴾', lambda m: f"﴿{quran(re.sub(r'[*]', ' ', m[1])).strip()}﴾", t)
    t = re.sub(r'(?m)^[ .•●*]+(?=\S)|^[ .*•●=-]+$', '', t)
    return re.sub(r'(?<=\S) +(?=[،؛.:](?:\s|$))', '', re.sub(r'[ \t]+', ' ', t)).strip()

def unwrap(t):
    """أجزاء نُسخت بأسطر المطبوع: يوصل السطر الذي لم يتم كلامه بما بعده."""
    out = []
    for l in t.split('\n'):
        l = l.strip()
        if out and l and len(out[-1]) > 45 and not re.search(r'[.:؟!»﴾\])"]$', out[-1]) or out and re.match(r'[.،؛:]', l): out[-1] += ' ' * (not re.match('[.،؛:]', l)) + l
        elif l: out.append(l)
    return '\n'.join(out)

# ---------------------------------------------------------------- نص الآيات بلا أقواس
WORDS = f'{os.path.dirname(os.path.abspath(__file__))}/../../../data/core/words.tsv'
def skel(t):
    t = re.sub(r'[^\u0621-\u064a\u0671 ]', '', t)
    return re.sub(r'[ءآأؤإئاوىيٱ]', '', t.replace('ة', 'ه')).replace(' ', '')

def sura_words(s, cache={}):
    """كلمات السورة بهيكلها [(الكلمة، أهي أول آية)]، وما لا هيكل له (نحو «أو») يُضم إلى ما بعده."""
    if not cache:
        with open(WORDS, encoding='utf-8') as f:
            head = f.readline().rstrip('\n').split('\t')
            for l in f:
                r = dict(zip(head, l.rstrip('\n').split('\t'))); q, a, w = map(int, r['key'].split(':'))
                for k, x in enumerate(re.split(r'\s+', r['text'])):
                    if skel(x): cache.setdefault(q, []).append((skel(x), a))
    return cache[s]

def mark_quran(t, s):
    """جزء الأنبياء والحج نُسخ أكثره بلا أقواس للآيات: تُحاط ﴿ ﴾ كل ثلاث كلمات متتابعة فأكثر وافقت نص السورة،
    ويُبدأ سطر عند أول الآية، ليُعرف موضع الكلام عليها."""
    W = sura_words(s); out = []
    for l in t.split('\n'):
        if '﴿' in l: out.append(l); continue
        T = [(m.start(), m.end(), skel(m[0])) for m in re.finditer(r'\S+', l)]; T = [x for x in T if x[2]]
        k, last, r = 0, 0, ''
        while k < len(T):
            n, z = max(((next((g for g in range(min(len(T) - k, len(W) - z) + 1) if g == min(len(T) - k, len(W) - z) or T[k + g][2] != W[z + g][0])), -z) for z in range(len(W)) if W[z][0] == T[k][2]), default=(0, 0)); z = -z
            if n >= 3 and sum(len(T[k + g][2]) for g in range(n)) >= 8:
                b, e = T[k][0], T[k + n - 1][1]
                if z == 0 or W[z - 1][1] != W[z][1]:  # أول آية
                    m = re.search(r'(?:^|\s)و?قوله(?: (?:عز ?وجل|جل وعز|تعالى|سبحانه|جل ثناؤه|جل|عز|وعز))*\s*$', l[last:b]); x = last + m.start() if m else b
                    r += l[last:x].rstrip() + '\n' + l[x:b].lstrip()
                else: r += l[last:b]
                r += f'﴿{l[b:e]}﴾'; last = e; k += n
            else: k += 1
        out.append((r + l[last:]).strip())
    return '\n'.join(out)

# ---------------------------------------------------------------- الاستغناء
# (أول صفحة، أول الكلام، آخر صفحة، آخر الكلام): فاطر ١٨–٤٥، ويس كلها، والصافات ١–٥٤، والزمر ٣–٧٥
ALIEN = [(10454, '"قوله تعالى:', 10460, None), (10461, '', 10476, None), (10477, '" الواو', 10483, '" (٧).'), (10786, '"﴿', 10797, None)]
SURAS = [1, 2, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, *range(37, 115)]
HEADS = {5: (1465, ''), 9: (5577, ''), 16: (7391, '[سورة النحل]'), 21: (8283, '')}  # سور ليست في فهرس الخزانة

LEADS = re.compile(r'(?:ثم )?و?(?:أما )?(?:قوله|قال|قول الله)(?: (?:عز|وعز|جل|وجل|تعالى|سبحانه|ثناؤه|تبارك|وتعالى|الله|ذكره|اسمه|من قائل)){0,5} ?:?')
lead = lambda l: LEADS.fullmatch(' '.join(bare(l).replace('-', ' ').split()))
bare = lambda t: re.sub('[\u0610-\u061a\u064b-\u065f\u0670\u06d6-\u06ed]', '', t).strip()

def adfuwi(d):
    pages, H = [], []
    heads = {}  # أول عنوان لكل سورة، والمكرر منها أول جزء جديد
    seen, order = set(), iter([s for s in SURAS if s not in HEADS])
    FULL = re.compile('[\u064b-\u0652\u0670]')
    for x in d['toc']:
        name = FULL.sub('', x['title'])
        if x['page_id'] == 10461 or x['page_id'] in seen or x['page_id'] in (7751, 11354): continue
        seen.add(x['page_id']); heads[next(order)] = (x['page_id'], x['title'])
    assert next(order, None) is None
    heads.update(HEADS); at = {p: (s, t) for s, (p, t) in heads.items()}
    for p in d['pages']:
        i, t, n = p['id'], p['text'], [num(x) for x in re.findall(r'^\s*\(([٠-٩]+)\)', p['footnotes'] or '', re.M)]
        t = cut_notes(i, t, n)
        for a, x, b, y in ALIEN:
            if a <= i <= b:
                u = t.index(x) if i == a else 0; v = t.index(y) + len(y) if i == b and y else len(t); t = t[:u] + t[v:]
        head = at.get(i)
        if head and head[1]:
            k = next((l for l in t.split('\n') if l.strip() == head[1].strip()), None) or next((l for l in t.split('\n') if head[1][:12] in l), None)
            if k is None: print('   عنوان لم يوجد', i, head, t[:80])
            else: t = t.replace(k, '\u2042', 1)
        elif head: t = '\u2042\n' + t
        t = clean(t, {0})  # أرقام الآيات فيه بلا أقواس، فكل رقم بين قوسين إحالة
        if p['part'] == 24: t = mark_quran(t, 21 if i < heads[22][0] else 22).replace('﴿{', '﴿').replace('}﴾', '﴾')
        pages.append(dict(vol=str(p['part']), page=p['page'], text=t))
    wrap(pages)
    for p, n in zip(pages, pages[1:] + [None]):  # «وقوله جل وعز:» في سطر، والآية في السطر أو الصفحة بعده: تُوصل بها
        L = [l for l in p['text'].split('\n') if not re.search('تم (?:الكتاب|الجزء) المبارك بحمد', bare(l))]  # خاتمة الناسخ
        for k in range(len(L) - 2, -1, -1):
            if lead(L[k]) and L[k + 1].startswith('﴿'): L[k:k + 2] = [f'{L[k]} {L[k + 1]}']
        if n and lead(L[-1]) and n['text'].startswith('﴿'): n['text'] = f'{L.pop()} {n["text"]}'
        p['text'] = '\n'.join(L)
    for i in sorted(at):
        H.append(dict(title=f'سورة {at[i][0]}', level=1, page=i)); t = pages[i - 1]['text']
        assert t.count('\u2042') == 1, (i, t[:100]); pages[i - 1]['text'] = t.replace('\u2042', f'<span id="toc-{len(H)}">سورة {at[i][0]}</span>')
    return pages, H

# ---------------------------------------------------------------- التحرير والتحبير
# ينقل ابن النقيب طائفة من الآيات ثم يعقد لها أبوابًا (أسباب النزول، القراءات، الإعراب، التفسير والتأويل، الناسخ، الأحكام، الحقائق)
# يعود في كل باب إلى تلك الآيات من أولها: فالمقطع هو الطائفة كلها. حدودها من نص المؤلف «قوله تعالى … إلى قوله …»، عُيّنت بالنظر:
# (الصفحة، السورة، من، إلى، أول السطر الذي يبدأ به المقطع مجردًا من الشكل، أو '' لأول الصفحة).
# وما قبل الصفحة ٥٠٧ مقدمة في البلاغة وعلوم القرآن، وشرح الاستعاذة؛ وليس في الموجود كلام على الفاتحة ١ إلى ٤.
PASS = [(507, 1, 5, 5, ''), (515, 1, 6, 6, 'قوله تبارك وتعالى'), (525, 1, 7, 7, 'قوله عز وجل: ﴿صر'),
        (592, 2, 1, 25, ''), (631, 2, 26, 29, 'قوله تعالى: ﴿إن'), (723, 2, 30, 33, '[قوله تعالى:]'), (793, 2, 34, 34, 'قوله تعالى'), (828, 2, 35, 35, 'قوله تعالى'),
        (858, 2, 36, 38, 'قوله تعالى: ﴿فأزل'), (926, 2, 39, 39, 'قوله تعالى'), (929, 2, 40, 43, 'قوله تعالى'), (1002, 2, 44, 45, 'قوله تعالى'),
        (1005, 2, 243, 245, 'قوله تعالى'), (1076, 2, 246, 252, 'قوله تعالى'), (1175, 2, 253, 254, 'قوله تعالى'), (1210, 2, 255, 257, 'قوله تعالى: ﴿ٱلل'),
        (1213, 3, 19, 22, ''), (1360, 3, 23, 27, 'قوله عز وجل: ﴿ألم'), (1515, 3, 28, 30, 'قوله تعالى: ﴿لا يتخذ'), (1621, 3, 31, 32, 'قوله تعالى: ﴿قل'), (1671, 3, 33, 34, 'قوله عز وجل: ﴿إن'),
        (1721, 8, 51, 54, ''), (1753, 8, 55, 75, 'قوله عز وجل: ﴿إن شر'),
        (1944, 9, 1, 5, ''), (2020, 9, 6, 15, 'قوله عز وجل'), (2078, 9, 16, 23, 'قوله عز وجل'), (2134, 9, 24, 28, 'قوله تبارك'), (2198, 9, 29, 35, 'قوله عز وجل'),
        (2341, 9, 36, 42, 'قوله تبارك'), (2470, 9, 43, 54, '﴿عفا'),
        (2561, 16, 1, 15, ''), (2686, 16, 16, 29, 'من آية'), (2736, 16, 30, 42, 'من آية'), (2790, 16, 43, 60, 'من آية'), (2871, 16, 61, 72, 'من آية'),
        (2963, 18, 71, 82, ''), (3040, 18, 83, 101, 'قوله تعالى'), (3114, 18, 102, 110, 'قوله تعالى: ﴿أفحسب'),
        (3150, 19, 1, 15, 'سورة مريم'), (3228, 19, 16, 33, 'قوله تبارك'), (3321, 19, 34, 58, 'قوله تعالى'), (3414, 19, 59, 72, 'قوله تعالى: ﴿فخلف'), (3479, 19, 73, 98, ''),
        (3568, 20, 1, 18, ''), (3709, 20, 19, 48, 'قوله تعالى: ﴿قال ألقها'),
        (3867, 26, 1, 40, ''), (3945, 26, 41, 68, 'قوله تعالى: ﴿فلما ج'), (3998, 26, 69, 99, 'قوله تعالى: ﴿وٱتل'), (4072, 26, 100, 140, 'من قوله'), (4110, 26, 141, 175, 'قوله تعالى: ﴿كذبت'), (4134, 26, 176, 227, 'قوله تعالى: ﴿كذب'),
        (4205, 27, 1, 19, ''), (4295, 27, 20, 44, 'قوله تعالى: ﴿وتفقد'), (4373, 27, 45, 93, 'قوله تعالى: ﴿ولقد'),
        (4482, 28, 1, 15, ''), (4547, 28, 16, 30, 'قوله تعالى: ﴿قال رب'), (4603, 28, 32, 46, 'قوله تعالى: ﴿قال رب'), (4645, 28, 47, 75, 'قوله تعالى سبحانه')]
# من المدثر إلى الناس كل سورة مقطع واحد
WHOLE = [4712, 4858, 4977, 5024, 5094, 5163, 5235, 5287, 5338, 5361, 5416, 5453, 5493, 5521, 5573, 5620, 5687, 5727, 5755, 5785, 5830, 5855, 5879, 5916, 5947, 5986, 6011,
         6041, 6059, 6094, 6110, 6129, 6154, 6178, 6200, 6225, 6239, 6271, 6296, 6332, 6355]
BABS = ['أسباب النزول', 'القراءات', 'الإعراب', 'التفسير والتأويل', 'الناسخ والمنسوخ', 'الأحكام', 'الحقائق']

def naqib(d):
    last = collections.Counter()  # عدد آيات كل سورة
    with open(WORDS, encoding='utf-8') as f:
        next(f)
        for l in f: q, a = map(int, l.split(':')[:2]); last[q] = max(last[q], a)
    at = collections.defaultdict(list); pages, marks = [], 0
    for x in PASS + [(p, s, 1, last[s], '') for s, p in enumerate(WHOLE, 74)]: at[x[0]].append(x)
    babs = collections.defaultdict(list)
    for x in d['toc']:
        if x['title'].strip() in BABS: babs[x['page_id']].append(x['title'].strip())
    for p in d['pages']:
        i, t = p['id'], p['text']
        t = re.sub('(?s)\\s*(﴾?)--- الحواشي ---.*', r'\1', t)  # حاشية الصفحة في متنها
        notes = {num(x) for x in re.findall(r'^\s*\(([٠-٩]+)\)', p['footnotes'] or p['text'], re.M)}
        L = clean(t, set() if re.search('من آية \\(', t) else notes)
        L = re.sub(r'(\S)\(([٠-٩]{1,2})\)', lambda m: m[1] if num(m[2]) in notes else m[0], L).split('\n')
        for b in babs[i] if i > 506 else []:  # عنوان الباب في سطر وحده بصورة واحدة
            k = next((k for k, l in enumerate(L) if bare(l).strip(' :.[]') == b), None)
            if k is None:  # متصل بأول السطر أو بآخره
                k = next((k for k, l in enumerate(L) if bare(l).startswith(b + ':')), None)
                if k is not None: L[k:k + 1] = [b, L[k].split(':', 1)[1].strip()]; continue
                k = next((k for k, l in enumerate(L) if bare(l).endswith(b)), None)
                if k is None: print('   باب لم يوجد', i, b, [bare(l)[:50] for l in L if b[-4:] in bare(l)]); continue
                L[k] = ' '.join(L[k].split()[:-len(b.split())]); k += 1; L.insert(k, b)
            L[k] = b
        for _, s, a, z, key in at[i]:
            k = next((k for k, l in enumerate(L) if bare(l).startswith(key)), None)
            if k is None: print('   مقطع لم يوجد', i, key, [bare(l)[:40] for l in L]); continue
            L.insert(k, f'<span>[سورة {s} ({"".join(D[int(c)] for c in str(s))}): الآيات {"".join(D[int(c)] for c in str(a))} الى {"".join(D[int(c)] for c in str(z))}]</span>'); marks += 1
        pages.append(dict(vol=str(p['part']), page=p['page'], text='\n'.join(L) if i > 506 else ''))
    assert marks == len(PASS) + 41, marks
    wrap(pages)
    return pages, []

def wrap(pages):
    st = collections.defaultdict(list)
    for p in pages:
        L = [l for l in p['text'].split('\n') if len(l) > 45]
        st[p['vol']] += [not re.search(r'[.:؟!»﴾\])"،؛]$', l) for l in L[:-1]]
    for v, x in st.items():
        r = sum(x) / max(1, len(x))
        if r > .1:
            print('   أسطر مقطوعة في الجزء', v, round(r, 2))
            for p in pages:
                if p['vol'] == v: p['text'] = unwrap(p['text'])

BOOKS = {'adfuwi': (1300245, 'الاستغناء_للأدفوي', adfuwi), 'naqib': (1300248, 'التحرير_والتحبير_لابن_النقيب', naqib)}

def main():
    src, raw, only = os.path.abspath(sys.argv[1]), os.path.abspath(sys.argv[2]), sys.argv[3:]
    os.makedirs(raw, exist_ok=True)
    for slug, (n, name, f) in BOOKS.items():
        if only and slug not in only: continue
        with open(f'{src}/{name}.json', encoding='utf-8') as g: d = json.load(g)
        assert [p['id'] for p in d['pages']] == list(range(1, len(d['pages']) + 1))
        pages, H = f(d)
        for x, o in (('json', {'pages': pages}), ('idx', {'indexes': {'headings': H}})):
            with open(f'{raw}/{n}.{x}', 'w', encoding='utf-8') as g: json.dump(o, g, ensure_ascii=False)
        print(slug, 'صفحات', len(pages), 'حروف', sum(len(p['text']) for p in pages), 'عناوين', len(H))

if __name__ == '__main__':
    main()
