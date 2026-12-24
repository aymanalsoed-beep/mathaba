#!/usr/bin/env python3
"""يقسّم شرح القاضي على الدرة (الشاملة الذهبية 23373، ملف EPUB) على أبيات المتن، ويكتب ملف data/mutun/src بصيغة gen_mutun.py.
  shuruh_epub.py BOOK.epub OUT.txt
أبيات المتن مرقمة في الطبعة، فالربط بالرقم المطبوع. كل ملف page_N هو الصفحة المطبوعة N، وحواشي المصحح منفصلة فلا تدخل.
وما بين معقوفين في صلب الكلام زيادة من المصحح كما بيّن في مقدمته (ص5)، وأبقيت كما طبعت."""
import html, re, sys, zipfile

FIRST, LAST = 12, 176  # أول الشرح وآخره في المطبوع (وص177 كلام المصحح ومن أعدّ النسخة)
HARAKAT = re.compile('[\u064b-\u065f\u0670\u0640]')
VERSE = re.compile(r'^§?(\d+) ?- ?.*\*')


def pages(path):
    z = zipfile.ZipFile(path)
    for n in range(FIRST, LAST + 1):
        s = z.read(f'OEBPS/Text/page_{n}.xhtml').decode('utf-8')
        s = re.sub(r'.*?<body[^>]*>', '', s, flags=re.S)
        s = re.sub(r'<hr class="fns".*', '', s, flags=re.S)
        s = re.sub(r'<sup class="fnn">.*?</sup>', '', s, flags=re.S)
        s = re.sub(r'\s*\n\s*', ' ', re.sub(r'<h\d[^>]*>', '§', s))
        s = re.sub(r'</p>|</h\d>|<br[^>]*>|</div>', '\n', s)
        s = html.unescape(re.sub(r'<[^>]+>', '', s))
        yield n, [re.sub(r'\s+', ' ', l.replace('\u200d', '')).strip().replace('§ ', '§') for l in s.split('\n') if l.strip()]


def main(book, outp):
    items = []
    for pg, lines in pages(book):
        for l in lines:
            bare = HARAKAT.sub('', l)
            if 'الإيضاح لمتن الدرة في القراءات الثلاث للشيخ القاضي' in bare or not re.search('[ء-ي]', bare):
                continue  # رأس الصفحة وفواصل النجوم
            m = VERSE.match(l)
            items.append((pg, int(m[1]), None) if m else (pg, 0, l))
    out = ['# الإيضاح لمتن الدرة لعبد الفتاح القاضي (ت 1403) — مقسوم على الأبيات بـ scripts/shuruh_epub.py من الشاملة الذهبية 23373. الكلام بحروفه.',
           '# @p الصفحة، @v مدى الأبيات.']
    group, body, seen = [], [], set()

    def flush():
        # العنوان الذي يليه بيت لا كلام بعده: ليس من شرح ما قبله
        while body and body[-1][1].startswith('§'):
            body.pop()
        if not group:
            return
        assert body, group
        out.append(f'@p {body[0][0]}')
        out.append(f'@v {group[0]}' + (f'-{group[-1]}' if len(group) > 1 else ''))
        last, cur = body[0][0], ''
        for pg, l in body:
            l = l.lstrip('§')
            # أسطر المطبوع تُوصل حتى نهاية الجملة
            if pg != last:
                if cur: out.append(cur); cur = ''
                out.append(f'@p {pg}'); last = pg
            cur = (cur + ' ' + l).strip()
            if re.search(r'[.:؛]["\s]*$', l) and len(cur) > 60:
                out.append(cur); cur = ''
        if cur: out.append(cur)

    for pg, n, l in items:
        if n:
            if body:
                flush(); group, body = [], []
            if not group or group[-1] != n: group.append(n)
            seen.add(n)
        elif group:
            body.append((pg, l))
    flush()
    print('أبيات بلا شرح:', sorted(set(range(1, 242)) - seen) or 'لا شيء', file=sys.stderr)
    open(outp, 'w', encoding='utf-8').write('\n'.join(out) + '\n')


main(*sys.argv[1:])
