#!/usr/bin/env python3
"""«تحرير النشر» للإزميري: عزو الأوجه إلى كتب «النشر» وطرقه، مرتبًا على القراء العشرة.
المصدر data/tahrir-nashr/nashr.txt: متن الكتاب بحروفه، «[[ص]]» أول كل صفحة، «## » أول كل باب،
و«{السورة/الآية}» تخريج المحقق للموضع من حاشيته. وما في الحواشي غير ذلك من فروق النسخ والتراجم لم يُنقل.
الناتج data/tahrir-nashr/nashr.json: لكل فقرة بابها وصفحتها ونصها وكلماتها «k».
تُربط الفقرة بالكلمة إذا وُجد اللفظ المقوّس في الآية المخرَّجة، أو كان بلا تخريج ومواضعه في القرآن ١٢ فأقل.
وما ذُكر من الألفاظ مثالًا لأصل عام لا يُربط بكل نظائره، ويبقى في صفحة الكتاب.
  python3 -I scripts/gen_tahrir_nashr.py [--check] [-v]"""
import collections, json, pathlib, re, sys, unicodedata
here = pathlib.Path(__file__).resolve().parent.parent
D = here / 'data' / 'tahrir-nashr'
AR = str.maketrans('٠١٢٣٤٥٦٧٨٩', '0123456789')
SURAHS = '''الفاتحة البقرة عمران النساء المائدة الأنعام الأعراف الأنفال التوبة يونس هود يوسف الرعد إبراهيم الحجر النحل الإسراء الكهف
مريم طه الأنبياء الحج المؤمنون النور الفرقان الشعراء النمل القصص العنكبوت الروم لقمان السجدة الأحزاب سبأ فاطر يس الصافات ص الزمر غافر
فصلت الشورى الزخرف الدخان الجاثية الأحقاف محمد الفتح الحجرات ق الذاريات الطور النجم القمر الرحمن الواقعة الحديد المجادلة الحشر الممتحنة
الصف الجمعة المنافقون التغابن الطلاق التحريم الملك القلم الحاقة المعارج نوح الجن المزمل المدثر القيامة الإنسان المرسلات النبأ النازعات
عبس التكوير الانفطار المطففين الانشقاق البروج الطارق الأعلى الغاشية الفجر البلد الشمس الليل الضحى الشرح التين العلق القدر البينة
الزلزلة العاديات القارعة التكاثر العصر الهمزة الفيل قريش الماعون الكوثر الكافرون النصر المسد الإخلاص الفلق الناس'''.split()
assert len(SURAHS) == 114
NUM = {n: i for i, n in enumerate(SURAHS, 1)} | {'القتال': 47, 'ن': 68, 'نون': 68, 'الإنفطار': 82, 'المائة': 5, 'سبا': 34}
QARI = ['نافع', 'ابن كثير', 'أبو عمرو', 'ابن عامر', 'عاصم', 'حمزة', 'الكسائي', 'أبو جعفر', 'يعقوب', 'خلف العاشر']
# ألفاظ مقوّسة في الكتاب ليست من التلاوة: أسماء حروف وأبواب، وعبارات صارت كلمة قرآنية في الرسم
STOP = set('الياء الهاء الهمز الهمزة التاء الواو الراء اللام الطاء الحاء الفاء الألف الجيم النون الميم الضاد الظاء السين الصاد الزاي الخاء العين الغين الكاف الذال الدال الثاء باب روى و قال من في ثم على عن ما بل'.split())

def rasm(t):
    t = ''.join(c for c in unicodedata.normalize('NFD', t.replace('ٱ', 'ا')) if not unicodedata.combining(c))
    return re.sub('[^ء-ي ]|[اء]|ـ', '', t.replace('ى', 'ي').replace('ة', 'ه')).strip()

rows = [l.split('\t') for l in (here.parent.parent / 'data/core/words.tsv').read_text(encoding='utf-8').splitlines()[1:]]
KEYS = [r[0] for r in rows]
R = [rasm(r[3]) for r in rows]
AT, FIRST = collections.defaultdict(list), collections.defaultdict(list)
for i, k in enumerate(KEYS): AT[k.rsplit(':', 1)[0]].append(i); FIRST[R[i]].append(i)

