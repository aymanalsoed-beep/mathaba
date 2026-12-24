#!/usr/bin/env python3
"""يستخرج «هداية الآيات» من «أيسر التفاسير» لأبي بكر الجزائري، ويربط كل قسم بآياته.

المصدر: نسخة tafsir_api التي يقرأ منها فسر (الإصدار في sites/fasr/content/tafsir/books.json).
الناتج: data/fawaid/jazairi/<سورة>.json بشكل data/fawaid/uthaymin:
  { source, status, surah, groups: [{ from, to, items: [{ n, paras: [{ t }] }] }] }
النص كما في النسخة الرقمية؛ لم يُطابَق بمطبوع، فلا جزء ولا صفحة. والمقطع بلا «هداية» لا يُكتب له شيء.

الاستعمال: python3 -I scripts/fawaid/jazairi.py [مجلد التخزين المؤقت]
"""
import json
import os
import re
import sys
import tempfile
import urllib.request
from concurrent.futures import ThreadPoolExecutor

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
SLUG = 'abu-bakr-jabir-al-jazairi'
VER = json.load(open(f'{ROOT}/sites/fasr/content/tafsir/books.json', encoding='utf-8'))['source']['version']
URL = f'https://raw.githubusercontent.com/spa5k/tafsir_api/{VER}/tafsir/{SLUG}/%d.json'
SOURCE = {'book': 'أيسر التفاسير لكلام العلي الكبير', 'by': 'أبو بكر جابر الجزائري', 'death': 1439}
HARAKAT = re.compile(r'[\u064B-\u065F\u0670\u0640]')
HEAD = re.compile(r'^\s*(?:(?:من )?(?:هداية|هدية) (?:هذه )?[اأآل]{2,5}ي|في هذه الآيات \S+ من الهداية)')  # بصورها في الأصل: «هداية الآيات»، «من هداية هذه الآية»…
FROM = {(1, 4): 2}  # هداية ثلاث آيات ذُكرت بعد آخرها
STOP = re.compile(r'^(?:شرح الكلمات|معنى الآي|﴿[^﴾]*﴾\.?$)')  # مقطع آخر من التفسير بعد الهداية (كما في الفاتحة)
ITEM = re.compile(r'^\s*\(?([٠-٩0-9]+)\s*[-ـ–.)]+\s*(.*)$')
DIGITS = str.maketrans('٠١٢٣٤٥٦٧٨٩', '0123456789')


def load(s, cache):
    f = os.path.join(cache, f'{s}.json')
    if not os.path.exists(f):
        with urllib.request.urlopen(URL % s, timeout=60) as r, open(f, 'wb') as w:
            w.write(r.read())
    d = json.load(open(f, encoding='utf-8'))
    return d if isinstance(d, list) else d['ayahs']


def is_head(line):
    t = HARAKAT.sub('', line).strip()
    return len(t) < 45 and bool(HEAD.match(t))


def items(text):
    lines = [x.strip() for x in text.split('\n') if x.strip()]
    heads = [i for i, x in enumerate(lines) if is_head(x)]
    if not heads:
        return []
    out, on = [], True
    for x in lines[heads[0] + 1:]:
        if is_head(x):
            on = True
            continue
        if STOP.match(HARAKAT.sub('', x)):
            on = False
        if not on:
            continue
        m = ITEM.match(x)
        if m and m.group(2):
            out.append({'n': int(m.group(1).translate(DIGITS)), 'paras': [{'t': m.group(2).strip()}]})
        elif out and out[-1]['n']:
            out[-1]['paras'].append({'t': x})  # تتمة الفائدة في سطر جديد
        else:
            out.append({'n': 0, 'paras': [{'t': x}]})
    return out


def main():
    cache = sys.argv[1] if len(sys.argv) > 1 else os.path.join(tempfile.gettempdir(), 'jazairi')
    os.makedirs(cache, exist_ok=True)
    out = os.path.join(ROOT, 'data', 'fawaid', 'jazairi')
    os.makedirs(out, exist_ok=True)
    with ThreadPoolExecutor(8) as ex:
        surahs = list(ex.map(lambda s: load(s, cache), range(1, 115)))
    total, none, odd = 0, [], []
    for s, ayat in enumerate(surahs, 1):
        groups, last = [], None
        for x in ayat:
            if x['text'] == last:  # المقطع الواحد مكرر على آياته كلها
                if groups and groups[-1]['_t'] == last:
                    groups[-1]['to'] = x['ayah']
                continue
            last = x['text']
            it = items(last)
            if not it:
                none.append(f"{s}:{x['ayah']}")
                continue
            ns = [i['n'] for i in it if i['n']]
            if not ns:  # فوائد بلا أرقام في الأصل
                for k, i in enumerate(it, 1):
                    i['n'] = k
            if ns != list(range(1, len(ns) + 1)):
                odd.append(f"{s}:{x['ayah']} {ns}")
            groups.append({'from': FROM.get((s, x['ayah']), x['ayah']), 'to': x['ayah'], 'items': it, '_t': last})
        for g in groups:
            del g['_t']
            total += len(g['items'])
        with open(os.path.join(out, f'{s}.json'), 'w', encoding='utf-8') as f:
            json.dump({'source': SOURCE, 'status': 'draft', 'surah': s, 'groups': groups}, f, ensure_ascii=False, separators=(',', ':'))
            f.write('\n')
    print(f'{total} فائدة. مقاطع بلا هداية ({len(none)}): {"، ".join(none)}')
    print(f'ترقيم غير متتابع في الأصل ({len(odd)}):', *odd, sep='\n  ')


if __name__ == '__main__':
    main()
