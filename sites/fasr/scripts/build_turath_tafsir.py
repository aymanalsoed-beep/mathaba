"""يبني نصوص التفاسير المستضافة في الموقع من نسخ «تراث» (وأصلها الشاملة)، مقسومةً على الآيات.

الاستعمال: python3 -I sites/fasr/scripts/build_turath_tafsir.py [مجلد_التنزيل [أسماء كتب بأعيانها…]]
لكل كتاب في BOOKS يُنزَّل ملفان (النص كاملًا، والفهرس) إن لم يكونا في المجلد، ثم يُكتب:
  public/data/tafsir/<slug>/<سورة>.json          مقاطع [من، إلى، النص]
  public/data/tafsir/<slug>/<سورة>-<آية>.json    تتمة السورة الطويلة، تبدأ من هذه الآية
  content/tafsir/{books,spans,pages}.json         بيانات هذه الكتب وحدها، وما سواها لا يُمسّ

القاعدة: لا يُنسب مقطع إلى آية إلا بعلامة في الكتاب نفسه (رقم الآية أو عنوان المقطع) يوافقها نص الآية؛
وما خالف طُبع في التقرير ولم يُجعل بداية مقطع، فيبقى نصه في المقطع الذي ورد فيه. وحواشي المحققين لا تُنقل.
"""
import difflib, html, json, os, re, shutil, subprocess, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
REPO = os.path.dirname(os.path.dirname(ROOT))
RAW = os.path.abspath(sys.argv[1]) if len(sys.argv) > 1 else '/tmp/turath-tafsir'
OUT = f'{ROOT}/public/data/tafsir'
CHUNK = 220_000  # أقصى حجم تقريبي للملف الواحد بالبايت، كي لا تُحمَّل سورة طويلة كلها لآية

# kind: brackets = عناوين «[سورة كذا (٢): الآيات ١ الى ٥]» في النص،
#       numbers  = رقم الآية معلَّم في آخر نصها، inline = رقمها بعد «وقوله: …» بلا تعليم، pages = لكل آية صفحة رقمية،
#       toc = عناوين الآيات في الفهرس وحده، quotes = يُعرف الموضع بمقابلة ما نقله المؤلف من نص الآيات،
#       index = عناوين الآيات في الفهرس وحده بصفحاتها، ويُعيَّن أولها في الصفحة بأول نص الآية،
#       refs = رقم الآية في آخر كل رواية «(الآية ١٧)»،
#       dash = رقم الآية بين شرطتين بعد تفسيرها «- ٥٧-»
# refs = أرقام الآيات داخل ﴿ ﴾ وحدها، وما سواها إحالات حواش
# unpaged = ترقيم النسخة آلي لا يوافق المطبوع، فلا تُذكر للقارئ صفحة
# front = صفحات العنوان في أول كل مجلد، وليست من كلام المؤلف
# deep = أقصى ما يُبحث فيه من أسطر المقطع عن نص الآيات في صدره، لكتاب تطول مقدمات سوره
# whole = ينقل المؤلف نص عدة آيات معًا ثم يعربها كلها ثم يفسرها كلها: فهي مقطع واحد لا يُفرَّق
# at = موضع السورة الصحيح حيث أخطأ الفهرس {السورة: (الصفحة، أول السطر)}
# quotes: q = صورة الاقتباس (﴿ أو « أو قوس، n = بعد «وقوله» بلا أقواس، b = سطر أوله نص الآية بلا أقواس)، flow = الكلام متصل فيُقطع عند أول الآية في أثناء السطر
BOOKS = {
    'al-wajiz-wahidi': dict(id=2547, kind='pages'),
    'maani-zajjaj': dict(id=922, kind='numbers', start=2),
    'maani-farra': dict(id=23634, kind='inline'),
    'lubab-khazin': dict(id=23628, kind='brackets'),
    'gharaib-naysaburi': dict(id=23613, kind='brackets'),
    'tafsir-al-baydawi': dict(id=23588, kind='brackets'),
    'kashf-thalabi': dict(id=18686, kind='quotes', front=4, refs=True),
    'maani-nahhas': dict(id=940, kind='quotes', q='n'),
    'ibn-abi-hatim': dict(id=8658, kind='toc'),
    'tafsir-muqatil': dict(id=23614, kind='dash'),
    'tawilat-maturidi': dict(id=95590, kind='quotes', q='('),
    'al-wasit-wahidi': dict(id=21821, kind='quotes'),
    'taysir-nasafi': dict(id=2063, kind='quotes', front=1, at={1: (187, '')}),  # كلامه على التسمية قبل عنوان الفاتحة
    'lubab-ibn-adil': dict(id=9108, kind='quotes', q='﴿«'),
    'siraj-shirbini': dict(id=1466, kind='quotes', flow=True),
    # عناوين السور في فهرس نسخته متأخرة عن مواضعها، فتُعيَّن بصفحة العنوان في النص
    'al-manar': dict(id=12304, kind='quotes', q='(b', at={2: (87, '(سورة البقرة'), 3: (921, 'سورة آل عمران'), 5: (1974, 'سورة المائدة'), 6: (2521, 'سورة الأنعام'),
                     7: (3102, 'سورة الأعراف'), 8: (3801, 'سورة الأنفال'), 9: (4001, 'سورة التوبة'), 10: (4494, 'سورة يونس'),
                     11: (4796, 'سورة هود'), 12: (4999, 'سورة يوسف')}),
    'tafsir-mujahid': dict(id=12810, kind='quotes', each=True, renum={109: 110, 110: 111, 111: 112}),
    'tafsir-abd-razzaq': dict(id=21791, kind='quotes', each=True),
    'tafsir-tustari': dict(id=23600, kind='index'),
    'lataif-qushayri': dict(id=23629, kind='brackets', end='بعونه تعالى انتهى تحقيق كتاب'),
    'darj-durar': dict(id=122173, kind='quotes', flow=True),
    'gharaib-kirmani': dict(id=12820, kind='quotes', q='('),
    'ijaz-bayan': dict(id=23593, kind='index'),
    'bahir-burhan': dict(id=37538, kind='quotes', q='(', opening=True),
    'tafsir-sakhawi': dict(id=533, kind='quotes', flow=True),
    'tafsir-izz': dict(id=5638, kind='quotes', tail=True),
    'durr-masun': dict(id=9057, kind='pages', bare=True),
    'tafsir-haddad': dict(id=419, kind='quotes'),
    'tafsir-ibn-arafa': dict(id=96753, kind='quotes', renum={94: 100, 95: 101, 96: 102, 97: 103, 98: 107, 99: 108, 100: 109, 101: 110, 102: 111, 103: 112}),
    'nukat-basili': dict(id=1731, kind='quotes', start=287, suras=[*range(1, 16), *range(19, 31), *range(32, 42), *range(44, 53), 55, *range(57, 82), *range(83, 89),
                         92, 93, 94, 95, *range(97, 104), *range(107, 115), 42, 43, 53, 54]),
    'fawatih-nakhjuwani': dict(id=23624, kind='index', start=16, end='سبحان من ابرز ما ابرز من مكمن'),
    'fath-rahman-ulaymi': dict(id=14404, kind='quotes'),
    'tafsir-ibn-kamal': dict(id=9798, kind='quotes', stop=4011, renum={38: 67, 39: 78, 40: 79, 41: 86}),
    'ruh-bayan': dict(id=23612, kind='index'),
    'bahr-madid': dict(id=10273, kind='brackets', then=(55, dict(kind='quotes', flow=True))),  # عناوين نسخته بالآيات إلى القمر، ثم بالسور وحدها
    'tafsir-mazhari': dict(id=21766, kind='index'),
    'marah-labid': dict(id=22769, kind='dash', mark=r'\(([٠-٩]+)()\)'),
    'tafsir-thawri': dict(id=2229, kind='refs', named=True, at={21: (195, '(ومن سورة اقترب')},  # سورة الأنبياء
                           mark=r'\(ال[آا]ي(?:ة|ات) ([٠-٩]+)(?:\s*[-،و]\s*([٠-٩]+))?\)'),
    'tafsir-yahya-sallam': dict(id=12851, kind='quotes', named=True),
    'tafsir-busti': dict(id=30609, kind='quotes', named=True, each=True),
    'tafsir-ibn-mundhir': dict(id=22549, kind='quotes', named=True),
    'tafsir-ibn-furak': dict(id=10523, kind='quotes', named=True, flow=True),
    'tafsir-raghib': dict(id=9231, kind='quotes', named=True, q='﴿('),
    'lubab-kirmani': dict(id=36, kind='quotes', named=True),
    'tafsir-ibn-rajab': dict(id=10463, kind='quotes', named=True, q='('),
    'adhb-namir': dict(id=96296, kind='quotes', named=True),
    'zahrat-tafasir': dict(id=37071, kind='quotes', named=True, q='('),
    'tafsir-shafii': dict(id=9182, kind='quotes', named=True, q='('),
    'maani-akhfash': dict(id=22371, kind='quotes', named=True, front=-1, clean=r'^معانى القرآن للأخفش\n|المعاني الواردة في آيات *(?:(?=<span)|سورة *(?:\([^)\n]*\)\s*|(?=<span)|$)|\n)|\[ ?[٠-٩]+ ?[ءب] ?\] ?',
                         at={1: (1, ''), 27: (457, '﴿إذ قال موسى'), 96: (574, 'سورة (العلق')}),
    'tanwir-miqbas': dict(id=12877, kind='pages', bare=True),
    'ghayat-amani': dict(id=95562, kind='quotes', named=True, q='('),
    'taqyid-basili': dict(id=95565, kind='quotes', named=True, q='(', start=22),
    'isharat-tufi': dict(id=13550, kind='quotes', named=True, at={1: (29, 'القول في الفاتحة'), 113: (690, 'القول في المعوذتين')}, clean=r'/? ?\[[٠-٩]+ ?(?:[أبل]? ?/ ?)?[أبل]\] ?'),
    'jawahir-badran': dict(id=20643, kind='quotes', named=True),
    'awdah-tafasir': dict(id=36432, kind='pages'),
    'tafsir-maraghi': dict(id=23608, kind='brackets', end='<span data-type="title" id=toc-5580>'),
    'wasit-majma': dict(id=115098, kind='quotes', blocks=True, move=(615, 638, 134)),
    'munir-zuhayli': dict(id=22915, kind='quotes', blocks=True),
    'wasit-zuhayli': dict(id=2305, kind='brackets', start=2),
    'tafsir-ibn-badis': dict(id=9532, kind='quotes', named=True, stop=376, at={12: (303, 'سبيل السعادة'), 16: (308, 'كيف تكون الدعوة'), 5: (317, 'دعوة أهل'), 24: (324, 'الاجتماع العام'),
                             19: (330, 'الود من'), 20: (333, 'حسن التلقي'), 21: (335, 'من وعد الله'), 22: (340, 'دفاع الله'), 23: (343, 'أكل الحلال'),
                             51: (346, 'الفرار إلى'), 113: (356, ''), 114: (369, 'سورة الناس')}),
    'tawfiq-rahman': dict(id=9254, kind='quotes', named=True, at={5: (584, ''), 20: (1277, ''), 47: (2012, '')}),
    'tafsir-khatib': dict(id=23607, kind='brackets'),
    'tafsir-wadih': dict(id=23589, kind='brackets'),
    'tafsir-darwaza': dict(id=23603, kind='brackets'),
    'taysir-qattan': dict(id=29, kind='pages', bare=True, group=True, unpaged=True),
    'asas-hawwa': dict(id=18162, kind='index'),
    'tafsir-sharawi': dict(id=1083, kind='quotes'),
    'bayani-bint-shati': dict(id=1389, kind='quotes', named='any', opening='join'),
    'tafsir-durrah': dict(id=30271, kind='index', end='ترجمة موجزة للشيخ المفسر'),
    'aysar-humad': dict(id=1787, kind='pages', bare=True, unpaged=True),
    'hadaiq-harari': dict(id=17375, kind='quotes', blocks=True),
    'safwat-tafasir': dict(id=8967, kind='pages', bare=True, group=True),
    'muntakhab': dict(id=836, kind='pages', bare=True),
    'sahih-masbur': dict(id=22912, kind='quotes', q='('),
    'tafsir-mamun': dict(id=147666, kind='quotes'),
    'fi-zilal': dict(id=66703, kind='brackets', deep=400),  # ليس في تراث: يُجهَّز ملفاه أولًا بـgolden_raw.py
    'rumuz-kunuz': dict(id=22510, kind='quotes', refs=True, start=134, suras=[3, 4, *range(6, 115)]),  # كسابقه، ومخطوطه من آل عمران ١٣ وليس فيه المائدة
    # كتابان أرسلتهما خزانة المعارف: يُجهَّز ملفاهما أولًا بـkhizana_raw.py
    'istighna-adfuwi': dict(id=1300245, kind='quotes', whole=True, start=33, suras=[1, 2, *range(5, 18), *range(19, 36), *range(37, 115)]),
    'tahrir-ibn-naqib': dict(id=1300248, kind='brackets', start=507),
}