def find(words, among=None):
    """مواضع اللفظ متتابع الكلمات في آية واحدة"""
    out = []
    for i in (among if among is not None else FIRST.get(words[0], [])):
        if R[i:i + len(words)] == words and KEYS[i].split(':')[0] == KEYS[min(i + len(words), len(KEYS)) - 1].split(':')[0]:
            out.append(i)
    return out

def slack(t): return re.sub('[ويئؤ ]', '', t).replace('ص', 'س').replace('ة', 'ه')
L = [slack(r) for r in R]
def near(words, ayat):
    """اللفظ في آيات بعينها مع التسامح في حروف العلة والهمز والوصل، لاختلاف رسم المطبوع عن رسم المصحف"""
    w, out = slack(''.join(words)), []
    for a in ayat:
        ix = AT.get(a, [])
        for n in range(len(ix)):
            for m in range(1, 6):
                j = ''.join(L[i] for i in ix[n:n + m])
                if len(w) > 1 and (j == w or (len(w) > 2 and m == 1 and j.endswith(w) and len(j) - len(w) == 1)): out.append(ix[n:n + m]); break
    return out

QUOTE = re.compile(r'(?:«\(|﴿\(|\(﴿|[(«﴿])([^()«»﴿﴾{}]{2,60})(?:\)»|\)﴾|﴾\)|[)»﴾])?\*?[)﴾»]*(?:\s+في ([ء-ي]+))?\s*(?:\{([^}]*)\})?')
# ألفاظ خرّجها المحقق في غير موضعها، أو كُتبت في المطبوع على قراءة غير حفص: اللفظ كما في الكتاب ← كلماته
MAN = {'إلى ربّى إنّ غليظ': '41:50:18-20', 'لِنُذِيقَهُمْ': '30:41:10', 'أن تكون ميتة': '6:145:13-15', 'لعنا كثيرا': '33:68:7-8',
       'وليجزين الذين': '16:96:8-9', 'تأمروننى': '39:64:4', 'وَلِيُوَفِّيَهُمْ': '46:19:5', 'ما يؤمنون، وما يذكرون': '69:41:6-7 69:42:5-6',
       'تمنى': '75:37:6', 'وما يشاؤن': '76:30:1-2', 'ويكون لكما': '10:78:8-9', 'ردما ائتوني': '18:95:12-12 18:96:1-1', 'أولم تروا': '29:19:1-2',
       'من آنائ الليل': '20:130:13-15', 'رِءْيًا': '19:74:9', 'هزؤا، وكفؤا': '112:4:4', 'نُصْلِهِ': '4:115:17', 'ماليه لا أرى': '27:20:4-7',
       'عَذابٍ اُرْكُضْ': '38:41:11 38:42:1', 'أَعْجَمِيٌّ': '41:44:9', 'أئمة': '9:12:11 21:73:2 28:5:10 28:41:2 32:24:3', 'أإنكم': '41:9:2', 'الرياح': '22:31:18',
       'تهد': '30:53:3', 'نَأى': '17:83:6', 'بيئس': '7:165:15', 'إن لم، ومن رسول': '',
       'أأن كان': '68:14:1-2', 'يُعَذِّبُ مَنْ': '2:284:21-22', 'والذين يدعون': '40:20:4-5', 'تفعلون': '27:88:18', 'يفعلون': '27:88:18',
       'يفصل': '60:3:8', 'إِناهُ': '33:53:16', 'أانبئكم': '3:15:2', 'اللاء': '33:4:12 58:2:12 65:4:1 65:4:12', 'إيتائ': '16:90:6',
       # ما طابق رسمُه غيرَ المراد، أو كان أصلًا عامًا
       **dict.fromkeys(['الهاء، والياء', 'فعلى', 'إِنِّي', 'أَأُلْقِيَ', 'أدرى', 'أَدْرِي', 'أأنتم', 'آمن', '(آمن', 'أإن لنا', 'الله أكبر', 'ممه', 'لدىّ'], '')}
