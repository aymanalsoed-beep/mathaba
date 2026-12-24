#!/usr/bin/env python3
"""يستخرج «من فوائد الآية» من تفسير الشيخ ابن عثيمين المطبوع، ويربط كل قسم بآياته.

المصدر: المكتبة الشاملة عبر turath.io (صفحات الكتاب من api.turath.io).
الناتج: data/fawaid/uthaymin/<سورة>.json
  { source, status, surah, groups: [{ from, to, items: [{ n, paras: [{ t, p }] }] }] }
  p موضع الفقرة في المطبوع «ج/ص»، وpg رقم الصفحة في turath (لرابط القراءة).
حواشي المحقق (تخريج الأحاديث) لا تُنقل، ونص المؤلف يُنقل كما هو.

الاستعمال: python3 -I scripts/fawaid/uthaymin.py 3 [مجلد التخزين المؤقت]
"""
import html
import json
import os
import re
import sys
import time
import urllib.request
from concurrent.futures import ThreadPoolExecutor

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
# السورة: رقم الكتاب في turath، وعدد صفحاته، واسمها كما في عزو الآيات، وعدد آياتها
BOOKS = {3: dict(book=545, pages=1207, name='آل عمران', ayat=200,
                 title='تفسير القرآن الكريم: سورة آل عمران', edition='دار ابن الجوزي، ط٣، ١٤٣٥هـ')}
DIGITS = str.maketrans('٠١٢٣٤٥٦٧٨٩', '0123456789')
HEAD = re.compile(r'^و?من فوائد (الآية|الآيتين|الآيات)\b')
# «ومن فوائد قوله تعالى: ﴿…﴾» قسم لآية واحدة داخل مقطع من آيات
SUB = re.compile(r'^و?من فوائد قول(?:ه|\s+الله)[^﴿]{0,12}﴿')
# مواضع عنوانها مفرد ومقطعها آيات: (أول المقطع، آخره): الآية المقصودة
ONE = {3: {(59, 61): (59, 59)}}
# رقم مكرر في المطبوع: (السورة، الموضع، الرقم المطبوع): الصواب
NUM = {(3, 'ج2/ص426', 4): 5}
# آيات افتتح المؤلف تفسيرها بلا علامة «•»
START = re.compile(r'^(?:ثم )?قال (?:الله )?(?:تعالى|﷿): ﴿[^﴾]*﴾ \[[^\]]+\]\.?$')
ITEM = re.compile(r'^([٠-٩]+)\s*[-–]\s*(.*)$')


def page(book, n, cache):
    f = os.path.join(cache, f'p{book}_{n}.json')
    if not os.path.exists(f):
        for i in range(4):
            try:
                req = urllib.request.Request(f'https://api.turath.io/page?book_id={book}&pg={n}&ver=3', headers={'User-Agent': 'Mozilla/5.0'})
                body = urllib.request.urlopen(req, timeout=60).read()
                break
            except OSError:
                if i == 3:
                    raise
                time.sleep(2 * (i + 1))
        with open(f, 'wb') as o:
            o.write(body)
    return json.load(open(f, encoding='utf-8'))


def lines(book, count, cache):
    """أسطر المتن مرتبة: (النص، ج/ص، رقم الصفحة في turath، أول الصفحة؟)."""
    with ThreadPoolExecutor(6) as ex:
        pages = list(ex.map(lambda n: page(book, n, cache), range(1, count + 1)))
    for n, d in enumerate(pages, 1):
        meta = json.loads(d['meta']) if isinstance(d['meta'], str) else d['meta']
        t = re.split(r'\n_{5,}\n?', d['text'])[0]
        t = html.unescape(re.sub('<[^>]+>', '', t))
        t = re.sub(r'\s*\(\^[٠-٩0-9]+\)', '', t)  # علامات حواشي المحقق
        first = True
        for x in t.split('\n'):
            x = re.sub(r'\s+', ' ', x).strip()
            if x:
                yield x, f"ج{meta['vol']}/ص{meta['page']}", n, first
                first = False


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


