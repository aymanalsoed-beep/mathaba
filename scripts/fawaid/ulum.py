#!/usr/bin/env python3
"""يستخرج «فوائد علوم القرآن» من «الإتقان» و«البرهان»: ما عنونه المؤلف نفسه بـ«فائدة» أو «لطيفة» أو «تنبيه».

المصدر: نصا الكتابين في مكتبة أفنان (sites/afnan/content/library/).
الناتج: data/fawaid/ulum.json: [{ id, book, type, topic, t, more, v, p }]
  topic عنوان الموضع في فهرس الكتاب، وv/p الجزء والصفحة في المطبوع، وmore: للفائدة تتمة في الكتاب لم تُنقل هنا.
النص بلفظه: يُنقل من أول الفائدة إلى العنوان التالي، ويوقف عند نهاية الفقرة إن طال (LIMIT).

الاستعمال: python3 -I scripts/fawaid/ulum.py
"""
import json
import os
import re

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
LIB = f'{ROOT}/sites/afnan/content/library'
HARAKAT = re.compile(r'[\u064B-\u065F\u0670\u0640]')
START = re.compile(r'^(فائدة|لطيفة|تنبيه)\s*[:.]?$')
# أول باب جديد: ما بعده ليس من الفائدة
STOP = re.compile(r'^(فائدة|فوائد|لطيفة|لطائف|تنبيه|تنبيهات|فصل|مسألة|قاعدة|قواعد|ضابط|فرع|خاتمة|تذنيب|النوع|الأول|الثاني|القسم|ذكر)\b.{0,40}$')
LIMIT, MIN = 520, 60
LAST = re.compile(r'[.؟!»)\]﴾]$')


def plain(s):
    return HARAKAT.sub('', s).strip()


def main():
    out = []
    for book in ('burhan', 'itqan'):
        meta = json.load(open(f'{LIB}/{book}/meta.json', encoding='utf-8'))
        lines, heads = [], []
        for v in meta['volumes']:
            for pg in json.load(open(f"{LIB}/{book}/{v['v']}.json", encoding='utf-8')):
                topics = [t['t'] for t in meta['toc'] if t['v'] == v['v'] and t['p'] == pg['p']]
                lines.append(('page', topics, v['v'], pg['p']))
                lines += [('line', x.strip(), v['v'], pg['p']) for x in pg['t'].split('\n') if x.strip()]
        topic, n = '', 0
        for i, (kind, x, v, p) in enumerate(lines):
            if kind == 'page':
                topic = next((t for t in reversed(x) if t.startswith('النوع')), topic)
                continue
            m = START.match(plain(x).removeprefix('## '))
            if not m:
                continue
            paras, size, more = [], 0, False
            page = p
            for k2, y, _, _ in lines[i + 1:]:
                if k2 == 'page':
                    if paras and not LAST.search(paras[-1]):
                        paras[-1] += '\u0000'  # الفقرة موصولة في الصفحة التالية
                    continue
                if y.startswith('## ') or STOP.match(plain(y)):
                    break
                if paras and paras[-1].endswith('\u0000'):
                    paras[-1] = paras[-1][:-1] + ' ' + y
                    size += len(plain(y))
                    continue
                if size and size + len(plain(y)) > LIMIT:
                    more = True
                    break
                paras.append(y)
                size += len(plain(y))
            text = '\n'.join(q.rstrip('\u0000') for q in paras).strip()
            if len(plain(text)) < MIN:
                continue
            n += 1
            out.append({'id': f'{book}-{n}', 'book': book, 'type': m.group(1), 'topic': topic, 't': text, **({'more': True} if more else {}), 'v': v, 'p': page})
        print(book, n)
    with open(f'{ROOT}/data/fawaid/ulum.json', 'w', encoding='utf-8') as f:
        f.write('[\n' + ',\n'.join(json.dumps(x, ensure_ascii=False) for x in out) + '\n]\n')


if __name__ == '__main__':
    main()
