#!/usr/bin/env python3
"""تدقيق نسبة الأوجه إلى الكتب، يُشغَّل بعد build.py: python3 -I sites/fasr/scripts/jami/audit.py <السورة> [آية-آية]

ينظر في كل وجه: هل مصطلحه (حال، تمييز، بدل…) وارد في كلام كل كتاب معزو إليه؟ في الجدول والدرويش والدعاس يُنظر أولًا
في الفقرة المربوطة بالكلمة نفسها، وفي التفصيل في كلامه على الآية. ما يطبعه مواضع للمراجعة لا أخطاء مقطوع بها.
"""
import json
import os
import re
import sys
import unicodedata

HERE = os.path.dirname(os.path.abspath(__file__))
C = os.path.join(HERE, '..', '..', 'content')
DIR = {'j': 'jadwal', 'd': 'darwish', 's': 'daas'}
# المصطلح في الوجه، وما يقوم مقامه في الكتاب
TERMS = {
    'حال': 'حال|واو الحال', 'تمييز': 'تمييز', 'بدل': 'بدل', 'عطف بيان': 'عطف بيان', 'مفعول مطلق|المفعول المطلق': 'مطلق|مصدر',
    'مفعول معه': 'معه|معيه', 'مفعول لاجله|مفعول من اجله|مفعول له': 'لاجله|من اجله|مفعول له', 'مضاف اليه|بالاضافه|باضافه': 'اضاف|مضاف',
    r'(?<!خبر ال)(?<!خبر لل)مبتدا': 'مبتدا|ابتدا', 'خبر': 'خبر|اخبار', 'فاعل مرفوع': 'فاعل', 'نائب': 'نائب|نايب|لم يسم', 'صفه': 'صفه|نعت|وصف', 'صله': 'صله|صلت',
    'توكيد': 'توكيد|تاكيد|موكد', 'استئنافيه|استئناف': 'استئناف|مستانف|ابتدا|استيناف', 'تعليل': 'تعليل', 'اعتراضيه': 'اعتراض|معترض', 'تفسيريه': 'تفسير|مفسر',
    'جواب القسم': 'قسم', 'مقول': 'مقول|حيز القول|محكي', 'معطوف': 'عطف|معطوف|عاطف|مثل|كاعراب', 'استثناء': 'استثن', 'ظرف': 'ظرف|زمان|مكان', 'زائده': 'زائد|زياد|صله', 'منادي': 'مناد|ندا',
}


def norm(t):
    t = re.sub(r'\u0640|\[\^?[\d٠-٩]+\]|\*\*', '', t)
    t = ''.join(c for c in t if unicodedata.category(c) not in ('Mn', 'Lm'))
    t = re.sub('[أإآٱ]', 'ا', t).replace('ى', 'ي').replace('ة', 'ه')
    return ' '.join(re.sub(r'[^\u0621-\u064a]+', ' ', t).split())


s = sys.argv[1]
lo, hi = (int(x) for x in sys.argv[2].split('-')) if len(sys.argv) > 2 else (1, 999)
data = json.load(open(os.path.join(C, 'jami', f'{s}.json'), encoding='utf-8'))['a']
word, ayah = {}, {}
for k, d in DIR.items():
    for g in json.load(open(os.path.join(C, d, f'{s}.json'), encoding='utf-8'))['g']:
        full = norm(' '.join((x[0] or '') + ' ' + x[1] for x in g.get('irab') or []))
        for a in range(g['a'][0], g['a'][1] + 1):
            ayah[k, a] = full
        for x in g.get('irab') or []:
            for w in x[2]:
                word[k, w] = word.get((k, w), '') + ' ' + norm((x[0] or '') + ' ' + x[1])
for y in json.load(open(os.path.join(C, 'irab', f'{s}.json'), encoding='utf-8'))['ayat']:
    if y.get('tafseel'):
        ayah['t', int(y['id'].split(':')[1])] = norm(y['tafseel']['text'])
n = 0
for a, d in data.items():
    if not lo <= int(a) <= hi:
        continue
    for kind in 'wj':
        for r in d[kind]:
            for y in r['y']:
                # ما بعد أول فاصلة تفصيل قد ينفرد به بعضهم، فالعبرة بصدر العبارة
                head = norm(re.split('[،.]', y['t'])[0])
                for k in y['b']:
                    for t, alt in TERMS.items():
                        if not re.search(rf'(?:^| )[وفبال]*?(?:{t})', head):
                            continue
                        near = ' '.join(word.get((k, f'{s}:{a}:{w}'), '') for w in r['k']).strip()
                        hay = near if kind == 'w' and near and k != 'd' else ayah.get((k, int(a)), '') + (' ' + ayah.get((k, int(a) + 1), '') if k == 't' else '')
                        if not re.search(alt, hay):
                            n += 1
                            print(f"{s}:{a} {kind.upper()} {r['k'][0]}-{r['k'][-1]} [{k}] {y['t'][:60]}  <<{near[:90]}")
                        break
print(n, 'موضعًا للمراجعة: المصطلح')

# الكتاب المعزو إليه وجه في كلمة: هل ذكر الكلمة أصلًا؟ رؤوس الآية في التفصيل (بين **) لا تعد ذكرًا
bare = lambda t: re.sub('[اءئؤوي]', '', t)
text = {}
for l in open(os.path.join(HERE, '..', '..', '..', '..', 'data', 'core', 'words.tsv'), encoding='utf-8'):
    c = l.rstrip('\n').split('\t')
    if c[0].startswith(s + ':'):
        text[c[0]] = bare(norm(c[3]))
for y in json.load(open(os.path.join(C, 'irab', f'{s}.json'), encoding='utf-8'))['ayat']:
    if y.get('tafseel'):
        x = y['tafseel']
        ayah['t', int(y['id'].split(':')[1])] = norm(re.sub(r'\*\*.*?\*\*', ' ', x['text']) + ' ' + ' '.join(f['text'] for f in x.get('footnotes') or []))
m = 0
for a, d in data.items():
    if not lo <= int(a) <= hi:
        continue
    for r in d['w']:
        for k in sorted({b for y in r['y'] for b in y['b']}):
            ids = [f'{s}:{a}:{w}' for w in r['k']]
            if any((k, w) in word for w in ids):
                continue
            hay = bare(ayah.get((k, int(a)), '') + (' ' + ayah.get((k, int(a) + 1), '') if k == 't' else ''))
            forms = {f for w in ids for f in (text[w], re.sub('^ف?[بلك]?', '', text[w]), re.sub('(هم|ه|ك|ن|كم|ه|ن)$', '', text[w]))}
            if not any(len(f) > 1 and f in hay for f in forms) and any(len(text[w]) > 1 for w in ids):
                m += 1
                print(f"{s}:{a} W {r['k'][0]}-{r['k'][-1]} [{k}] {' '.join(text[w] for w in ids)}")
print(m, 'موضعًا للمراجعة: ذكر الكلمة')