bare = lambda t: ''.join(c for c in unicodedata.normalize('NFD', t) if not unicodedata.combining(c)).strip(' (')
MAN = {bare(k): v for k, v in MAN.items()}
def man(q):
    out = []
    for x in MAN[q].split():
        s, a, w = x.split(':'); lo, _, hi = w.partition('-')
        out += [f'{s}:{a}:{n}' for n in range(int(lo), int(hi or lo) + 1)]
    return out
def refs(t):
    out, s = [], None
    for name, nums in re.findall(r'([ء-ي]+)\s*/\s*([٠-٩]+(?:\s*[،,]\s*[٠-٩]+)*)', t):
        s = NUM.get(name) or NUM.get(re.sub('^و', '', name))
        if s: out += [f'{s}:{int(n.translate(AR))}' for n in re.findall('[٠-٩]+', nums)]
    return out

miss = []
def link(text, page):
    ks, qs = [], []
    for q, sura, ref in QUOTE.findall(text):
        w = [x for x in rasm(q).split() if x]
        if not w or (not ref and q.strip() in STOP): continue
        at = refs(ref)
        if MAN.get(bare(q)) == '' and not at: continue
        if MAN.get(bare(q)): ks += man(bare(q)); hit = []
        elif ref:
            hit = [i for a in at for i in find(w, AT.get(a, []))]
            if not hit:   # رقم الآية في الحاشية قد يزيد أو ينقص لاختلاف العد أو سهو الطبع، فيُقبل المجاور في السورة نفسها
                hit = [i for a in at for i in find(w) if KEYS[i].split(':')[0] == a.split(':')[0] and abs(int(KEYS[i].split(':')[1]) - int(a.split(':')[1])) <= 3]
            if not hit:
                hit = [i for i in find(w) if KEYS[i].split(':')[0] in {a.split(':')[0] for a in at}]
                if len(hit) > 2: hit = []
            if not hit:   # رسم المطبوع غير رسم المصحف
                spans = near(w, at) or near(w, [f"{a.split(':')[0]}:{int(a.split(':')[1]) + d}" for a in at for d in (1, -1, 2, -2)])
                if not spans: miss.append(f'ص{page}: «{q.strip()}» {ref}'); continue
                for sp in spans: ks += [KEYS[i] for i in sp]
        else:
            if len(''.join(w)) < 3: continue
            hit = find(w)
            if sura in NUM: hit = [i for i in hit if KEYS[i].startswith(f'{NUM[sura]}:')]
            if not hit or len(hit) > 12: continue
        for i in hit: ks += KEYS[i:i + len(w)]
        q = re.sub(r'\s+', ' ', q).strip(' *،')
        if q and q not in qs: qs.append(q)
    return sorted(set(ks), key=lambda k: tuple(map(int, k.split(':')))), qs

# صاحب الرواية حين يعطف المؤلف فقرة على ما قبلها ولا يسميه («وروى ﴿…﴾»): يُؤخذ من أقرب فقرة قبلها سمّته، ويُعرض بين معقوفين
NAMES = '|'.join(sorted('''كل القراء|القراء|قالون|ورش|الأزرق|الأصبهاني|القطان عن ورش|القطان|البزى|البزي|قنبل|ابن مجاهد عن قنبل|ابن مجاهد|الدوري|الدورى|السوسي|السوسى|هشام|ابن ذكوان|
الحلواني|الداجوني عن هشام|الداجوني عن الصوري|الداجوني عن ابن ذكوان|الداجوني|الصوري عن ابن ذكوان|الصوري|الأخفش|النقاش عن الأخفش|النقاش|ابن الأخرم|المطوعي|الجمال|ابن عبدان|الرملي|أبو بكر|شعبة|
العليمي|أبو حمدون|حفص|خلف|خلاد|أبو الحارث|ابن وردان|ابن جماز|رويس|روح|إسحاق|إدريس|يحيى|نافع|ابن كثير|أبو عمرو|ابن عامر|عاصم|حمزة|الكسائي|الكسائى|أبو جعفر|يعقوب'''.replace('\n', '').split('|'), key=len, reverse=True))
VERB = r'(?:و\s*)?(?:روى|روي|قرأ|يقف|ويقف|سهل|فخم|أظهر|اختلس|أمال|كان)(?:\s+أيضا)?'
def subjects(items):
    cur, sec = None, None
    for it in items:
        if it['sec'] != sec: cur, sec = None, it['sec']
        t = it['t'].lstrip('* ')
        m = re.match(rf'{VERB}\s+((?:{NAMES})(?:\s+(?:بخلاف عنه))?)(?=[\s:(﴿«،])', t)
        if m: cur = m[1]
        elif re.match(rf'(?:{VERB}(?:\s+باب)?|و|ونحو|و?على)\s*(?:من \S+\s*)?[(﴿«]', t) or re.match(r'و?على\s*\(', t):
            if cur: it['by'] = cur
        elif not re.match(r'ليس|وليس|وفى|وفي', t): it['_?'] = 1; cur = None

