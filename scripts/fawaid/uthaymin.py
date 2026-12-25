#!/usr/bin/env python3
"""يستخرج «من فوائد الآية» من تفسير الشيخ ابن عثيمين المطبوع، ويربط كل قسم بآياته.

المصدر: المكتبة الشاملة عبر turath.io (الكتاب كاملًا من files.turath.io).
الناتج: data/fawaid/uthaymin/<سورة>.json
  { source, status, surah, groups: [{ from, to, items: [{ n, to?, paras: [{ t, p }] }] }] }
  n رقم الفائدة، وto آخر رقم إن جمع المؤلف فائدتين أو أكثر («الفائدتان الأولى والثانية»)
  p موضع الفقرة في المطبوع «ج/ص»، وpg رقم الصفحة في turath (لرابط القراءة).
حواشي المحقق (تخريج الأحاديث) لا تُنقل، ونص المؤلف يُنقل كما هو.

يُعرف موضع كل مقطع بعنوانه المطبوع «الآية (٧)» حيث وُجد في متن النسخة، وإلا فبعزو المؤلف نفسه ([النساء: ٤])،
وإلا فبمقابلة ما ساقه من الآيات بنص المصحف (data/core/words.tsv). ويُقابَل الناتج بفهرس الكتاب إن كان فيه أرقام الآيات،
وكل خلاف يُذكر في التقرير.

الأرقام كما طُبعت؛ وما اختل منها ثم استقام بعده (خطأ طباعة) يُصحَّح بحسب تتابعه ويُذكر في التقرير.

الاستعمال: python3 -I scripts/fawaid/uthaymin.py 3[,4,5…] [مجلد التخزين المؤقت]
"""
import html
import json
import os
import re
import sys
import urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
# السورة: رقم الكتاب في turath، واسمها كما في عزو الآيات؛ وfree: لا عزو في أوائل المقاطع، فتُعرف بنص الآيات وحده
BOOKS = {1: dict(book=544, name='الفاتحة', edition='دار ابن الجوزي، ط١، ١٤٢٣هـ', title='تفسير القرآن الكريم: الفاتحة والبقرة', free=True, stop='ذَلِكَ الْكِتَابُ'),
         3: dict(book=545, name='آل عمران', edition='دار ابن الجوزي، ط٣، ١٤٣٥هـ'),
         2: dict(book=544, name='البقرة', edition='دار ابن الجوزي، ط١، ١٤٢٣هـ', title='تفسير القرآن الكريم: الفاتحة والبقرة', free=True),
         4: dict(book=547, name='النساء', edition='دار ابن الجوزي، ط١، ١٤٣٠هـ'),
         5: dict(book=548, name='المائدة', edition='دار ابن الجوزي، ط٢، ١٤٣٥هـ'),
         6: dict(book=549, name='الأنعام', edition='دار ابن الجوزي، ط١، ١٤٣٣هـ'),
         25: dict(book=554, name='الفرقان', edition='مؤسسة الشيخ محمد بن صالح العثيمين الخيرية، ط١، ١٤٣٦هـ'),
         26: dict(book=555, name='الشعراء', edition='مؤسسة الشيخ محمد بن صالح العثيمين الخيرية، ط١، ١٤٣٦هـ'),
         27: dict(book=1537, name='النمل', edition='مؤسسة الشيخ محمد بن صالح العثيمين الخيرية، ط١، ١٤٣٦هـ'),
         28: dict(book=21805, name='القصص', edition='مؤسسة الشيخ محمد بن صالح العثيمين الخيرية، ط١، ١٤٣٦هـ'),
         29: dict(book=21807, name='العنكبوت', edition='مؤسسة الشيخ محمد بن صالح العثيمين الخيرية، ط١، ١٤٣٦هـ'),
         30: dict(book=21808, name='الروم', edition='مؤسسة الشيخ محمد بن صالح العثيمين الخيرية، ط١، ١٤٣٦هـ'),
         31: dict(book=132428, name='لقمان', edition='مؤسسة الشيخ محمد بن صالح العثيمين الخيرية، ط١، ١٤٣٦هـ'),
         32: dict(book=132429, name='السجدة', edition='مؤسسة الشيخ محمد بن صالح العثيمين الخيرية، ط١، ١٤٣٦هـ'),
         33: dict(book=150303, name='الأحزاب', edition='مؤسسة الشيخ محمد بن صالح العثيمين الخيرية، ط١، ١٤٣٦هـ'),
         34: dict(book=150304, name='سبأ', edition='مؤسسة الشيخ محمد بن صالح العثيمين الخيرية، ط١، ١٤٣٦هـ'),
         35: dict(book=151156, name='فاطر', edition='مؤسسة الشيخ محمد بن صالح العثيمين الخيرية، ط١، ١٤٣٦هـ'),
         36: dict(book=151157, name='يس', edition='دار الثريا', free=True, index=True),
         37: dict(book=151158, name='الصافات', edition='دار الثريا، ط١، ١٤٢٤هـ', free=True, index=True),
         38: dict(book=151159, name='ص', edition='دار الثريا، ط١، ١٤٢٥هـ', free=True, index=True),
         39: dict(book=151160, name='الزمر', edition='مؤسسة الشيخ محمد بن صالح العثيمين الخيرية، ط١، ١٤٣٦هـ'),
         40: dict(book=151161, name='غافر', edition='مؤسسة الشيخ محمد بن صالح العثيمين الخيرية، ط١، ١٤٣٧هـ'),
         41: dict(book=151162, name='فصلت', edition='مؤسسة الشيخ محمد بن صالح العثيمين الخيرية، ط١، ١٤٣٧هـ'),
         42: dict(book=151163, name='الشورى', edition='مؤسسة الشيخ محمد بن صالح العثيمين الخيرية، ط١، ١٤٣٧هـ'),
         43: dict(book=151164, name='الزخرف', edition='مؤسسة الشيخ محمد بن صالح العثيمين الخيرية، ط١، ١٤٣٦هـ')}
