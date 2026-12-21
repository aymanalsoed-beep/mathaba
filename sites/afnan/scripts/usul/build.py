#!/usr/bin/env python3
"""مباحث الأصول في القرآن من «الإتقان» للسيوطي (ج٣): المقدم والمؤخر، العام والخاص، المطلق والمقيد، المنطوق والمفهوم.

(المحكم والمتشابه في علم «فواتح السور» للحروف المقطعة، والمجمل والمبيّن في «روابط الآيات» من أضواء البيان،
والناسخ والمنسوخ والمشكل علمان قائمان في أفنان: فلم تُكرَّر.)
الطريقة طريقة «أحوال النزول» (scripts/nuzul/build.py): كل فقرة تذكر آية بلفظها مثالٌ عنوانه النوع.

الاستعمال: python3 scripts/usul/build.py  ← يكتب content/usul/usul.json
"""
import importlib.util
import json
import os

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
_spec = importlib.util.spec_from_file_location('nuzul_build', os.path.join(ROOT, 'scripts', 'nuzul', 'build.py'))
_nuzul = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(_nuzul)
extract = _nuzul.extract

LIB = os.path.join(ROOT, 'content', 'library', 'itqan', '3.json')
OUT = os.path.join(ROOT, 'content', 'usul')
ANWA = [
    (38, 47, 'من المقدَّم والمؤخَّر'),
    (48, 58, 'من العام والخاص'),
    (101, 103, 'من المطلق والمقيد'),
    (104, 108, 'من المنطوق والمفهوم'),
]


def main():
    out, miss = extract(ANWA, 'usul', 'usul', lib=LIB, vol='3')
    os.makedirs(OUT, exist_ok=True)
    with open(os.path.join(OUT, 'usul.json'), 'w', encoding='utf-8') as fh:
        json.dump(out, fh, ensure_ascii=False, indent=1)
        fh.write('\n')
    print(f'{len(out)} مثالًا في {len({e["anchors"][0]["s"] for e in out})} سورة؛ فقرات بلا آية معيَّنة: {miss}')


if __name__ == '__main__':
    main()