D = '٠١٢٣٤٥٦٧٨٩'
num = lambda t: int(''.join(str(D.index(c)) if c in D else c for c in t))
NUM = r'\(\s*([٠-٩]{1,3})\s*\)'

# ---------------------------------------------------------------- نص المصحف للمطابقة
def skel(t):
    """هيكل الكلمة بلا حركات ولا حروف مدّ ولا همزات، ليتفق الرسم العثماني والإملائي."""
    t = re.sub(r'[^\u0621-\u064a\u0671 ]', '', t)
    return re.sub(r'[ءآأؤإئاوىيٱ]', '', t.replace('ة', 'ه')).split()

AYA = {}
with open(f'{REPO}/data/core/words.tsv', encoding='utf-8') as f:
    head = f.readline().rstrip('\n').split('\t')
    for line in f:
        r = dict(zip(head, line.rstrip('\n').split('\t')))
        s, a, _ = r['key'].split(':')
        AYA.setdefault((int(s), int(a)), []).append(r['text'])
WORDS = {k: [w for x in v for w in skel(x)] for k, v in AYA.items()}
AYA = {k: ''.join(w) for k, w in WORDS.items()}
AYAT = {}
for s, a in AYA:
    AYAT[s] = max(AYAT.get(s, 0), a)
GLOBAL = {k: n for n, k in enumerate(sorted(AYA), 1)}  # رقم الآية في المصحف كله

def fits(quote, s, a, tail=False):
    """هل نص الاقتباس من الآية؟ tail: يُقابل آخر الاقتباس بآخر الآية."""
    if (s, a) not in AYA:
        return False
    q, t = ''.join(skel(quote)), AYA[s, a]
    if not q:
        return len(t) <= 3
    if tail:
        n = min(len(q), len(t), 24)
        q, t = q[-n:], t[-n - 3:]
    elif q in t:
        return True
    m = difflib.SequenceMatcher(None, q, t, autojunk=False)
    return sum(b.size for b in m.get_matching_blocks() if b.size > 1 or len(q) < 4) >= .7 * len(q)

# ---------------------------------------------------------------- الجلب والتنظيف
def vol(p):
    """رقم الجزء («٢ ق ١» جزء ٢)، أو صفر للمقدمات."""
    m = re.match(r'\d+', str(p['vol'])); return int(m[0]) if m else 0

def fetch(url, path):
    if not os.path.exists(path):
        os.makedirs(RAW, exist_ok=True)
        subprocess.run(['curl', '-fsS', '-o', path, url], check=True)
    with open(path, encoding='utf-8') as f:
        return json.load(f)

SPAN = re.compile(r'<span[^>]*>')
def spans(t):
    """العناوين ‹…›، وقد يقطع التعليم الرقم نفسه «(١<span>٤)</span>» فيُضمّ إليه."""
    t = re.sub(r'(?:<span[^>]*>\s*)+', '\u2039', t)
    t = re.sub(r'\s*(?:</span>)+', '\u203a', t)
    t = re.sub(r'\(([٠-٩]*)\u2039([٠-٩]+)\)\u203a', r'(\1\2)', t)
    t = re.sub(r'\u2039\(([٠-٩]+)\u203a([٠-٩]*)\)', r'(\1\2)', t)
    t = re.sub(r'\u2039([٠-٩]+)\)\u203a', r'\1)', t)
    return html.unescape(re.sub(r'<[^>]+>', '', t))

def body(raw, kind):
    """متن الصفحة بلا حواشي المحقق ولا أرقام إحالاتها."""
    parts = re.split(r'\n?_{4,}\n?', raw, maxsplit=1)
    t = spans(parts[0])
    if kind in ('toc', 'dash', 'brackets', 'index'): t = re.sub(r'\s?«[٠-٩]{1,2}»', '', t)
    if kind == 'dash': t = re.sub(r'\s?\[[٠-٩]+\s*[أب]?\]', '', t)  # أرقام لوحات المخطوط
    if kind == 'quotes':
        t = re.sub(r'\s?\(\s*[٠-٩]+\s*/\s*[أب]\s*\)', '', t)  # أرقام لوحات المخطوط
        t = re.sub(r'[؛،]\)?﴾', '﴾', t).replace('﴿(', '﴿').replace(')﴾', '﴾') if '﴿(' in t or '؛﴾' in t or '؛)﴾' in t else t
        t = re.sub(r'\s?\(\^[٠-٩]+\)', '', t)
        t = re.sub(r'\s*\u2039\s*([٠-٩]+)\s*\u203a\s*-', r'\n\1 -', t)  # رقم الآية في أثناء السطر عند الثعلبي
        t = re.sub(r'\s(?=[٠-٩]+ (?:- )?(?:و?قوله|ثم قال|وقال|قال|من ذلك قول) ?)', '\n', t)
        t = re.sub(r'﴿\s+', '﴿', t)
    if kind == 'numbers': t = re.sub(r'\s+(\u2039\([٠-٩]+\)\u203a)', r' \1', t)  # رقم الآية وحده في سطر
    if kind == 'inline':
        t = re.sub(r'\s?«[٠-٩]{1,2}»', '', t)
        t = re.sub(r'\s?\[[٠-٩]+\s*/\s*[^\]\s]{1,2}\]', '', t)  # أرقام لوحات المخطوط
    elif len(parts) > 1:
        notes = set(re.findall(r'^\s*\(([٠-٩]{1,2})\)', parts[1], re.M))
        def drop(m):
            # رقم الآية يسبقه نص الآية؛ يُحسم ذلك بعد التقسيم، فهنا تُعلَّم الإحالة المحتملة فقط
            return f'\u2045{m.group(1)}\u2046' if m.group(1) in notes else m.group(0)
        t = re.sub(r'(?<!\u2039)\(([٠-٩]{1,2})\)(?!\u203a' + (')' if kind == 'quotes' else r'|\s*:)'), drop, t)
    return t.strip()

