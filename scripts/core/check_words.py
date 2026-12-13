#!/usr/bin/env python3
"""يطابق كلمات كل قسم على النواة (data/core/words.tsv) ويفشل عند أي اختلاف.

النواة: سورة:آية:كلمة على مصحف حفص والعد الكوفي، مصدَّرة من قاعدة مرقوم
(scripts/core/export_words.sh). وما يُفحص هنا:

- مرقوم: صفحات طبعة 1421 (sites/marqum/web/data/v2) بموضع الكلمة (سورة، slot) ونصها.
- فسر: sites/fasr/src/data/quran.json بالمعرّف ونص الكلمة.
- أفنان: sites/afnan/src/data/quran.json بنص الآية كاملًا (كلماتها مجموعة بمسافة).
- صفحات المصحف (مثابة وفسر وأفنان): مفاتيح الكلمات في mushaf-pages.json.

الاستعمال: python3 -I scripts/core/check_words.py [جذر المستودع]
"""
import csv
import glob
import json
import os
import sys
from collections import defaultdict

ROOT = os.path.abspath(sys.argv[1] if len(sys.argv) > 1 else os.path.join(os.path.dirname(__file__), '..', '..'))
P = lambda *a: os.path.join(ROOT, *a)

core = {}            # key -> text
by_slot = {}         # (surah, slot) -> key
by_id = {}           # رقم الكلمة في مرقوم -> key
ayah_words = defaultdict(list)
with open(P('data', 'core', 'words.tsv'), encoding='utf-8') as f:
    for r in csv.DictReader(f, delimiter='\t'):
        k = r['key']
        core[k] = r['text']
        s = int(k.split(':')[0])
        by_slot[(s, float(r['slot']))] = k
        by_id[int(r['marqum_id'])] = k
        ayah_words[k.rsplit(':', 1)[0]].append(r['text'])

# اختلافات معروفة ومقبولة، مع سببها.
KNOWN = {
    # «إِلۡ يَاسِينَ» كلمتان في نص المجمع، ورسمهما في خط صفحات QPC V2 مقطع واحد،
    # فملف الصفحات يجعل الرمزين للكلمة 37:130:3، والضغط على «ياسين» يفتح الكلمة السابقة.
    ('pages', '37:130:4'),
}

errors = []


def report(site, problems, limit=10):
    if problems:
        errors.append(site)
        print(f'✗ {site}: {len(problems)} اختلاف')
        for p in problems[:limit]:
            print('   ', p)
    else:
        print(f'✓ {site}')


def check_fasr():
    path = P('sites', 'fasr', 'src', 'data', 'quran.json')
    if not os.path.exists(path):
        return print('- فسر: الملف غير موجود، تُخطّى')
    words = json.load(open(path, encoding='utf-8'))['words']
    probs = [f'{k}: النواة «{core.get(k)}» وفسر «{w["t"]}»' for k, w in words.items() if core.get(k) != w['t']]
    probs += [f'{k}: ليس في فسر' for k in core if k not in words]
    report('فسر (quran.json)', probs)


def check_afnan():
    path = P('sites', 'afnan', 'src', 'data', 'quran.json')
    if not os.path.exists(path):
        return print('- أفنان: الملف غير موجود، تُخطّى')
    ayat = json.load(open(path, encoding='utf-8'))['ayat']
    probs = []
    for a, v in ayat.items():
        want = ' '.join(ayah_words.get(a, []))
        if v['t'] != want:
            probs.append(f'{a}: نص الآية يخالف النواة')
    probs += [f'{a}: ليست في أفنان' for a in ayah_words if a not in ayat]
    report('أفنان (quran.json)', probs)


def check_marqum():
    files = glob.glob(P('sites', 'marqum', 'web', 'data', 'v2', '*.json'))
    if not files:
        return print('- مرقوم: صفحات v2 غير موجودة، تُخطّى')
    seen, probs = set(), []
    for fp in files:
        for line in json.load(open(fp, encoding='utf-8'))['l']:
            for w in line.get('k', []):
                if 's' not in w or not w.get('h'):
                    continue  # رمز رأس آية، أو كلمة ليست في حفص
                k = by_id.get(w['i'])  # i رقم الكلمة في قاعدة مرقوم
                if k is None and w.get('bas'):
                    continue  # بسملة أول السورة لا تُعدّ آية إلا في الفاتحة
                if k is None:
                    probs.append(f'({w["s"]}, {w["i"]}) «{w["h"]}»: رقم ليس له مفتاح في النواة (هل تغيّرت نسخة مرقوم؟ أعد export_words.sh)')
                    continue
                seen.add(k)
                if core[k] != w['h']:
                    probs.append(f'{k}: النواة «{core[k]}» ومرقوم «{w["h"]}»')
    probs += [f'{k}: ليس في صفحات مرقوم' for k in core if k not in seen]
    report('مرقوم (صفحات 1421)', probs)


def check_pages(label, path):
    if not os.path.exists(path):
        return print(f'- {label}: الملف غير موجود، تُخطّى')
    keys = set()
    for page in json.load(open(path, encoding='utf-8'))['pages']:
        for line in page['l']:
            for w in line.get('k', []):
                if isinstance(w[0], str):
                    keys.add(w[0])
    probs = [f'{k}: ليس في النواة' for k in sorted(keys - core.keys())]
    probs += [f'{k}: ليس في الصفحات' for k in sorted(core.keys() - keys) if ('pages', k) not in KNOWN]
    report(label, probs)


print(f'النواة: {len(core)} كلمة، {len(ayah_words)} آية')
check_marqum()
check_fasr()
check_afnan()
check_pages('صفحات مثابة', P('packages', 'mushaf', 'data', 'mushaf-pages.json'))
check_pages('صفحات فسر', P('sites', 'fasr', 'src', 'data', 'mushaf-pages.json'))
check_pages('صفحات أفنان', P('sites', 'afnan', 'src', 'data', 'mushaf-pages.json'))
sys.exit(1 if errors else 0)