DIGITS = str.maketrans('٠١٢٣٤٥٦٧٨٩', '0123456789')
ARABIC = str.maketrans('0123456789', '٠١٢٣٤٥٦٧٨٩')
HARAKAT = re.compile('[\u064b-\u065f\u0670\u0640]')
strip = lambda t: HARAKAT.sub('', t)
# العنوان يُقرأ بلا حركات: «من فوائد الآيتين الكريمتين:»، وقد يذكر الآيات «(١٩ - ٢٢)»
HEAD = re.compile(r'^و?(?:من )?فوائ[دل] (ال[آا]ية|ال[آا]يتين|ال[آا]يات)\b[^(]*(?:\(([٠-٩]+)\s*[-–]\s*([٠-٩]+)\)\s*:?)?$')
FREE = re.compile(r'^\W*(?:في |من )?(?:الفوائد|فوائد ال[آا]يات)\b[^﴿]{0,30}$|^\W*و?في [^﴿:]{0,30}\bفوائد\b[^﴿]{0,20}:\W*$')
# «ومن فوائد قوله تعالى: ﴿…﴾» قسم لآية واحدة داخل مقطع من آيات
SUB = re.compile(r'^و?من فوائد (?:هذه )?(?:ال[آا]ية (?:الكريمة )?(?:في )?)?قول(?:ه|\s+الله)[^﴿]{0,12}﴿')
# فوائد القصة كلها في الشعراء: آياتها في المصحف
STORY = re.compile(r'^(?:من فوائد ذكر قوم|ويستفاد من قصة) (صالح|لوط|شعيب)\b')
STORIES = {'صالح': (141, 159), 'لوط': (160, 175), 'شعيب': (176, 191)}
# أول المقطع: «* قال الله ﷿: ﴿…﴾»
MARK = re.compile(r'^•[^﴿]*﴿|^[*•°]\s*(?:ثم )?(?:و?قال|يقول|قوله)\b[^﴿]{0,40}﴿')
# مواضع عنوانها مفرد ومقطعها آيات: (أول المقطع، آخره): الآية المقصودة
# وفوائد النمل ٤٠ «هذا من فضل ربي» طُبع بعضها بعد تفسير الآية ٤١ وليس فيها ما يخصها
ONE = {3: {(59, 61): (59, 59)}, 27: {(41, 41): (40, 40)}}
# أقسام فرعية يذكر عنوانها أول الآيات، وفوائدها تمتد إلى ما بعدها: (السورة، أولها): آخرها
UPTO = {(37, 76): 80, (37, 105): 113, (37, 161): 163}
# رقم مكرر في المطبوع: (السورة، الموضع، الرقم المطبوع): الصواب
NUM = {(3, 'ج2/ص426', 4): 5}
# آيات افتتح المؤلف تفسيرها بلا علامة
START = re.compile(r'^(?:ثم )?قال (?:الله )?(?:تعالى|﷿): ﴿[^﴾]*﴾ \[[^\]]+\]\.?$')
# آخر المجلد، ثم الفهارس
END = re.compile(r'^\W*(?:و?(?:قد )?(?:تم|انتهى|انتهت)\b[^﴿]{0,60}(?:المجلد|الجزء|تفسير|سورة)|تم بحمد الله|تفسير سورة|وبذلك انتهت الدروس|فهرس|الفهارس|ويليه المجلد)')
ITEM = re.compile(r'^([٠-٩]+)\s*[-–]\s*(.*)$')
LOOSE = re.compile(r'^[.\s]*([٠-٩]+)\s*[-–.)]?\s*([ء-ي﴿"«(].*)$')  # ترقيم ما طبع قديمًا: «. ٢ ومن فوائد الآية»
# عنوان المقطع في متن النسخة: «الآية (٧)»، «الآيتان (١٣، ١٤)»، «الآيات ١ - ٣»
TITLE = re.compile(r'^\W*(?:الآية|الآيتان|الآيات)\W*([٠-٩]+)\W*(?:([٠-٩]+)\W*)?$')
# عناوين مطبوعة خطأ: (السورة، المطبوع بعد أي آية): الصواب
MISPRINT = {(40, 24, 33): 34}
UNITS = ['', 'اولى|اول|واحده|حاديه', 'ثانيه', 'ثالثه', 'رابعه', 'خامسه', 'سادسه', 'سابعه', 'ثامنه', 'تاسعه', 'عاشره']
TENS = {'عشرون': 20, 'ثلاثون': 30, 'اربعون': 40, 'خمسون': 50, 'ستون': 60, 'العشرين': 20}