def marks(t, s, report, refs=False):
    """يحذف إحالات الحواشي المعلَّمة، ويُبقي منها ما كان رقم آية يسبقه نصها."""
    def f(m):
        a, line = num(m.group(1)), t[:m.start()]
        if refs:  # رقم الآية عنده داخل القوسين ﴿ ﴾، وما خارجهما إحالة
            if line.rfind('﴿') > line.rfind('﴾') and fits(re.split(r'[()\u2045\u2046﴿]', line)[-1][-80:], s, a, tail=True): return f'({m.group(1)})'
            report['حواش'] += 1
            return ''
        if line.count('(') > line.count(')') or fits(re.split(r'[()\u2045\u2046]', t[:m.start()])[-1][-80:], s, a, tail=True):
            return f'({m.group(1)})'
        report['حواش'] += 1
        return ''
    t = re.sub(r'\u2045([٠-٩]+)\u2046', f, t)
    if refs:
        # إحالات سقطت حاشيتها من النسخة أو اختل قوسها: رقم يتلوه فاصل، خارج ﴿ ﴾ وليس عقب ﴾
        def g(m):
            l = t[:m.start()]
            if l.rfind('﴿') > l.rfind('﴾') or l.rstrip().endswith('﴾'): return m[0]
            report['حواش'] += 1
            return ''
        t = re.sub(r'\s?\([٠-٩]{1,2}[)»](?=\s*(?:[،.:؛]|$))', g, t)
    return t

END = re.compile(r'[.:؟!*»)\]\u203a﴾](?:\s*)$')
def lines_of(pages, kind):
    """أسطر الكتاب مع صفحة كل سطر [(نص، ف، ص الأولى، ص الأخيرة)]؛ والفقرة المقطوعة بين صفحتين تُوصل."""
    out = []
    for i, t in pages:
        for k, l in enumerate(t.split('\n')):
            l = re.sub(r'[ \t\u200f\u200e]+', ' ', l).strip()
            if not l:
                out.append(['', i, i]); continue
            prev = out[-1] if out and out[-1][0] else None
            # نسخة الزجاج تقطع الأسطر كما في المطبوع، فتُوصل؛ وغيرها يُوصل عند حدّ الصفحة وحده
            wrap = kind == 'numbers' and k and prev and len(re.sub(r'[\u064b-\u0652\u0670]', '', prev[0].split('\n')[-1])) > 38
            page = k == 0
            if prev and '\u2042' not in l[:1] + prev[0][:1] and (page or wrap) and not END.search(prev[0]) and not l.startswith('\u2039') and '. . .' not in l and '. . .' not in prev[0][-60:] \
               and not re.match(r'(و?قوله|\* \*|[٠-٩]+ (- )?(و?قوله|ثم قال|وقال|قال|من ذلك قول))', l):
                prev[0] += (' ' if not wrap else '\u2028') + l; prev[2] = i
            else:
                out.append([l, i, i])
    for r in out:
        r[0] = r[0].replace('\u2028', ' ')
    return [r for r in out if r[0]]

# ---------------------------------------------------------------- التقسيم
# عناوين مقاطع أخطأ رقمها في النسخة، صُححت بما في صدر المقطع نفسه من نص الآيات {(السورة، أول العنوان): (من، إلى)}
# (أو بما بلغه كلام المؤلف قبل العنوان التالي)
FIX = {'ibn-abi-hatim': {(37, 166): (164, 166)}, 'lubab-khazin': {(2, 102): (101, 102), (6, 135): (135, 137), (7, 195): (195, 199), (22, 48): (48, 53), (25, 65): (65, 70),
       (56, 93): (93, 96), (91, 9): (9, 15), (96, 2): (2, 8)}, 'fi-zilal': {(50, 1): (1, 45)}}
BR = re.compile(r'\u2039\s*\[سورة ([^(\]]+)\(([٠-٩]+)\)\s*:\s*(?:آية|الآيات|الآية)\s*([٠-٩]+)(?:\s*(?:الى|إلى|الي)\s*([٠-٩]+))?\s*\]?\s*\u203a')
SURA = re.compile(r'\u2039\s*\(?\s*(?:ومن |من )?س[\u064b-\u0652]*و[\u064b-\u0652]*ر[\u064b-\u0652]*[ةه]')

def place(raw, heads, rep, page):
    """يضع عناوين الفهرس في مواضعها من الصفحة: حيث تتابع أول كلمات الآية، وأول السطر أولى من أثنائه."""
    cut = re.search(r'\n?_{4,}', raw); end = cut.start() if cut else len(raw)
    toks = [(m.start(), ''.join(skel(m[0]))) for m in re.finditer(r'[^\s<>]+(?![^<>]*>)', raw[:end])]
    toks = [t for t in toks if t[1]]
    lo, out = 0, []
    for s, a, title in heads:
        # علامة الموضع في النسخة نفسها، أو رقم الآية في أول السطر
        z = re.search(rf'<span id="?aya-{GLOBAL.get((s, a), 0)}"?>', raw[lo:end]) or re.search(r'^(?:<[^>]+>)*' + str(a).translate(str.maketrans('0123456789', D)) + r'\s+(?=\D)', raw[lo:end], re.M)
        if z: out.append((lo + z.start(), title)); lo += z.start() + 1; continue
        W, top, p = WORDS.get((s, a), []), 0, None
        for k, (o, w) in enumerate(toks):
            if o < lo or not W: continue
            nx = toks[k + 1][1] if k + 1 < len(toks) else ''
            if w == W[0] or w[1:] == W[0] and w[0] == 'ف' or W[0][1:] == w and W[0][0] == 'ف': g, k1 = 1, k + 1
            elif len(W) > 1 and w == W[0] + W[1]: g, k1 = 2, k + 1  # يا أيها
            elif w + nx == W[0] and nx: g, k1 = 1, k + 2
            elif len(W) > 2 and len(W[1]) > 1 and w == W[1]: g, k1 = 2, k + 1  # سقطت الأولى أو خالف رسمها
            else: continue
            gap = 0; score = float(g) - .8 * (w == W[1] if len(W) > 1 else 0)
            for _, v in toks[k1:k1 + 60]:
                if g >= len(W) or g >= 8: break
                if v == W[g]: g += 1; score += 1 / (1 + gap * .15); gap = 0
                elif g + 1 < len(W) and v == W[g] + W[g + 1]: g += 2; score += 1; gap = 0
                else: gap += 1
            line = not re.sub(r'<[^>]+>', '', raw[raw.rfind('\n', 0, o) + 1:o]).strip(' ()[]{}﴿"«.-٠١٢٣٤٥٦٧٨٩')
            score += 1.5 * line
            if score > top + .01: top, p = score, o
        need = 2 if len(W) > 1 else 1
        if p is None or top < need: rep['لم يُعيَّن أوله'] = rep.get('لم يُعيَّن أوله', 0) + 1; print('   لم يعيَّن', page, title); continue
        b = raw.rfind('\n', 0, p) + 1
        # السطر الذي يبدأ بتمهيد قصير للآية يُنقل كله معها
        if b >= lo and p - b < 90 and (b or p < 12): p = b
        out.append((p, title)); lo = p + 1
    for p, title in reversed(out): raw = f'{raw[:p]}\n<span>{title}</span>\n{raw[p:]}'
    return raw

def split_brackets(rows, rep, slug, trim=False):
    segs, cur, pre, skip = [], None, [], False
    for l, i, j in rows:
        m = BR.search(l)
        if m:
            s, a = num(m[2]), num(m[3]); b = num(m[4]) if m[4] else a
            if a > b and (s, a) not in FIX.get(slug, {}): a, b = b, a  # «الآيات ٧ إلى ١»
            if not 1 <= a <= b <= AYAT[s] or (s, a) in FIX.get(slug, {}): rep['عناوين مصححة'] += 1; print('   عنوان', l, i); a, b = FIX[slug][s, a]
            if cur and cur[3] and re.fullmatch('قوله جل ذكره:?', FULL.sub('', cur[3][-1][0]).strip()): cur[3].pop()  # تمهيد القشيري لنص الآية التالية، ونصها بعده
            cur = [s, a, b, pre]; pre = []; segs.append(cur); skip = False
            l = (l[:m.start()] + l[m.end():]).strip()
            if not l: continue
        elif re.match(r'\u2039\s*\[?(الفهرس|الفهارس|مراجع التحقيق|المجلد|الجزء|تم الجزء|فهرس)', l):
            skip = True
        elif SURA.match(l) and (not skip or re.match(r'\u2039\s*\(', l)) or 'تتمة سورة' in l:
            # عنوان السورة؛ وما قبل أول سورة مقدمة الكتاب، فلا تُنسب إلى الفاتحة
            skip = False
            if 'تتمة' not in l: cur = None; pre = []
            continue
        if skip: rep['فهارس'] += 1; continue
        (cur[3] if cur else pre).append([l, i, j])
    if trim:  # في الفهرس عنوان لمجموع آيات ثم عنوان لكل منها: لكلٍّ ما بعد عنوانه
        for x, y in zip(segs, segs[1:]):
            if x[0] == y[0] and x[1] < y[1] <= x[2]: x[2] = y[1] - 1
    return segs

LEAD = re.compile(r'(?:(?:ثم|ثُمَّ|وأما|ومنه|وفى|وفي) )?و?ق[\u064b-\u0652]*(?:ا[\u064b-\u0652]*ل|و[\u064b-\u0652]*ل[\u064b-\u0652]*ه)[^:.(«\[]{0,16}(?:[:.]\s*|(?=[(«]))')
MARK = r'[(\[]\s*([٠-٩]{1,3})\s*[)\]]'

def locate(q, s, near, lo=1):
    """الآية التي ورد فيها الاقتباس بلفظه: أقربها إلى الرقم المذكور، أو الوحيدة في ما بعد lo إن لم يُذكر رقم."""
    q = ''.join(skel(q))
    if len(q) < 6: return 0
    hit = [a for a in range(lo, AYAT[s] + 1) if q in AYA[s, a]]
    if near: return min(hit, key=lambda a: abs(a - near), default=0)
    return hit[0] if len(hit) == 1 or hit and hit[0] == lo else 0

