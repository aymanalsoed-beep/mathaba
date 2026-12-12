#!/usr/bin/env python3
"""يبني أقسام مثابة المنقولة (فسر وأفنان) داخل dist/ بعد بناء مثابة نفسها.

لكل قسم: npm ci ثم npm run build بمساره داخل مثابة (BASE=/فسر/)، ثم يُنسخ ناتجه إلى dist/<المسار>
ويُعالَج ثلاث معالجات:
  1. الشريط العلوي المشترك (من مشاريع يمن ← مثابة ← الأقسام) يُحقن في أول كل صفحة.
  2. خطوط صفحات المصحف تُقرأ من مجلد مثابة المشترك /fonts/pages/ بدل نسخة لكل قسم.
  3. التخفيف (SLIM): الصفحات الثقيلة التي لا يتسع لها GitHub Pages الآن تُحذف، ويحوّل 404.html
     طالبها إلى الموقع الأصلي للقسم. يزول هذا حين ننتقل إلى استضافة أوسع أو تُعرض من البيانات.
الاستعمال: BASE=/ python3 scripts/sections/build.py
"""
import json, os, re, shutil, subprocess, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
DIST = ROOT / 'dist'
BASE = os.environ.get('BASE', '/').rstrip('/') + '/'

SECTIONS = [
    # المعرّف، المسار في مثابة، الموقع الأصلي، والمجلدات المخففة (نمط glob داخل ناتج القسم)
    {'id': 'fasr', 'path': 'فسر', 'origin': 'https://aymanalsoed-beep.github.io/fasr/', 'slim': ['كلمة/*']},
    {'id': 'afnan', 'path': 'أفنان', 'origin': 'https://aymanalsoed-beep.github.io/afnan/', 'slim': ['كتاب/*/*/']},
]
only = sys.argv[1:]

BAR = ('<div class="mth-bar" style="background:#0F172A;color:#F8F7F4;font:14px/1.9 Zain,\'IBM Plex Sans Arabic\',system-ui,sans-serif;direction:rtl">'
       '<div style="max-width:1320px;margin:0 auto;padding:2px clamp(12px,3vw,32px);display:flex;gap:14px;align-items:center;flex-wrap:wrap">'
       '<a href="https://aaas.sa/" style="color:inherit;text-decoration:none">من مشاريع يمن</a>'
       f'<a href="{BASE}" style="color:inherit;text-decoration:none;font-weight:700">مثابة</a>'
       '<nav style="margin-inline-start:auto;display:flex;gap:14px">{links}</nav></div></div>')


def sites_links(current):
    out = []
    for name, href in [('مرقوم', 'https://marqum.aaas.sa/'), ('فسر', f'{BASE}فسر/'),
                       ('مكنز', 'https://aymanalsoed-beep.github.io/maknaz/'), ('أفنان', f'{BASE}أفنان/')]:
        cur = ' aria-current="page"' if name == current else ''
        style = 'color:inherit;text-decoration:none;opacity:%s' % ('1;text-decoration:underline' if cur else '.85')
        out.append(f'<a href="{href}"{cur} style="{style}">{name}</a>')
    return ''.join(out)


def build(sec):
    src = ROOT / 'sites' / sec['id']
    base = f"{BASE}{sec['path']}/"
    env = {**os.environ, 'BASE': base, 'SITE': os.environ.get('SITE', 'https://mathaba.aaas.sa')}
    subprocess.run(['npm', 'ci', '--no-audit', '--no-fund'], cwd=src, check=True)
    subprocess.run(['npm', 'run', 'check'], cwd=src, check=True)
    subprocess.run(['npm', 'run', 'build'], cwd=src, check=True, env=env)
    out = DIST / sec['path']
    if out.exists():
        shutil.rmtree(out)
    shutil.copytree(src / 'dist', out)

    removed = 0
    for pat in sec['slim']:
        for p in list(out.glob(pat)):
            if p.is_dir():
                removed += sum(1 for _ in p.rglob('*.html')); shutil.rmtree(p)
    shutil.rmtree(out / 'fonts' / 'pages', ignore_errors=True)

    bar = BAR.replace('{links}', sites_links(sec['path']))
    fonts_from = re.compile(re.escape(base) + r'/?fonts/pages/p(\d+)\.(?:woff2|ttf)\'\)(?: format\(\'woff2\'\))?')
    n = 0
    for f in out.rglob('*.html'):
        t = f.read_text('utf-8')
        t2 = re.sub(r'(<body[^>]*>)', lambda m: m.group(1) + bar, t, count=1)
        t2 = fonts_from.sub(lambda m: f"{BASE}fonts/pages/p{m.group(1)}.ttf')", t2)
        if t2 != t:
            f.write_text(t2, 'utf-8'); n += 1
    print(f"{sec['path']}: {n} صفحة، وخُفّف {removed}", flush=True)
    return {'prefix': base, 'origin': sec['origin'], 'slim': [base + re.sub(r'[/*]+$', '', p.split('*')[0]) + '/' for p in sec['slim']]}


def main():
    if not DIST.exists():
        sys.exit('ابنِ مثابة أولًا (npm run build)')
    routes = [build(s) for s in SECTIONS if not only or s['id'] in only]
    # خريطة 404: ما خُفّف يُحوَّل إلى الموقع الأصلي، وما سواه يُعرض بصفحة 404 الخاصة بقسمه
    (DIST / 'sections.json').write_text(json.dumps(routes, ensure_ascii=False), 'utf-8')


main()