def ordinals(t):
    """أرقام «الأولى»، «الثانية عشرة»، «الثالثة والعشرون»، «الأولى والثانية»."""
    w = [re.sub('^و?(ال)?', '', x) for x in re.sub('[^ء-ي ]', ' ', re.sub('[أإآ]', 'ا', strip(t)).replace('ة', 'ه').replace('ى', 'ى')).split()]
    out = []
    for x in w:
        u = next((k for k, v in enumerate(UNITS) if k and x in v.replace('ى', 'ى').split('|')), None)
        if u:
            out.append(u)
        elif x in ('عشره', 'عشر') and out:
            out[-1] += 10
        elif x in TENS:
            out[-1:] = [(out[-1] if out and out[-1] < 10 else 0) + TENS[x]]
        else:
            return []
    return out


def item(x, free):
    """رقم الفائدة (وآخر رقم إن جُمعت) ونصها بلا رقمها، وأهي بلفظ «الفائدة …»؟ أو None."""
    m = re.match(r'^الفائد(ة|تان|تين|ات)|^الفوائد\b', strip(x))
    if m:
        c = x.find(':')
        label = strip(x[:c]) if 0 < c < 90 else ''
        n = ordinals(re.sub(r'^\S+', '', label)) if label else []
        if n:
            return n[0], n[-1], x[c + 1:].strip(), True
        return None
    m = ITEM.match(x) or (free and LOOSE.match(x))
    return (int(m.group(1).translate(DIGITS)),) * 2 + (m.group(2), False) if m else None


def skel(t):
    """هيكل الكلمة بلا حركات ولا مدّ ولا همز، ليتفق الرسم العثماني والإملائي (كما في build_turath_tafsir.py)."""
    return re.sub(r'[ءآأؤإئاوىيٱ ]', '', re.sub(r'[^\u0621-\u064a\u0671 ]', '', t.replace('ة', 'ه')))


def mushaf(sura):
    full, own = '', []
    with open(f'{ROOT}/data/core/words.tsv', encoding='utf-8') as f:
        head = f.readline().rstrip('\n').split('\t')
        k, t = head.index('key'), head.index('text')
        for line in f:
            r = line.rstrip('\n').split('\t')
            a = r[k].split(':')
            if int(a[0]) == sura:
                w = skel(r[t])
                full += w
                own += [int(a[1])] * len(w)
    return full, own


def locate(quote, M, after):
    """(أول آية، آخرها، أيبدأ من أول الآية؟) لما نُقل من نص السورة، والأقرب بعد «after» أولى."""
    full, own = M
    q = skel(re.sub(r'\([^)]*[٠-٩]+[^)]*\)', ' ', quote))
    if len(q) < 5:
        return None
    lo = next((k for k, a in enumerate(own) if a > after), len(own))
    for cut in (0, 4, 9, 15):  # خلاف يسير في الرسم أول الآية
        w = q[cut:cut + 14]
        if len(w) < 5:
            break
        i = full.find(w, max(lo - cut, 0))
        if i < 0:
            i = full.find(w)
        if i < 0:
            continue
        i = max(i - cut, 0)
        j = -1
        for back in (0, 4, 9):
            z = q[max(len(q) - 12 - back, 0):len(q) - back]
            j = full.find(z, i, i + len(q) + 25 + back)
            if j >= 0:
                j += len(z) - 1
                break
        return own[i], own[j] if j >= 0 else own[min(i + len(q) - 1, len(own) - 1)], i == 0 or own[i - 1] != own[i]
    return None