def split_marked(rows, kind, starts, rep, bad):
    """starts: {رقم السطر: السورة}. العلامة تُقبل إن وافق ما قبلها نص الآية."""
    segs, s, cur, pre, skip = [], 0, None, [], False
    for n, (l, i, j) in enumerate(rows):
        if n in starts:
            s = starts[n]; cur = None; pre = []; skip = False
            l = re.sub(r'^\u2039[^\u203a]*\u203a\s*', '', l)  # قد يتصل أول الكلام بعنوان السورة
            if not LEAD.match(l): continue
        if re.match(r'\u2039\s*\[?(فهرس|الجزء)', l): skip = 'فهرس' in l; continue
        if skip or not s: continue
        at = None
        if kind == 'numbers':
            found = []
            for m in re.finditer(r'\u2039\s*' + NUM + r'\s*\u203a|' + NUM, l):
                if not m[1] and not found: continue
                a = num(m[1] or m[2])
                q = re.split(NUM, re.sub(r'[\u2039\u203a]', '', l[:m.start()]))[-1].rsplit('(', 1)[-1]
                if fits(q, s, a, tail=True) or fits(q, s, a): found.append(a)
                elif m[1]: bad.append((s, a, i, q[-70:]))
            if found: at = (found[0], found[-1] if 0 <= found[-1] - found[0] <= 12 else found[0])
        else:
            lead = LEAD.match(l)
            if lead:
                r = l[lead.end():]; m = re.search(MARK, r)
                quoted = re.match(r'[(«]([^()«»]+)[)»]', r)
                if m and len(r[:m.start()]) < 700 and fits(r[:m.start()], s, num(m[1])): at = (num(m[1]),) * 2
                else:
                    a = locate(r[:m.start()], s, num(m[1])) if m and len(r[:m.start()]) < 300 else 0
                    if a: rep['رقم مصحح'] += 1
                    elif quoted:
                        a = locate(quoted[1], s, 0, cur[2] if cur else 1)
                        if a and (not cur or a > cur[2]): rep['بلا رقم'] += 1
                        else: a = 0
                    elif m: bad.append((s, num(m[1]), i, r[:m.start()][-70:]))
                    if a: at = (a, a)
        if at:
            cur = [s, *at, pre]; pre = []; segs.append(cur)
        (cur[3] if cur else pre).append([l, i, j])
        if cur is None and s == 1 and 'بِسْمِ' in l and kind == 'numbers' or cur is None and s == 1 and 'بسم الله' in l:
            cur = [1, 1, 1, pre]; pre = []; segs.append(cur)
    return segs

# ---------------------------------------------------------------- التقسيم بمقابلة الاقتباس (quotes)
with open(f'{REPO}/packages/mushaf/data/surahs.json', encoding='utf-8') as f:
    NAMES = json.load(f)
NAMES = [''.join(skel(n)) for n in (NAMES if isinstance(NAMES[0], str) else [x.get('name') or x.get('n') for x in NAMES])]
FULL = re.compile(r'[\u064b-\u0652\u0670]')

def sura_heads(H, start=1):
    """رؤوس السور من الفهرس {رقم العنوان: السورة، أو صفر لما بعد آخر الكتاب}. رقمها من العنوان أو من اسمها أو من ترتيبها."""
    out, s = {}, 0
    top = min(h['level'] for h in H if h['page'] >= start and 'سورة' in h['title'] or h['title'] in ('البقرة', '\u202bالبقرة') and h['page'] >= start)
    for k, h in enumerate(H):
        if h['page'] < start: continue
        t = re.sub(r'\s*بسم الله.*', '', FULL.sub('', h['title'])).strip().replace('حم عسق', 'سورة الشورى')
        if h['level'] != top and not (h['level'] == top + 1 and s and re.fullmatch('سورة ' + '[^ ]+', t) and NAMES[min(s, 113)] in ''.join(skel(t[5:]))) or '[سورة' in t and 'فاتحة' not in t: continue
        m = re.match(r'\(?([٠-٩]+)\)?\s*-?\s*سورة', t); q = ''.join(skel(t.replace('سورة', '').replace('تفسير', '')))
        if m: n = num(m[1])
        elif s == 0:
            if 'فاتحة' not in t.replace('الفاتحة', 'فاتحة') and t != 'سورة أم القرآن' or 'تفسير القرآن' in t: continue
            n = 1
        elif q and NAMES[s - 1] in q and re.match('(تفسير )?سورة', t): n = s
        else: n = next((c for c in range(s + 1, min(s + 4, 115)) if NAMES[c - 1] and NAMES[c - 1] in q), 0)
        if not n and s < 114 and re.match(r'(تفسير )?سورة|تفسير', t): n = s + 1  # اسم آخر للسورة
        if not n and s > 100: out[k] = 0; break
        if n: out[k] = s = n
    return out

ALIAS = {'أم القرآن': 1, 'القيمة': 98, 'عم': 78, 'براءة': 9, 'سبحان': 17, 'بني إسرائيل': 17, 'كهيعص': 19, 'المؤمنين': 23, 'الملائكة': 35, 'المؤمن': 40, 'حم السجدة': 41, 'حم عسق': 42, 'النساء القصرى': 65,
         'تبارك': 67, 'نون': 68, 'سأل سائل': 70, 'عم يتساءلون': 78, 'ألم نشرح': 94, 'لم يكن': 98, 'تبت': 111, 'السجدة': 32, 'الإنسان': 76, 'الدهر': 76, 'عسق': 42,
         'إنا فتحنا': 48, 'قاف': 50, 'ن': 68, 'الزلزال': 99, 'أريت': 107, 'أرأيت': 107, 'قل يا أيها الكافرون': 109, 'أبي لهب': 111,
         'اقتربت': 54, 'ويل للمطففين': 83, 'إذا الشمس كورت': 81, 'إذا السماء انشقت': 84, 'سبح': 87, 'الم تنزيل السجدة': 32, 'اقرأ': 96, 'ألم تر': 105, 'لإيلاف': 106}

def named_heads(H, start=1, loose=False):
    """رؤوس السور بأسمائها وحدها، لكتاب لا يستوعب السور؛ والترتيب صاعد، وما لا يُعرف اسمه يُترك ويُذكر."""
    out, s, top = {}, 0, min(h['level'] for h in H if h['page'] >= start and 'سورة' in h['title'])
    for k, h in enumerate(H):
        if h['page'] < start or h['level'] != top: continue
        t = re.sub(r'\s*بسم الله.*', '', FULL.sub('', h['title'])).strip(' ()[]')
        q = skel(re.sub(r'^(?:حم|طس|طسم) (?=ال(?!سجدة))|^الم (?=السجدة)', '', re.sub(r'^.*?سورة\s*', '', t)))
        q = {''.join(q[:x]) for x in range(1, len(q) + 1)}  # بالكلمة التامة، فلا تُحمل «الفاتحة» على «الفتح»
        c = [(len(n), -i, i) for n, i in [(n, i) for i, n in enumerate(NAMES, 1)] + [(''.join(skel(a)), i) for a, i in ALIAS.items()] if (i > s or loose) and n and n in q and (len(n) > 1 or len(q) == 1)]
        if c: s = out[k] = max(c)[2]
        elif 'سورة' in t: print('   عنوان لم يُعرف', t, h['page'])
        elif s and re.search('فهرس|فهارس|خاتمة|مصادر|مراجع', t): out[k] = 0
    return out

HON = r'(?:[\s:،\-–]|ﷻ|﷿|تعالى|سبحانه|جل|عز|وجل|وعز|وعلا|ذكره|ثناؤه|اسمه|الله|تبارك|وتعالى)*'
OPEN = re.compile(r'^[\s*]*(?:\(?[٠-٩]+(?:\s*[-،]\s*[٠-٩]+)?\)?\s*[-–]?\s*)?(?:(?:ثم|وأما|أما|فأما|فصل|فصل في)\s+)?(?:[وف]?(?:قوله|قال|يقول|قول الله|قوله)' + HON + r'(?:في [^\s]+ [^\s]+)?' + HON + r')?[«"]?$')
ASIDE = re.compile(r'(?:ك|مثل |نحو |في |من |ومنه |ونظيره |نظيره |نظيرها |بدليل |دليله |ودليله |عند |معنى |تفسير |ل|ب)(?:قوله|قال)' + HON + '$')
SHORT = 60
SKEL = {s: ''.join(AYA[s, a] for a in range(1, AYAT[s] + 1)) for s in AYAT}