def parse():
    items, page, qari, prev = [], '', None, None
    for l in (D / 'nashr.txt').read_text(encoding='utf-8').splitlines():
        m = re.match(r'\[\[(\d+)\]\]\s*', l); cont = False
        if m: page, l, cont = m[1], l[m.end():], True
        l = l.strip()
        if not l or set(l) == {'*'}: continue
        if l.startswith('## '):
            t = l[3:]
            qari = 0 if qari is None else qari + 1 if t.startswith('قراءة') else 'f'
            prev = None; continue
        if qari is None: sec = 'm'
        else: sec = qari
        star = l.startswith('*'); l = l.lstrip('* ')
        # الفقرة تتصل بما قبلها إن بدأت الصفحة بلا نجمة، أو كان ما قبلها منتهيًا بنقطتين
        if prev and not star and (cont or prev['t'].rstrip().endswith((':', '،'))) :
            prev['t'] += (' ' if cont else '\n') + l
            if prev['p'].split('–')[0] != page: prev['p'] = prev['p'].split('–')[0] + '–' + page
        else:
            prev = {'sec': sec, 'p': page, 't': l}; items.append(prev)
    for it in items:
        if it['sec'] not in ('m', 'f'):
            k, q = link(it['t'], it['p'])
            if k: it['k'], it['q'] = k, q
        it['t'] = re.sub(r'\s*\{[^}]*\}', '', re.sub(r'\s*/[٠-٩]+ ?[أاب] ?/\s*', ' ', it['t']))  # أرقام لوحات المخطوط
        it['t'] = re.sub(r'\s+([،؛.])', r'\1', re.sub(r'[ \t]+', ' ', it['t'])).strip()
    subjects(items)
    if '-v' in sys.argv:
        for i in items:
            if '_?' in i and 'k' in i: print('?', i['p'], i['t'][:90].replace('\n', ' '))
            if 'by' in i: print('+', i['p'], '[' + i['by'] + ']', i['t'][:50].replace('\n', ' '))
    for i in items: i.pop('_?', 0)
    return items

items = parse()
out = {'id': 'tahrir-nashr', 'marja': 'tayyiba', 'status': 'draft', 'source': {
    'title': 'تحرير النشر', 'full': 'إتحاف البررة بما سكت عنه نشر العشرة', 'author': 'مصطفى بن عبد الرحمن الإزميري', 'death': 1156,
    'editor': 'خالد حسن أبو الجود', 'edition': 'دار أضواء السلف، ط١، ١٤٢٨هـ', 'turath_book_id': 122170,
    'url': 'https://app.turath.io/book/122170'}, 'qurra': QARI, 'items': items}
txt = json.dumps(out, ensure_ascii=False, separators=(',', ':')) + '\n'
f = D / 'nashr.json'
if '--check' in sys.argv:
    if f.read_text(encoding='utf-8') != txt: sys.exit('الناتج لا يطابق المصدر: شغّل scripts/gen_tahrir_nashr.py')
else: f.write_text(txt, encoding='utf-8')
n = [i for i in items if 'k' in i]
print(f'تحرير النشر: {len(items)} فقرة، {len(n)} منها مربوطة بكلمات، {len({k for i in n for k in i["k"]})} كلمة، {len(miss)} لفظًا لم يوجد في موضعه')
if '-v' in sys.argv: print('\n'.join(miss))