def lines(book, cache):
    """أسطر المتن مرتبة: (النص، ج/ص، رقم الصفحة في turath، أول الصفحة؟)."""
    f = os.path.join(cache, f'b{book}.json')
    if not os.path.exists(f):
        req = urllib.request.Request(f'https://files.turath.io/books-v3/{book}.json', headers={'User-Agent': 'curl/8'})
        body = urllib.request.urlopen(req, timeout=120).read()
        with open(f, 'wb') as o:
            o.write(body)
    for n, d in enumerate(json.load(open(f, encoding='utf-8'))['pages'], 1):
        t = re.split(r'\n_{5,}\n?', d['text'])[0]
        t = re.sub('</?ر?مز>', '', html.unescape(re.sub('<[^>]+>', '', t)))
        t = re.sub(r'\s*\(\^[٠-٩0-9]+\)', '', t)  # علامات حواشي المحقق
        first = True
        for x in t.split('\n'):
            x = re.sub(r'\s+', ' ', x).strip()
            if x:
                yield x, f"ج{d.get('vol') or 1}/ص{d['page']}", n, first
                first = False


def contents(book, cache, M):
    """فهرس الكتاب في turath: ([(أول آية، آخرها، نصها، الصفحة)]، [صفحات عناوين الفوائد])."""
    f = os.path.join(cache, f'i{book}.json')
    if not os.path.exists(f):
        req = urllib.request.Request(f'https://api.turath.io/book?id={book}&include=indexes&ver=3', headers={'User-Agent': 'curl/8'})
        body = urllib.request.urlopen(req, timeout=120).read()
        with open(f, 'wb') as o:
            o.write(body)
    ayat, fawaid = [], []
    for h in json.load(open(f, encoding='utf-8'))['indexes']['headings']:
        t = strip(h['title'])
        if re.match(r'^(?:و?من )?فوا', t):
            fawaid.append(h['page'])
            continue
        q = ' '.join(re.findall(r'﴿([^﴾]*)', t)) or re.sub(r'^.*?\)\s*', '', t)
        n = [int(v.translate(DIGITS)) for v in re.findall('[٠-٩]+', t.split('﴿')[0])]
        if not re.match(r'^\W*(?:[٠-٩]+ - )?(?:الآي|تفسير قوله تعالى)', t):
            continue
        if not n:
            at = locate(q, M, ayat[-1][1] if ayat else 0)
            n = at and [at[0], at[1]]
        if n:
            ayat.append((n[0], max(n[0], n[-1]), q, h['page']))
    return ayat, fawaid


def anchors(ayat, text, odd):
    """سطر أول كل مقطع في متن الكتاب من صفحته في الفهرس: {رقم السطر: [(من، إلى)]}."""
    out, at, last, page = {}, 0, 0, {}
    for k, (x, loc, pg, first) in enumerate(text):
        page.setdefault(pg, []).append(k)
    for a, z, q, pg in sorted(ayat, key=lambda h: (h[3], h[0])):
        want = skel(q)[:12]
        own, late = ([k for k in page.get(p, []) if k >= at] for p in (pg, pg + 1))
        ayah = str(a).translate(ARABIC)
        begins = [lambda x: re.match(rf'^[.\s]*﴿{ayah}(?!\d)', x),
                  lambda x: re.search('[﴿{(«]', x) and skel(re.split('[﴿{(«]', x, maxsplit=1)[1])[:len(want) + 6].find(want[:8]) >= 0,
                  lambda x: len(want) > 5 and want[:8] in skel(x)]
        hit = next((k for ks in (own, late) for f in begins for k in ks if f(text[k][0])), None)
        if hit is None:
            hit = next((k for k in own if len(want) > 5 and want[:5] in skel(text[k][0])), None)
        if hit is None:
            odd.append(('مقطع من الفهرس لم يُعرف سطره', f'صفحة {pg}', f'{a}-{z} {q[:40]}'))
            head = next((k for k in own if FREE.match(strip(text[k][0])) or HEAD.match(strip(text[k][0]))), None)
            if head is not None and not any(f'({ayah})' in text[k][0] for k in own if k < head):
                own = own[-1:]  # الفوائد في الصفحة لما قبله
            hit = next((k for k in own if re.match(r'^\W*(?:ثم |و)?(?:قال|قوله|يقول)|^﴿', strip(text[k][0]))), own[-1] if own else at)
        for n in range(last + 1, a) if last else ():  # آية سقطت من الفهرس
            k = next((k for k in range(at + 1, hit) if re.match(r'^(?:و?قال[^﴿]{0,30})?﴿', strip(text[k][0])) and f'({str(n).translate(ARABIC)})﴾' in text[k][0]), None)
            odd.append(('آية ليست في الفهرس', text[k or hit][1], f"{n} {'عُرف سطرها' if k else 'لم يُعرف سطرها'}"))
            if k:
                out.setdefault(k, []).append((n, n))
        out.setdefault(hit, []).append((a, z))
        at, last = hit, z
    return out