def quotes_of(row, q, s):
    """اقتباسات السطر [(أول، آخر، نص، رقم مذكور، سورة مذكورة)]."""
    out = []
    if '﴿' in q or not q:
        for m in re.finditer(r'﴿((?:[^﴿﴾]|﴿[٠-٩]+﴾)*)﴾', row):
            out.append([m.start(), m.end(), m[1]])
    if '«' in q:
        for m in re.finditer(r'(?:^|\s)[وف]?قوله[^«»﴿]{0,12}(?:«([^«»]+)»|»\s*([^«»]+?)\s*«)', row): out.append([m.start(1 if m[1] else 2) - 1, m.end(), m[1] or m[2]])
    if '(' in q:
        for m in re.finditer(r'\(((?:[^()]|\([٠-٩]+\))*)(?:\)|$)', row):
            if not re.fullmatch(r'[\s٠-٩]*', m[1]) and not re.search(r'[٠-٩]+\s*:\s*[٠-٩]+', m[1]): out.append([m.start(), m.end(), m[1]])
    bare = None
    if q == 'n':
        m = re.match(r'(?:[٠-٩]+\s*-?\s*)?(?:ثم |وأما |من ذلك )?[وف]?(?:قوله|قال|قول الله)(?:\s+(?:تعالى|جل وعز|جل ذكره|سبحانه|عز وجل|جل وعلا))?\s*', row)
        if m:
            c = re.match(r'\(([^()]+)\)', row[m.end():])
            if c: out.append([m.end(), m.end() + c.end(), c[1]])
            else: bare = m.end()
    if 'b' in q and not (out and out[0][0] < 4): bare = re.match(r'(?:\[[٠-٩]+\]\s*)?', row).end()
    if bare is not None:
        w, x, S = '', bare, SKEL[s]
        for k in re.finditer(r'\S+', row[bare:bare + 6000]):
            z = w + ''.join(skel(k[0]))
            if z not in S and len(z) > 4: break
            w, x = z, bare + k.end()
        n = re.match(r'[\s(]*(?:آية|اية)\s*([٠-٩]+)', row[x:x + 20]) or (re.search(r'(?:آية|اية)\s*([٠-٩]+)', row[x:x + 400]) if q == 'n' else None)
        far = re.match(r'\s*\[([٠-٩]+)\s*:', row[x:x + 12])
        if len(w) >= (12 if 'b' in q else 5) and not (far and num(far[1]) != s): out.append([bare, x, row[bare:x], num(n[1]) if n else None, None])
    r = []
    for o in sorted(out):
        if len(o) == 3:
            c = re.match(r'\s*(?:الآية)?\s*[\[(]\s*(?:سورة )?([^\]):،٠-٩]+?)\s*[:،]\s*([٠-٩]+)', row[o[1]:o[1] + 40])
            o += [num(c[2]), ''.join(skel(c[1]))] if c else [None, None]
        r.append(o)
    return r

def hits(q, s, n, S, at, flow=False):
    """مواضع الاقتباس في السورة: مجموعة (أول آية، آخر آية)، وطول ما وافق."""
    parts = [x for x in re.split(r'\.\s*\.|…|إلى قوله|الى قوله', re.sub(r'[\[\]٠-٩﴿﴾()]', ' ', q))]
    f = [''.join(skel(x)) for x in parts]; f = [x for x in f if x]
    if not f: return set(), 0
    w = f[0]
    if len(w) < 5 and n and w in AYA.get((s, n), ''): return {(n, n)}, 5
    if len(w) < 5: return {(a, a) for a in range(1, AYAT[s] + 1) if AYA[s, a] == w or flow and len(w) == 4 and AYA[s, a].startswith(w)}, len(w)
    for cut in dict.fromkeys((len(w), 40, 24, 14, 9)):
        if cut > len(w): continue
        p, res = -1, set()
        while (p := S.find(w[:cut], p + 1)) >= 0: res.add((at[p], at[min(p + (len(w) if cut == len(w) else cut), len(at)) - 1]))
        if res: break
    if cut < len(w) and not res: return set(), 0
    if cut < len(w):  # آخره من أواخر كلماته
        e = {S.find(w[-k:]) + k - 1 for k in (14, 9) if S.count(w[-k:]) == 1}
        res = {(a, next((at[x] for x in e if a <= at[x] <= a + 30), b)) for a, b in res}
    if len(f) > 1 and len(f[-1]) >= 5 and S.count(f[-1]) == 1:
        z = at[S.find(f[-1]) + len(f[-1]) - 1]; res = {(a, max(b, z) if z - a < 30 else b) for a, b in res}
    if n and any(a <= n <= b for a, b in res): res = {(a, b) for a, b in res if a <= n <= b}
    return res, min(len(w), SHORT) * (cut if cut < len(w) else len(w)) // len(w)

def split_quotes(rows, starts, rep, c):
    """لكل سورة: أثقل سلسلة من الاقتباسات لا ترجع إلى آية سابقة، فيسقط ما استُشهد به استطرادًا؛
    ويبدأ المقطع بأول اقتباس في صدر السطر (أو في أثنائه إن كان الكلام متصلًا) من آية لم يبلغها الكلام."""
    segs, flow = [], c.get('flow')
    marks_ = sorted(starts) + [len(rows)]
    for n0, n1 in zip(marks_, marks_[1:]):
        s = starts[n0]
        if not s: continue
        S = SKEL[s]; at = [a for a in range(1, AYAT[s] + 1) for _ in AYA[s, a]]
        R, C = rows[n0:n1], []
        R = [r for r in R if not SURA.match(r[0]) or len(r[0]) > 90]
        for k, (l, i, j) in enumerate(R):
            plain = re.sub(r'[\u2039\u203a]', ' ', l)
            for o, e, q, n, sn in quotes_of(plain, c.get('q', ''), s):
                if sn and sn not in NAMES[s - 1] and NAMES[s - 1] not in sn: rep['من سور أخرى'] += 1; continue
                pre = FULL.sub('', plain[:o]); lead = bool(OPEN.match(pre)) or c.get('q') == 'n' or 'b' in c.get('q', '') and not pre.strip('[] ٠١٢٣٤٥٦٧٨٩')
                nl = re.match(r'\s*([٠-٩]+) - ', plain) if not lead and c.get('refs') else None  # «١٨٥ - ثم بين أيام الصيام فقال: ﴿…﴾»
                if nl and '﴿' not in plain[:o] and num(nl[1]) in hits(q, s, num(nl[1]), S, at, flow)[0]: lead = True
                if c.get('each') and '﴿' not in plain[:o]: lead = True  # كل رواية مستقلة، وأول ما فيها من القرآن موضعها
                if not lead and ASIDE.search(pre[-60:]): continue
                m = re.match(r'[\s*]*\(?([٠-٩]+)', pre) if lead and c.get('q') != 'n' else None
                h, w = hits(q, s, num(m[1]) if m else n, S, at, flow)
                if h: C.append((k, o, e, h, w * (3 if lead else 1), lead, q))
                elif lead: rep['اقتباس لم يوجد'] += 1
        # السلسلة: best[a] أثقل سلسلة آخرها لا يجاوز a
        N = AYAT[s]; best, who, back = [0] * (N + 1), [None] * (N + 1), []
        for x, (k, o, e, h, w, lead, _) in enumerate(C):
            new = []
            for a, b in sorted(h):
                p = max(range(a + 1), key=lambda y: (best[y], -y))
                new.append((a, best[p] + w, who[p], b))
            for a, v, pr, b in new:
                if v > best[a]: back.append((x, a, b, pr)); best[a] = v; who[a] = len(back) - 1
        def first(x, a, k, o):
            """أول ما نُقل من الآية قبل الاقتباس المختار: كلمات قصيرة متصلة به لا تكفي وحدها لتعيينها."""
            w = ''.join(skel(C[x][6])); p = AYA[s, a].find(w[:14]); best = (k, o)
            if p <= 0: return best
            Q = [(k, y) for y in quotes_of(R[k][0], c.get('q', ''), s) if y[0] < o]
            if k: Q = [(k - 1, y) for y in quotes_of(R[k - 1][0], c.get('q', ''), s)] + Q
            for kk, y in reversed(Q):
                v = ''.join(skel(y[2])); f = AYA[s, a].rfind(v, 0, p) if v else -1
                if f < 0 or p - f - len(v) > 5 or (kk, y[0]) in used: break
                best, p = (kk, y[0]), f
                if p == 0: break
            return best
        def head(l, o):
            """بدء التمهيد للآية في أثناء السطر: عند رقمها، أو بعد آخر جملة إن كان في السطر بقية ما قبلها، وإلا فأوله."""
            pre = re.sub(r'[\u2039\u203a]', ' ', l)[:o]
            m = list(re.finditer(r'\(?[٠-٩]+(?: - [٠-٩]+)?\)? - ', pre)) or '﴾' in pre and list(re.finditer(r'(?:﴾(?:\s*\[[^\]]*\])?|[.؟])\s+(?=\S)', pre))
            return (m[-1].start() if pre[m[-1].start()] in '(٠١٢٣٤٥٦٧٨٩' else m[-1].end()) if m else 0
        chain, z = [], who[max(range(N + 1), key=lambda y: best[y])]
        while z is not None: x, a, b, z = back[z]; chain.append((x, a, b))
        rep['استطراد'] += len(C) - len(chain)
        soft = {}; cut = {}; cur = None; used = {C[x][:2] for x, _, _ in chain}
        for x, a, b in reversed(chain):
            k, o, e, _, _, lead, _ = C[x]
            if cur is None or (lead or flow) and a > (group if c.get('whole') else cur[0]):
                # نص عدة آيات ثم الكلام على كل منها: يبدأ لكل آية مقطعها، وما لم يُفرد منها يبقى مع آخر ما قبله
                end = max(b, cur[1]) if cur else b
                if cur: cur[1] = min(cur[1], a - 1)
                if flow: k, o = first(x, a, k, o)
                elif lead: k, o = (k, 0) if re.match(r'[\s\u2039(]*[٠-٩]+[^\n﴿]{0,12} - ', R[k][0]) and c['id'] in (18686, 2063) else soft.get(a, (k, 0))  # المرقّم يبدأ من رقمه
                base = end; at0 = k; soft = {}
                cur = [a, end]; cut.setdefault(k, []).append((o, cur))
                if c.get('whole'): group = max([b] + [n for n in map(num, re.findall(r'[٠-٩]+', C[x][6])) if a <= n <= min(N, a + 40)])
            elif lead: cur[1] = base = max(cur[1], b)
            # صدر الآية التالية في تمهيد لها (كوجه النظم) قبل أن يُفرد شيء منها في صدر سطر: يبدأ مقطعها من ذلك التمهيد
            elif not flow and a == base + 1 and k > at0 and a not in soft and 0 <= AYA[s, a].find(''.join(skel(C[x][6]))[:14]) < 14: soft[a] = k, head(R[k][0], o); cur[1] = max(cur[1], b)
            elif a <= cur[1] + 1: cur[1] = max(cur[1], b)
        cur, pre = None, []
        for k, (l, i, j) in enumerate(R):
            p = 0
            for o, v in sorted(cut.get(k, []), key=lambda y: (y[0], y[1])):
                if o:  # أول الجملة التي فيها الاقتباس إن قرب
                    d = max(l.rfind(x, p, o) + 1 for x in ('. ', '؟ ', '﴾ ')); o = d if d > p and o - d < 60 and '﴾' not in l[d:o] and re.search('ق[وا]ل', FULL.sub('', l[d:o])) else o
                    if l[p:o].strip(): (cur[3] if cur else pre).append([l[p:o].strip(), i, j])
                cur = [s, v[0], v[1], pre]; pre = []; segs.append(cur); p = o
            if l[p:].strip(): (cur[3] if cur else pre).append([l[p:].strip(), i, j])
        if cur is None and sum(len(y[0]) for y in pre) > 60: segs.append([s, 1, AYAT[s], pre]); continue  # سورة لم تُميَّز آياتها: كلامها كله لها كلها
        if c.get('opening'):  # كلام في أول السورة لم تُميَّز فيه الآيات: يُسند إلى مداه لا إلى أول آية مُيِّزت بعده
            f = next((k for k, g in enumerate(segs) if g[0] == s), None)
            if f is not None and c['opening'] == 'join': segs[f][1] = 1  # أول ما مُيِّز يشمل الكلام على ما قبله
            elif f is not None and segs[f][1] > 1:
                g = segs[f]; n = next((n for n, y in enumerate(g[3]) if '(' in y[0]), 0)
                if sum(len(y[0]) for y in g[3][:n]) > 1000: segs.insert(f, [s, 1, g[1] - 1, g[3][:n]]); g[3] = g[3][n:]
        if cur is None: print('   سورة بلا اقتباس', s, len(R))
        if c.get('whole'):  # آيات نقلها المؤلف في أثناء مقطع ولم يبدأ بها سطرًا: تُضم إلى ذلك المقطع
            G = [g for g in segs if g[0] == s]
            for g, n in zip(G, G[1:] + [[s, AYAT[s] + 1]]):
                Q = [''.join(skel(q)) for l in g[3] for q in re.findall('﴿([^﴿﴾]*)﴾', l[0])]
                said = lambda a: any(len(q) >= 5 and (q in AYA[s, a] or AYA[s, a] in q) or q == AYA[s, a] for q in Q)
                while g[2] + 1 < n[1] and any(said(a) for a in range(g[2] + 1, min(n[1], g[2] + 4))): g[2] += 1
                if g is G[0]:
                    while g[1] > 1 and any(said(a) for a in range(max(1, g[1] - 3), g[1])): g[1] -= 1
    return segs