def main():
    sura = int(sys.argv[1])
    cache = sys.argv[2] if len(sys.argv) > 2 else os.path.join('/tmp', 'turath')
    os.makedirs(cache, exist_ok=True)
    b = BOOKS[sura]
    ref = re.compile(r'\[' + b['name'] + r':\s*([٠-٩]+)(?:\s*[-–،]\s*([٠-٩]+))?\]')
    groups, cur, since, last, odd = [], None, [], None, []
    segs, sp, hold = {}, [], None
    for x, loc, pg, first in lines(b['book'], b['pages'], cache):
        if hold:  # عنوان انقسمت آيته على صفحتين
            x, hold = hold + ' ' + x, None
        if (x.startswith('•') or SUB.match(x)) and x.count('﴿') > x.count('﴾'):
            hold = x
            continue
        if x.startswith('•') or (cur is None and START.match(x) and ref.search(x)):  # «• ثم قال تعالى: ﴿…﴾ [آل عمران: ٥]»
            r = ref.findall(x)
            if r:
                last = (int(r[-1][0].translate(DIGITS)), int((r[-1][1] or r[-1][0]).translate(DIGITS)))
                since.append(last)
                segs[last] = segments(x, last)
                cur = None
                continue
            odd.append(('سطر • بلا عزو', loc, x[:60]))
        m = HEAD.match(x)
        if m and len(x) < 60:
            if not since:  # قسم ثانٍ لفوائد الآية نفسها
                odd.append(('قسم ثانٍ للآية نفسها', loc, str(last)))
                since = [last]
            since = [ONE.get(sura, {}).get(k, k) for k in since]
            sp = since if m.group(1) != 'الآية' else since[-1:]
            cur = {'from': min(s[0] for s in sp), 'to': max(s[1] for s in sp), 'items': []}
            for s in since[:-1]:
                if s not in sp:
                    odd.append(('آية بلا فوائد مستقلة', loc, f'{s} قبل {sp}'))
            if (m.group(1) == 'الآية') != (cur['from'] == cur['to']):
                odd.append(('العنوان لا يوافق عدد الآيات', loc, f"{x} {cur['from']}-{cur['to']}"))
            groups.append(cur)
            since = []
            continue
        if cur and (SUB.match(x) or (not cur['items'] and re.match(r'^قال تعالى: ﴿', x))):
            q = re.search(r'﴿([^﴾]*)﴾', x).group(1)
            nums = [int(v.translate(DIGITS)) for v in re.findall(r'\(([٠-٩]+)\)', q)]
            at = place(re.sub(r'\([٠-٩]+\)|\. \. \.', ' ', q), [y for k in sp for y in segs.get(k, [])])
            if at:
                g = {'from': at[0], 'to': at[1], 'items': []}
                if cur['items']:
                    groups.append(g)
                else:
                    groups[-1] = g
                cur = g
                odd.append(('قسم فرعي', loc, f"{at[0]}-{at[1]} {nums or ''} {q[:60]}"))
                continue
            odd.append(('آية لم تُعرف', loc, x[:80]))
        if cur is None:
            continue
        if re.fullmatch(r'[*\s]+', x):
            cur = None
            continue
        i = ITEM.match(x)
        if i:
            n = int(i.group(1).translate(DIGITS))
            want = cur['items'][-1]['n'] + 1 if cur['items'] else 1
            n = NUM.get((sura, loc, n), n)
            if n == want:
                cur['items'].append({'n': n, 'paras': [{'t': i.group(2), 'p': loc, 'pg': pg}]})
                continue
            odd.append(('ترقيم', loc, f"{cur['from']}: ينتظر {want} ووجد {n}: {x[:50]}"))
        if not cur['items']:
            odd.append(('كلام قبل الفائدة الأولى', loc, x[:80]))
            cur['items'].append({'n': 0, 'paras': [{'t': x, 'p': loc, 'pg': pg}]})
            continue
        ps = cur['items'][-1]['paras']
        # الفقرة المنقسمة على صفحتين تُوصل
        if first and not re.search(r'[.؟!]["»”)\]]*$', ps[-1]['t']):
            ps[-1]['t'] += ' ' + x
        else:
            ps.append({'t': x, 'p': loc, 'pg': pg})
    out = {'source': {'book': b['title'], 'by': 'محمد بن صالح العثيمين', 'death': 1421, 'edition': b['edition'], 'turath': b['book']},
           'status': 'draft', 'surah': sura, 'groups': groups}
    f = os.path.join(ROOT, 'data/fawaid/uthaymin', f'{sura}.json')
    os.makedirs(os.path.dirname(f), exist_ok=True)
    with open(f, 'w', encoding='utf-8') as o:
        json.dump(out, o, ensure_ascii=False, indent=1)
        o.write('\n')
    have = {a for g in groups for a in range(g['from'], g['to'] + 1)}
    print(f"{len(groups)} قسمًا، {sum(len(g['items']) for g in groups)} فائدة، {len(have)}/{b['ayat']} آية")
    print('بلا فوائد:', sorted(set(range(1, b['ayat'] + 1)) - have))
    for o in odd:
        print(*o, sep='\t')


if __name__ == '__main__':
    main()