def numbered(name, text):
    """مقاطع تفسير البقرة: يبدأ كلام المؤلف على كل آية برقمها «﴿١٦٩﴾ قوله تعالى»، وما فاته رقمه فمن عزو نصه «(البقرة: ٧٧)»."""
    out, last, spare = {}, 0, {}
    for k, (x, *_) in enumerate(text):
        h = strip(x)
        m = re.search(rf'\({name}\s*:\s*([٠-٩]+)\)\W*$', h)
        if m:
            spare[int(m.group(1).translate(DIGITS))] = k
        m = re.match(r'^[.\s]*﴿\s*([٠-٩]+)(?:\W+([٠-٩]+))?\s*﴾', h)
        if not m:
            continue
        a, z = (int((v or m.group(1)).translate(DIGITS)) for v in m.groups())
        if a > last + 1:
            miss = next((n for n in range(a - 1, last, -1) if n in spare), None)
            if miss:
                out[spare[miss]] = [(last + 1, miss)]
        out[k] = [(a, z)]
        last = z
    return out


def bare(t):
    return re.sub(r'\s+', ' ', re.sub('[أإآٱ]', 'ا', re.sub('[^\u0621-\u064a\u0671 ]', '', t.replace('ى', 'ي')))).strip()


def place(quote, segs):
    """آيات النقل: segs = [(رقم الآية، نصها)] كما ساقها المؤلف في أول المقطع."""
    q = bare(quote).split()
    full, own = '', []
    for a, t in segs:
        t = bare(t) + ' '
        full += t
        own += [a] * len(t)
    head, tail = ' '.join(q[:4]), ' '.join(q[-4:])
    i = full.find(head)
    j = full.find(tail, max(i, 0))
    return (own[i], own[j + len(tail) - 1 if j >= 0 else i]) if i >= 0 else None


def segments(text, sp):
    """يقطع ﴿… (٣٥) … (٣٦) …﴾ إلى آيات؛ والأخيرة بلا رقم هي آخر المقطع."""
    inner = ' '.join(re.findall(r'﴿([^﴾]*)﴾', text))
    out, at = [], 0
    for m in re.finditer(r'\(([٠-٩]+)\)', inner):
        out.append((int(m.group(1).translate(DIGITS)), inner[at:m.start()]))
        at = m.end()
    if bare(inner[at:]):
        out.append((sp[1], inner[at:]))
    return out