def split_dash(rows, starts, rep, bad, mark=None):
    """تفسير مقاتل: رقم الآية بعد تمامها، وقد يتلوه تمام الكلام عليها؛ فتبدأ التالية من أول نصها."""
    segs = []; marks_ = sorted(starts) + [len(rows)]
    for n0, n1 in zip(marks_, marks_[1:]):
        s = starts[n0]
        if not s: continue
        R = rows[n0:n1]
        # ما قبل الكلام: نص السورة كاملًا بأرقامه، وهو نص المصحف لا كلام المؤلف
        first = next((k for k, r in enumerate(R) if re.search(r'-\s*[٠-٩]+\s*-', r[0])), len(R))
        z = -1 if mark else max((k for k, r in enumerate(R[:first]) if re.search(r'\(' + str(AYAT[s]).translate(str.maketrans('0123456789', D)) + r'\)', r[0])), default=-1)
        rep['سور حُذف نصها'] = rep.get('سور حُذف نصها', 0) + (z >= 0)
        R = R[z + 1:]
        T, pos = '', []
        for l, i, j in R: pos.append((len(T), i, j)); T += re.sub(r'[\u2039\u203a]', '', l) + '\n'
        ms, last = [], 0
        for m in re.finditer(mark or r'-\s*([٠-٩]+)(?:\s*[:،-]\s*([٠-٩]+))?\s*-', T):
            a = num(m[2] or m[1])
            if last < a <= min(AYAT[s], last + 12): ms.append((m.start(), m.end(), a)); last = a
            else: bad.append((s, a, '-', T[max(0, m.start() - 60):m.start()]))
        cuts = [(0, 1)]
        for (b0, e0, a), (b1, e1, a1) in zip(ms, ms[1:]):
            x = T[e0:b1]; toks = [(w.start(), ''.join(skel(w[0]))) for w in re.finditer(r'\S+', x)]; toks = [w for w in toks if w[1]]
            # أول الآية التالية: أول كلماتها حيث تتابع بعدها أكثر كلمات الآية، ويتخللها كلام المؤلف
            p, top, W = None, 0, WORDS[s, a + 1]
            for t0 in range(len(toks)):
                g = 0
                for q, (_, w) in enumerate(toks[t0:]):
                    if g < len(W) and w == W[g]: g += 1
                    elif q == 0:
                        # قد تُكتب الكلمتان الأوليان موصولتين (يا أيها) أو يختلف الرسم
                        if len(W) > 1 and (w == W[0] + W[1] or w + toks[min(t0 + 1, len(toks) - 1)][1] == W[0]): g = 1
                        else: break
                if g >= top and g: p, top = toks[t0][0], g
            if p is None: rep['أول آية لم يُعيَّن'] = rep.get('أول آية لم يُعيَّن', 0) + 1; p = 0
            cuts.append((e0 + p, a + 1))
        end = ms[-1][2] if ms else AYAT[s]
        if end < AYAT[s]: rep['آيات بلا رقم في آخر السورة'] = rep.get('آيات بلا رقم في آخر السورة', 0) + 1
        for (p, a), (p1, a1) in zip(cuts, cuts[1:] + [(len(T), end + 1)]):
            ls = []
            for k, (q, i, j) in enumerate(pos):
                r = pos[k + 1][0] if k + 1 < len(pos) else len(T)
                x = T[max(p, q):min(p1, r)].strip()
                if x: ls.append([x, i, j])
            if ls: segs.append([s, a, a1 - 1, ls])
    return segs

def split_blocks(rows, starts, rep):
    """كتاب ينقل نص مقطع من الآيات مرقَّمًا ثم يتكلم عليه في أبواب (المفردات، التفسير، الأحكام): المقطع كله وحدة واحدة."""
    segs = []; marks_ = sorted(starts) + [len(rows)]
    for n0, n1 in zip(marks_, marks_[1:]):
        s = starts[n0]
        if not s: continue
        last, cur, pre, said = 0, None, [], 0
        for l, i, j in rows[n0:n1]:
            hit = None
            for m in re.finditer(r'﴿((?:[^﴿﴾]|﴿[٠-٩]+﴾)*)﴾', l):
                if l[:m.start()].count(' ') > 12 and not hit: break
                x = ''.join(skel(re.sub(r'[(﴿][٠-٩]+[)﴾]', '', m[1]))); ns = [num(v) for v in re.findall(r'[(﴿]([٠-٩]+)[)﴾]', m[1])]
                e = hit[1] if hit else last
                a = next((a for a in range(e + 1, min(e + 30, AYAT[s]) + 1) if len(x) >= 4 and (x.startswith(AYA[s, a][:14]) and (a in ns or not ns and x.startswith(AYA[s, a])))), None)
                if a is None or a > e + 1 and not ns: continue
                b = max([v for v in ns if a <= v <= AYAT[s]] or [a]); hit = (hit[0] if hit else a, b)
            if hit:
                if cur and said < 80 and hit[0] == cur[2] + 1: cur[2] = hit[1]  # بقية نص المقطع قبل الكلام عليه
                else:
                    if hit[0] != last + 1: rep['مقطع لم يُعرف أوله'] = rep.get('مقطع لم يُعرف أوله', 0) + 1
                    if cur: cur[2] = max(cur[2], hit[0] - 1)
                    cur = [s, hit[0] if cur else 1, hit[1], pre]; pre = []; segs.append(cur); said = 0
                last = hit[1]
            else: said += len(l)
            (cur[3] if cur else pre).append([l, i, j])
        if cur: cur[2] = AYAT[s] if AYAT[s] - cur[2] < 30 else cur[2]
        elif pre: segs.append([s, 1, AYAT[s], pre])
    return segs

def split_refs(rows, starts, rep, bad, mark):
    """روايات مستقلة، في آخر كل منها رقم آيتها «(الآية ١٧)»: لكل آية ما خُتم برقمها، ولا يُنسب إلى غيرها."""
    segs = []; marks_ = sorted(starts) + [len(rows)]
    for n0, n1 in zip(marks_, marks_[1:]):
        s = starts[n0]; got, buf = {}, []
        if not s: continue
        for l, i, j in rows[n0:n1]:
            p = 0
            for m in re.finditer(mark, l):
                x = l[p:m.end()].strip(' .'); p = m.end()
                if x: buf.append([x, i, j])
                n = num(m[1])
                if not 1 <= n <= AYAT[s]: bad.append((s, n, '-', l[:60])); n = max(got, default=1)
                got.setdefault(n, []).extend(buf); buf = []
            if l[p:].strip(' .'): buf.append([l[p:].strip(), i, j])
        if buf: rep['بلا رقم'] += 1; got.setdefault(max(got, default=1), []).extend(buf)
        segs += [[s, n, n, got[n]] for n in sorted(got)]
    return segs

def finish(segs, kind, rep):
    """يضم ما تكرر من الكلام على الآية الواحدة، والمتداخل، والآية المنقولة بلا كلام بعدها إلى تاليتها."""
    by, last = {}, (0, 0)
    segs = [g for g in segs if g[3]]
    for s, a, b, ls in segs:
        if (s, a) < last: rep['رجوع'] = rep.get('رجوع', 0) + 1; print('   رجوع', s, a, 'بعد', last, ls[0][1], ls[0][0][:90])
        last = (s, a); by.setdefault(s, []).append([a, b, ls])
    out = {}
    for s, g in by.items():
        m = []
        for a, b, ls in g:  # آية نُقل نصها وحده ثم شُرع في التي تليها: مقطع واحد
            if m and kind == 'numbers' and a == m[-1][1] + 1:
                last = re.sub(r'[\u2039\u203a]', '', ' '.join(x[0] for x in m[-1][2] if '* *' not in x[0]))
                if re.search(NUM + r'\s*\)?\s*\.?$', last) and len(m[-1][2]) <= 2:
                    m[-1][1] = b; m[-1][2] += ls; continue
            m.append([a, b, ls])
        m.sort(key=lambda x: (x[0], x[1]))
        r = []
        for x in m:
            if r and x[0] <= r[-1][1]:
                rep['مضموم'] += 1; r[-1][1] = max(r[-1][1], x[1]); r[-1][2] = r[-1][2] + x[2]
            else: r.append(x)
        out[s] = r
    return out

def text_of(ls, s, a, b, kind, rep, refs=False, deep=60):
    ls = [marks(re.sub(r'[\u2039\u203a]', '', re.sub(r'\)\u203a(?=[\u0621-\u064a])', ') ', l)), s, rep, refs).strip() for l, _, _ in ls]
    if kind == 'brackets':
        # نص الآيات في صدر المقطع: أسطر متتابعة آخرها رقم الآية الأخيرة، تُجمع بين ﴿ ﴾
        for z, k in [(z, k) for z in (b, *range(b + 8, b, -1), b - 1) for k in range(min(len(ls), deep))]:  # غير b: عنوان صُحح في FIX
            m = list(re.finditer(NUM, ls[k]))
            if m and num(m[-1][1]) == z:
                st = next((x for x in range(k + 1) if re.search(NUM, ls[x]) or ls[x].startswith('بِسْمِ')), k)
                if deep > 60:  # المقدمة قد تبدأ ببسملة، وقد يُحال فيها إلى أرقام آيات: فأول الصدر آخر سطر فيه رقم أول آية، وبسملته إن قاربته
                    st = next((x for x in range(k, -1, -1) if (f := re.search(NUM, ls[x])) and num(f[1]) == a), st)
                    st = next((x for x in range(st, max(st - 4, -1), -1) if ls[x].startswith('بِسْمِ')), st)
                q = ' '.join(ls[st:k] + [ls[k][:m[-1].end()]])
                got = [num(x) for x in re.findall(NUM, q)]
                if got == list(range(a, num(m[-1][1]) + 1)):
                    rest = ls[k][m[-1].end():].strip()
                    ls = ls[:st] + [f'﴿{q}﴾'] + ([rest] if rest else []) + ls[k + 1:]
                    rep['صدور'] += 1
                    if not fits(re.split(NUM, q)[-3], s, got[-1], tail=True): rep['صدر لا يوافق الآية'] += 1; print('   ؟', s, b, q[-80:])
                    break
    ls = [re.sub(r'^[\u064b-\u0652]+', '', l) for l in ls]
    while ls and re.sub(r'[^\u0621-\u064a]', '', ls[-1]) == 'بسماللهالرحمنالرحيم' and len(ls) > 1: ls.pop()  # بسملة السورة التالية
    ls = [l for l in ls if l and not re.fullmatch(r'[* .]+', l)]
    t = re.sub(r' {2,}', ' ', '\n'.join(ls)).replace(' .', '.').strip()
    return re.sub(r' +(?=[،؛])', '', t) if kind == 'quotes' else t

def segments(slug, c, rep, bad):
    """مقاطع الكتاب [السورة، من، إلى، أسطرها] بطريقة تقسيمه."""
    d = fetch(f"https://files.turath.io/books-v3/{c['id']}.json", f"{RAW}/{c['id']}.json")
    x = fetch(f"https://api.turath.io/book?id={c['id']}&include=indexes&ver=3", f"{RAW}/{c['id']}.idx")
    P, H, kind = d['pages'], x['indexes']['headings'], c['kind']
    for p in P: p['text'] = re.sub(r'(?:﴿[^﴾]*﴾\s*)?¶[٠-٩]+¶[٠-٩]+ (?:&lt;|<)\s*', '', re.sub('⦗[٠-٩]+⦘ ?', '', p['text']))  # بقية ترميز في نسخة ابن كمال، وأرقام صفحات في أثناء النص
    for p in P: p['text'] = re.sub(r'(?m)(?<=[﴾}]) (?:>|&gt;)[ ]*$', '', p['text'])
    if c.get('clean'):  # عناوين أضافها المحقق، وأرقام لوحات المخطوط في أثناء النص
        for p in P: p['text'] = re.sub(c['clean'], '', p['text'], flags=re.M)
    if c.get('move'):  # صفحات ألحقت بآخر المجلد وموضعها قبله (أول، آخر، بعد أي صفحة)، وترقيمها ترقيم ملحق ذلك المجلد
        a, b, z = c['move']; part = P[a - 1:b]
        for p in part: p['vol'] = P[z - 1]['vol']
        P = P[:z] + part + P[z:a - 1] + P[b:]
        for h in H: h['page'] += b - a + 1 if z < h['page'] < a else z + 1 - a if a <= h['page'] <= b else 0
    if kind == 'brackets':  # عنوان المقطع مضموم إلى موضعه في سطر واحد: يُفصلان، ويُترك منه ما لا يزيد على رقم الآية
        for p in P: p['text'] = re.sub(r'(<span[^>]*>)([^<\[]+)(\[سورة [^<]*\])</span>', lambda m: f'{m[1]}{m[3]}</span>' + ('' if re.match(r'\s*(?:ال)?[آا]ي', m[2]) else f'\n{m[2].strip()}'), p['text'])
    if c.get('end'):  # خاتمة المحقق أو الناشر بعد تمام كلام المؤلف
        n = max(k for k, p in enumerate(P) if c['end'] in p['text'])
        P[n]['text'] = P[n]['text'][:P[n]['text'].rindex(c['end'])]; P = P[:n + 1]
    if kind == 'pages':
        segs, s = [], 0; at = {}
        for h in H:
            if h['level'] == 1 and (h['title'].startswith('سورة') or c.get('bare') and not re.match('[٠-٩]', h['title'])): s += 1
            elif re.fullmatch(r'[٠-٩0-9]+', h['title'].strip()) and s: at.setdefault(h['page'], []).append((s, max(1, num(h['title'].strip()))))
        cur = None
        for i, p in enumerate(P, 1):
            v = at.get(i)
            if v:
                assert len({z[0] for z in v}) == 1, v
                cur = [v[0][0], v[0][1], v[-1][1], []]; segs.append(cur)
            if cur: cur[3] += [[l.strip(), i, i] for l in body(p['text'], kind).split('\n') if l.strip()]
        if c.get('group'):
            miss = [(h['page'], s) for s, h in enumerate((h for h in H if h['level'] == 1), 1) if s <= 114 and s not in {g[0] for g in segs}]
            for (z, s), y in zip(miss, [m[0] for m in miss[1:]] + [len(P) + 1]):  # سور قصار كلها مقطع واحد بلا رقم
                y = min([y] + [g[3][0][1] for g in segs if g[0] > s and g[3]])
                ls = [[l.strip(), i, i] for i in range(z, y) for l in body(P[i - 1]['text'], kind).split('\n') if l.strip()]
                for g in segs: g[3] = [x for x in g[3] if not z <= x[1] < y]
                segs.append([s, 1, AYAT[s], ls])
            segs.sort(key=lambda g: g[:2])  # يُرقَّم في الفهرس أول كل مقطع من الآيات، فآخره ما قبل أول الذي يليه
            for g, n in zip(segs, segs[1:] + [[0]]): g[2] = max(g[2], n[1] - 1) if n[0] == g[0] else AYAT[g[0]]
    elif kind in ('quotes', 'dash', 'refs'):
        hd, pages = named_heads(H, c.get('start', 1), c['named'] == 'any') if c.get('named') else sura_heads(H, c.get('start', 1)), []
        hd = {k: c.get('renum', {}).get(s, s) for k, s in hd.items()}  # سور ترك المؤلف ما قبلها فأخطأ العدّ
        if c.get('suras'):  # كتاب ترك سورًا أو أخّر بعضها، فتُسمى سوره بأرقامها على ترتيب عناوينه
            ks = [k for k, h in enumerate(H) if h['page'] >= c['start'] and h['title'].startswith('سورة')]
            assert len(ks) == len(c['suras']), (len(ks), len(c['suras']))
            hd = dict(zip(ks, c['suras']))
        by = {}
        for k, s in hd.items():
            if s not in c.get('at', {}): by.setdefault(H[k]['page'], []).append((k, s))
        fix = c.get('at', {})
        for i, p in enumerate(P, 1):
            raw = p['text']
            if c.get('tail'):  # نص الآية في ذيل الصفحة وتفسيرها في التالية: يُنقل إليها
                cutq = lambda x: re.search(r'(?:^|[.\n])\s*(﴿[^﴾]{25,}﴾)\s*$', x)
                if i > 1 and re.match(r'\s*(?:<[^>]+>)*[٠-٩]+', raw) and (m := cutq(P[i - 2]['text'])): raw = m[1] + '\n' + raw
                if i < len(P) and re.match(r'\s*(?:<[^>]+>)*[٠-٩]+', P[i]['text']) and (m := cutq(raw)): raw = raw[:m.start(1)].rstrip()
            for s, (z, l) in fix.items():
                if z == i:
                    x = next((m.start() for m in re.finditer(r'^.*$', raw, re.M) if l and FULL.sub('', re.sub('<[^>]+>', '', m[0])).strip(' -٠١٢٣٤٥٦٧٨٩').startswith(l)), 0)
                    assert x or not l or FULL.sub('', re.sub('<[^>]+>', '', raw)).strip(' -٠١٢٣٤٥٦٧٨٩').startswith(l), (i, l)
                    raw = f'{raw[:x]}\n\u2042{s}\n{raw[x:]}'
            for k, s in reversed(by.get(i, [])):
                m = re.search(rf'<span[^>]*id="?toc-{k + 1}"?>[^<]*</span>', raw)
                x = m if m and (c.get('named') or 'سورة' in FULL.sub('', m[0])) else None
                raw = f'\n\u2042{s}\n'.join((raw[:x.start()], raw[x.end():]) if x else ('', raw))
            if vol(p) and c.get('start', 1) <= i < c.get('stop', 10**6) and (p['page'] or 0) > c.get('front', 0): pages.append((i, body(raw, kind)))
        rows, starts = [], {}
        for r in lines_of(pages, kind):
            if r[0].startswith('\u2042'): starts[len(rows)] = int(r[0][1:])
            elif '\u2042' in r[0]: raise ValueError(r)
            else: rows.append(r)
        if c.get('each'):  # «نا عبد الرزاق» في سطر وحده: أول الإسناد التالي
            for n in range(len(rows) - 2, -1, -1):
                w = rows[n][0].split(' '); k = next((k for k in (4, 3, 2) if len(w) > k + 3 and re.fullmatch(r'(نا|أنا|ثنا|أرنا|حدثنا|أخبرنا) عبد الرزاق،?( قال:?)?', FULL.sub('', ' '.join(w[-k:])))), 0)
                if k and n + 1 not in starts:  # ذيل السطر أول إسناد السطر التالي
                    rows[n + 1][0] = ' '.join(w[-k:]) + ' ' + rows[n + 1][0]; rows[n][0] = ' '.join(w[:-k]); continue
                if n + 1 not in starts and len(rows[n][0]) < 60 and re.fullmatch(r'(نا|أنا|ثنا|حدثنا|أخبرنا)? ?عبد الرزاق،? ?(قال)? ?:?', FULL.sub('', rows[n][0]).strip()):
                    rows[n + 1][:2] = [rows[n][0] + ' ' + rows[n + 1][0], rows[n][1]]; rows[n][0] = ''
        print(slug, 'رؤوس السور', len(starts), 'آخرها', max(starts.values()))
        rep.update({'من سور أخرى': 0, 'اقتباس لم يوجد': 0, 'استطراد': 0})
        segs = split_blocks(rows, starts, rep) if c.get('blocks') else split_refs(rows, starts, rep, bad, c['mark']) if kind == 'refs' else split_quotes(rows, starts, rep, c) if kind == 'quotes' else split_dash(rows, starts, rep, bad, c.get('mark'))
    else:
        pages = []
        done = 0
        byp = {}
        for h in H if kind == 'index' else []:
            m = BR.search(f"\u2039{h['title']}\u203a")
            if m: byp.setdefault(h['page'], []).append((num(m[2]), num(m[3]), h['title']))
        for i, p in enumerate(P, 1):
            raw = p['text']
            if kind == 'toc':  # عناوين الآيات محذوفة من النص، فتُعاد إليه في مواضعها من الفهرس
                def back(m):
                    nonlocal done
                    k = int(m[1]); lost = [H[z]['title'] for z in range(done, k - 1) if H[z]['title'].startswith('[سورة ')]; done = max(done, k)
                    return '\n'.join(f'<span>{x}</span>' for x in lost[-1:]) + ('\n' if lost else '') + m[0]
                raw = re.sub(r'<span[^>]*id="?toc-(\d+)"?>', back, raw)
            if kind == 'index': raw = re.sub(r'﴿(?=[^﴾﴿]*﴿)', '', raw)  # قوس زائد في نسخة التستري
            if kind == 'index': raw = place(raw, byp.get(i, []), rep, i)
            if vol(p) and c.get('start', 1) <= i < c.get('stop', 10**6): pages.append((i, body(raw, kind)))
        rows = lines_of(pages, kind)
        if kind in ('brackets', 'toc', 'index'): segs = split_brackets(rows, rep, slug, kind == 'index')
        else:
            rows = [r for r in rows if r[0] not in ('سورة الفاتحة', 'ومن سورة الحمد')]
            if kind == 'numbers': rows.insert(0, ['\u2039سورة الفاتحة\u203a', 1, 1])
            heads = [n for n, r in enumerate(rows) if SURA.match(r[0]) or 'أمّ الكتاب' in r[0] and '\u2039' in r[0] or r[0].startswith('ومن سورة النساء القصرى')]
            pg = {}
            for h in H:
                m = re.match(r'\[سورة [^(]*\(([٠-٩]+)\)', h['title'])
                if m: pg.setdefault(num(m[1]), h['page'])
            starts, s = {}, 0
            for n in heads:
                s += 1
                # سور لم يتكلم عليها المؤلف: يُعرف رقم السورة من فهرس الكتاب حيث وُجد
                while pg and s < 114 and (s not in pg or pg[s] < rows[n][1]) and any(k > s and q >= rows[n][1] for k, q in pg.items()): s += 1
                starts[n] = s
            print(slug, 'رؤوس السور', len(heads), 'آخرها', s)
            if os.environ.get('DEBUG'): print([(v, rows[n][0][:40]) for n, v in starts.items()])
            segs = split_marked(rows, kind, starts, rep, bad)
    return P, segs