def extract(sura, cache):
    b = BOOKS[sura]
    free, M = b.get('free'), mushaf(sura)
    ref = re.compile(r'\[(?:سورة )?' + b['name'] + r':\s*([٠-٩]+)(?:\s*[-–،]\s*([٠-٩]+))?\]')
    groups, cur, since, last, odd = [], None, [], None, []
    segs, sp, hold, block = {}, [], None, None
    opened = False  # أفُتح مقطع عُرفت آياته؟ فما قبله لا تُنسب فوائده

    def begin(x, loc, title=None):
        """مقطع جديد: آياته من عزوه، ومن نصه."""
        nonlocal last, cur, opened
        page = pg
        quote = ' '.join(re.findall(r'﴿([^﴾]*)﴾', x)) or x
        r = ref.findall(x)
        at = None if title else locate(quote, M, last[1] if last else 0)
        got = (int(r[-1][0].translate(DIGITS)), int((r[-1][1] or r[-1][0]).translate(DIGITS))) if r else None
        if at and got and at[:2] != got and not titled:  # خلاف العزو والنص: يُحكّم الفهرس
            near = {h[0] for h in index if h[3] == page} or {h[0] for h in index if h[3] == page - 1}
            odd.append(('العزو يخالف نص الآية', loc, f'{got} والنص {at[:2]} والفهرس {sorted(near)}'))
            if got[0] not in near and at[0] in near:
                got = at[:2]
        nums = [int(v.translate(DIGITS)) for v in re.findall(r'\(([٠-٩]+)\)', quote)]
        span = title or got or (at[:2] if at else (nums[0], nums[-1]) if nums else None)
        cur = None
        if not span or span[1] < span[0]:
            odd.append(('مقطع لم تُعرف آياته', loc, x[:80]))
            opened = False
            since.clear()
            return
        last, opened = span, True
        since.append(span)
        segs[span] = segments(x, span)

    text = list(lines(b['book'], cache))
    titled = sum(bool(TITLE.match(strip(x))) for x, *_ in text) > 5
    index, heads = contents(b['book'], cache, M)
    if sura == 2:  # الكتاب يبدأ بالفاتحة، وأرقام فهرسه متأخرة آيةً من ١٦٨ إلى ١٨٩ فلا يُقابَل به
        index = []
        text = text[next(i for i, t in enumerate(text) if BOOKS[1]['stop'] in t[0]):]
    spans = numbered(b['name'], text) if sura == 2 else anchors(index, text, odd) if b.get('index') else {}

    def upcoming(k, labelled):
        """رقم الفائدة التالية في القسم نفسه."""
        for x, *_ in text[k + 1:]:
            h = strip(x)
            if TITLE.match(h) or MARK.match(h) or len(x) < 75 and HEAD.match(h):
                return None
            i = item(x, free)
            if i and i[3] == labelled:
                return i[0]
        return None

    for k, (x, loc, pg, first) in enumerate(text):
        for sp in spans.get(k, []):
            begin(x, loc, sp)
        if b.get('stop') and b['stop'] in x:
            break
        h = strip(x)
        if free:
            x = re.sub(r'^\. ', '', re.sub(r'\s*\.\.+$', '.', x)) if not LOOSE.match(x) else re.sub(r'\s*\.\.+$', '.', x)
            h = strip(x)
        m = titled and TITLE.match(h)
        if m:
            n = [int(v.translate(DIGITS)) for v in m.groups() if v]
            if last and (sura, n[0], last[1]) in MISPRINT:
                n = [MISPRINT[sura, n[0], last[1]]]
            if last and n[0] != last[1] + 1:
                odd.append(('عنوان غير متتابع', loc, f'{n} بعد {last}'))
            begin('', loc, (n[0], n[-1]))
            continue
        if titled and MARK.match(h):
            if last and ref.search(x) and x.count('﴿') == x.count('﴾'):
                r = [int(v.translate(DIGITS)) for v in ref.findall(x)[-1] if v]
                follow = next((int(TITLE.match(strip(y[0])).group(1).translate(DIGITS)) for y in text[k + 1:] if TITLE.match(strip(y[0]))), 999)
                if last[1] < r[-1] < follow and last[0] <= r[0]:  # آية سقط عنوانها، أو سقطت منه
                    odd.append(('عنوان ناقص', loc, f'{r} بعد {last}'))
                    if r[0] <= last[1]:
                        since[-1:] = []
                    begin(x, loc, (r[0], r[-1]))
                    continue
                if r[0] < last[0] or r[-1] > last[1]:
                    odd.append(('عزو يخالف العنوان', loc, f'{r} تحت {last}'))
                segs[last] = segments(x, last)
            cur = None
            continue
        if hold:  # عنوان انقسمت آيته على صفحتين
            x, hold = hold + ' ' + x, None
            h = strip(x)
        elif (MARK.match(h) or x.startswith('•') or SUB.match(h)) and x.count('﴿') > x.count('﴾'):
            hold = x
            continue
        if spans:
            if re.fullmatch(r'\W*القرآن\W*', h):  # أول المقطع التالي في تفسير البقرة
                cur = None
                continue
        elif block is not None:  # «القرآن» ثم نص الآيات ثم «التفسير»
            if h.startswith('التفسير') or len(block) > 6:
                begin(' '.join(block), loc)
                block = None
            else:
                block.append(re.sub('[«»()]', ' ', x))
            continue
        if not spans and free and re.fullmatch(r'\W*القرآن\W*', h):
            block, cur = [], None
            continue
        if not spans and MARK.match(h) and (ref.search(x) or not re.search(r'\[[^\]:]+:\s*[٠-٩]', x)) or (cur is None and START.match(x) and ref.search(x)):
            begin(x, loc)
            continue
        if not spans and free and '﴿' in x[:60] and not re.match(r'^[.\s]*[٠-٩]', x) and (cur is None or not cur['items']):
            m = re.match(r'^(?:\* )?(?:(?:ثم )?(?:و?قال|يقول|قوله)[^﴿]{0,45})?﴿([^﴾]{6,})﴾', x)
            at = m and locate(m.group(1), M, last[1] if last else 0)
            if at and at[2] and (last is None or last[1] < at[0] <= last[1] + 12):
                begin('﴿' + m.group(1) + '﴾', loc)
                continue
        m = sura == 26 and STORY.match(h)
        if m:
            cur = {'from': STORIES[m.group(1)][0], 'to': STORIES[m.group(1)][1], 'items': []}
            groups.append(cur)
            since = []
            continue
        m = HEAD.match(h) if len(x) < 75 and '﴿' not in x else None
        if not m and free and len(x) < 60:
            m = FREE.match(h)
        if m:
            if not opened:
                odd.append(('فوائد مقطع لم تُعرف آياته', loc, x[:50]))
                cur = None
                continue
            if cur and not cur['items'] and groups and groups[-1] is cur and not since:  # عنوانان متتاليان: «الفوائد:» ثم «من فوائد الآيتين:»
                since = groups.pop()['since']
            if not since:  # قسم ثانٍ لفوائد الآية نفسها
                odd.append(('قسم ثانٍ للآية نفسها', loc, str(last)))
                since = [last]
            since = [ONE.get(sura, {}).get(k, k) for k in since]
            kind = m.group(1) if m.re is HEAD else ''
            if m.re is HEAD and m.group(2):
                sp = [tuple(int(v.translate(DIGITS)) for v in m.groups()[1:])]
            elif kind in ('الآية', 'الاية'):
                sp = since[-1:]
            elif kind in ('الآيتين', 'الايتين') and since[-1][1] - since[-1][0] == 1:
                sp = since[-1:]
            elif kind in ('الآيتين', 'الايتين'):
                sp = since[-2:]
            else:
                sp = list(since)
            cur = {'from': min(s[0] for s in sp), 'to': max(s[1] for s in sp), 'items': [], 'since': since}
            for s in since[:-1]:
                if s not in sp:
                    odd.append(('آية بلا فوائد مستقلة', loc, f'{s} قبل {sp}'))
            size = cur['to'] - cur['from'] + 1
            if kind and (kind in ('الآية', 'الاية')) != (size == 1) or kind in ('الآيتين', 'الايتين') and size != 2:
                odd.append(('العنوان لا يوافق عدد الآيات', loc, f"{x} {cur['from']}-{cur['to']}"))
            if groups and cur['from'] < groups[-1]['from']:
                odd.append(('رجوع في الترتيب', loc, f"{cur['from']} بعد {groups[-1]['from']}"))
            groups.append(cur)
            since = []
            continue
        if cur and (SUB.match(h) or (not cur['items'] and re.match(r'^قال تعالى: ﴿', h))) and '﴾' in x:
            q = re.search(r'﴿([^﴾]*)﴾', x).group(1)
            at = place(re.sub(r'\([٠-٩]+\)|\. \. \.', ' ', q), [y for k in sp for y in segs.get(k, [])])
            if not at and spans:
                near = locate(q, M, cur['from'] - 1)
                at = near[:2] if near and sp[0][0] <= near[0] and near[1] <= sp[-1][1] else None
            rest = x[x.index('﴾') + 1:].strip(' :.')
            if at and not rest or at and sura == 3:
                g = {'from': at[0], 'to': at[1], 'items': [], 'sub': True}
                if cur['items']:
                    groups.append(g)
                else:
                    groups[-1] = g
                cur = g
                odd.append(('قسم فرعي', loc, f"{at[0]}-{at[1]} {q[:60]}"))
                continue
            if not at:
                odd.append(('آية لم تُعرف', loc, x[:80]))
        if cur is None:
            continue
        if loc.endswith('None') or re.fullmatch(r'[*\s]+', x) or END.match(h):
            cur = None
            continue
        i = item(x, free)
        if i:
            n, to, t, labelled = i
            t = re.sub(r'^[\s.ـ–-]+', '', t)  # «١ ــ من فوائد الآية»
            want = (cur['items'][-1].get('to') or cur['items'][-1]['n']) + 1 if cur['items'] else 1
            n = NUM.get((sura, loc, n), n)
            if 'labelled' not in cur:
                cur['labelled'], cur['inner'] = labelled, 0
            new = n == want and labelled == cur['labelled']
            if not new and labelled == cur['labelled']:
                if cur['items'] and n == cur['inner'] + 1 and (n == 1 or cur['inner']):  # تعداد داخل الفائدة
                    cur['inner'] = n
                else:
                    after = upcoming(k, labelled)
                    if after == want + 1 or after is None and labelled and n > 1 and n != want:
                        odd.append(('رقم صُحّح', loc, f"{cur['from']}: {n} صوابه {want}: {x[:50]}"))
                        n, to, new = want, want, True
                    elif n == want - 1 and n > 1 and after in (want + 1, None):
                        odd.append(('رقم صُحّح', loc, f"{cur['from']}: {n} صوابه {want}: {x[:50]}"))
                        n, to, new = want, want, True
                    elif n == want + 1 or want < n <= want + 3 and labelled and after in (n + 1, None):
                        odd.append(('رقم ساقط في المطبوع', loc, f"{cur['from']}: ينتظر {want} ووجد {n}: {x[:50]}"))
                        new = True
                    elif n == want - 1 and n > 1 and after == n + 1:
                        odd.append(('رقم مكرر في المطبوع', loc, f"{cur['from']}: {n}: {x[:50]}"))
                        new = True
                    elif labelled or re.match(r'^(?:ومنها|و?من (?:هذه )?فوائد)', strip(t)):
                        odd.append(('رقم صُحّح', loc, f"{cur['from']}: {n} صوابه {want}: {x[:50]}"))
                        n, to, new = want, want, True
            if new:
                cur['inner'] = 0
                cur['items'].append({'n': n, **({'to': to} if to > n else {}), 'paras': [{'t': t, 'p': loc, 'pg': pg}]})
                continue
            if labelled == cur['labelled'] and not cur['inner']:
                odd.append(('ترقيم', loc, f"{cur['from']}: ينتظر {want} ووجد {n}: {x[:50]}"))
        if not cur['items'] and (
                re.search(r'فوائد[^﴿]{0,30}:?\W*$', h) and len(x) < 60 or len(re.sub('﴿[^﴾]*﴾|\\[[^\\]]*\\]', '', h)) < 25 and '﴿' in h):
            continue
        if not cur['items']:
            odd.append(('كلام قبل الفائدة الأولى', loc, x[:80]))
            cur['items'].append({'n': 0, 'paras': [{'t': x, 'p': loc, 'pg': pg}]})
            continue
        ps = cur['items'][-1]['paras']
        # الفقرة المنقسمة على صفحتين تُوصل
        if not ps[-1]['t']:  # الرقم في سطر ونص الفائدة في الذي يليه
            ps[-1]['t'] = x
        elif first and not re.search(r'[.؟!]["»”)\]]*$', ps[-1]['t']):
            ps[-1]['t'] += ' ' + x
        else:
            ps.append({'t': x, 'p': loc, 'pg': pg})
    start = {g['items'][0]['paras'][0]['pg'] for g in groups if g['items']}
    for p in heads:
        if p <= text[-1][2] and p >= text[0][2] and not start & {p, p + 1}:
            odd.append(('عنوان فوائد في الفهرس لا يقابله قسم', f'صفحة {p}', ''))
    for g in groups:  # المقابلة بالفهرس: آخر مقطع قبل الفوائد
        if len(index) > 20 and g['items'] and not g.pop('sub', None):
            p = g['items'][0]['paras'][0]['pg']
            near = [h for h in index if h[3] == p] + [h for h in index if h[3] < p][-1:]
            if not any(h[0] <= g['to'] <= h[1] for h in near):
                odd.append(('قسم يخالف الفهرس', g['items'][0]['paras'][0]['p'], f"{g['from']}-{g['to']} والفهرس {[h[:2] for h in near]}"))
    for g in groups:
        if g['from'] == g['to']:
            g['to'] = UPTO.get((sura, g['from']), g['to'])
        g.pop('labelled', None), g.pop('inner', None), g.pop('sub', None), g.pop('since', None)
    empty = [g for g in groups if not g['items']]
    for g in empty:
        odd.append(('قسم بلا فوائد', '', f"{g['from']}-{g['to']}"))
    return [g for g in groups if g['items']], odd, max(M[1])