def run(slug, c):
    rep = dict.fromkeys(('حواش', 'فهارس', 'مضموم', 'صدور', 'صدر لا يوافق الآية', 'عناوين مصححة', 'رقم مصحح', 'بلا رقم'), 0); bad = []
    P, segs = segments(slug, c, rep, bad)
    kind, late = c['kind'], c.get('then')
    if late:  # كتاب اختلفت نسخته: من هذه السورة إلى آخره بطريقة أخرى
        segs = [g for g in segs if g[0] < late[0]] + [g for g in segments(slug, {**c, **late[1]}, rep, bad)[1] if g[0] >= late[0]]
    G = finish(segs, kind, rep)
    pgs, spn, miss, cover, chunks, total = {}, {}, {}, 0, {}, 0
    shutil.rmtree(f'{OUT}/{slug}', ignore_errors=True); os.makedirs(f'{OUT}/{slug}')
    for s in range(1, 115):
        rows, have = [], set()
        for a, b, ls in G.get(s, []):
            t = text_of(ls, s, a, b, kind, rep, c.get('refs'), c.get('deep', 60))
            if not t: continue
            assert not have & set(range(a, b + 1)), (s, a, b)
            have |= set(range(a, b + 1)); total += len(t)
            f, z = P[min(l[1] for l in ls) - 1], P[max(l[2] for l in ls) - 1]
            f = next((x for x in P[min(l[1] for l in ls) - 1:max(l[2] for l in ls)] if x['page']), z)  # أول صفحة مرقمة
            if not c.get('unpaged'): pgs[f'{s}:{a}'] = [vol(f), f['page'], vol(z), z['page']]
            if b > a: spn.setdefault(str(s), []).append([a, b])
            rows.append([a, b, t])
        gone = [a for a in range(1, AYAT[s] + 1) if a not in have]
        if gone: miss[str(s)] = gone if have else 'all'
        cover += len(have)
        files, size = [], 0
        for r in rows:
            n = len(r[2].encode())
            if not files or size + n > CHUNK: files.append([]); size = 0
            files[-1].append(r); size += n
        if len(files) > 1: chunks[str(s)] = [f[0][0] for f in files[1:]]
        for k, f in enumerate(files or [[]]):  # سورة لا كلام عليها: ملف خالٍ، فلا يلتبس على القارئ بتعذر التحميل
            with open(f"{OUT}/{slug}/{s}{f'-{f[0][0]}' if k else ''}.json", 'w', encoding='utf-8') as h:
                json.dump(f, h, ensure_ascii=False, separators=(',', ':'))
    print(slug, 'آيات', cover, 'مقاطع', sum(map(len, G.values())), 'سور بلا كلام', [s for s in miss if miss[s] == 'all'], 'حروف', total, rep, 'علامات مردودة', len(bad))
    return dict(pages=pgs, spans=spn, miss=miss, cover=cover, chunks=chunks), bad

def main():
    global BOOKS
    if len(sys.argv) > 2: BOOKS = {k: v for k, v in BOOKS.items() if k in sys.argv[2:]}  # كتب بأعيانها
    load = lambda n: json.load(open(f'{ROOT}/content/tafsir/{n}.json', encoding='utf-8'))
    books, sp, pg = load('books'), load('spans'), load('pages')
    for slug, c in BOOKS.items():
        r, bad = run(slug, c)
        for b in bad: print('   مردودة', *b)
        b = next((b for b in books['books'] if b['slug'] == slug), None)
        if not b: print('   تنبيه: الكتاب غير معرّف في books.json:', slug); continue
        b['cover'] = r['cover']; b['local'] = r['chunks']  # local: النص مستضاف في الموقع، ومعه أوائل الملفات التالية للسور الطويلة
        sp['spans'][slug], sp['cover'][slug], pg['pages'][slug] = r['spans'], r['cover'], r['pages']
        sp['miss'].pop(slug, None)
        if r['miss']: sp['miss'][slug] = r['miss']
    for n, o, k in (('books', books, dict(indent=1)), ('spans', sp, dict(separators=(',', ':'))), ('pages', pg, dict(separators=(',', ':')))):
        with open(f'{ROOT}/content/tafsir/{n}.json', 'w', encoding='utf-8') as f: json.dump(o, f, ensure_ascii=False, **k)

if __name__ == '__main__':
    main()