def main():
    cache = sys.argv[2] if len(sys.argv) > 2 else os.path.join('/tmp', 'turath')
    os.makedirs(cache, exist_ok=True)
    for sura in map(int, sys.argv[1].split(',')):
        b = BOOKS[sura]
        groups, odd, ayat = extract(sura, cache)
        out = {'source': {'book': b.get('title') or f"تفسير القرآن الكريم: سورة {b['name']}", 'by': 'محمد بن صالح العثيمين', 'death': 1421, 'edition': b['edition'], 'turath': b['book']},
               'status': 'draft', 'surah': sura, 'groups': groups}
        f = os.path.join(ROOT, 'data/fawaid/uthaymin', f'{sura}.json')
        os.makedirs(os.path.dirname(f), exist_ok=True)
        with open(f, 'w', encoding='utf-8') as o:
            json.dump(out, o, ensure_ascii=False, indent=1)
            o.write('\n')
        have = {a for g in groups for a in range(g['from'], g['to'] + 1)}
        print(f"== {sura} {b['name']}: {len(groups)} قسمًا، {sum(len(g['items']) for g in groups)} فائدة، {len(have)}/{ayat} آية")
        print('بلا فوائد:', sorted(set(range(1, ayat + 1)) - have))
        for o in odd:
            print(*o, sep='\t')


if __name__ == '__main__':
    main()
