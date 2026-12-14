#!/usr/bin/env python3
"""يبني أقسام مثابة المنقولة (فسر وأفنان ومرقوم ومكنز) داخل dist/ بعد بناء مثابة نفسها.

فسر وأفنان (Astro): npm ci ثم npm run build بمساره داخل مثابة (BASE=/فسر/).
مرقوم (صفحات ثابتة بروابط نسبية): scripts/assemble_site.sh، ويحتاج ملفات المصحف الخام (MUSHAF_DATA، انظر أدناه).
مكنز: يبني قاعدته من نسخة مرقوم التي في المستودع (sites/marqum/data/marqum.dump، ويحتاج PostgreSQL عبر PGHOST…)،
  ثم scripts/build_site.py وscripts/fetch_recitations.py.
ثم يُنسخ الناتج إلى dist/<المسار> ويُعالَج معالجتين:
  1. الشريط العلوي المشترك (من مشاريع يمن ← مثابة ← الأقسام) يُحقن في أول كل صفحة.
  2. خطوط صفحات المصحف تُقرأ من مجلد مثابة المشترك /fonts/pages/ بدل نسخة لكل قسم.
  3. سكربت خط القراءة المشترك (read-font.js) يُحقن في <head>، وزره «الخطوط والألوان» في الشريط العلوي.
  4. إطار عرض المصحف المشترك (public/mushaf-shell.js) يُركَّب على صفحات مصحف القسم (SHELL أدناه):
     الشريط السفلي، والفهرس، و«أكمل من حيث توقفت»، والعلامات، والتركيز، وعلامات الأرباع، والتثبيت.
     ومعه public/mushaf-tap.js: الضغط على الآية أو الكلمة، ولوحة الآية من مثابة، وتحديد الآيات.
  5. فسر يُفتح رابطه على المصحف مباشرة، وصفحته الرئيسة (السور والبحث) في /فسر/السور/ (HOME_MUSHAF).
صفحة 404 لكل قسم تبقى في مجلده، ويعرضها Cloudflare لكل رابط مفقود تحته (not_found_handling).
MUSHAF_DATA: مجلد data/mushaf-data من مستودع مرقوم (الخطوط، وملفات المجمع، ونص التجويد)؛ لا يُنقل إلى مثابة لحجمه.
الاستعمال: BASE=/ MUSHAF_DATA=… python3 scripts/sections/build.py [القسم…]
"""
import json, os, re, shutil, subprocess, sys
from pathlib import Path
from urllib.parse import quote

ROOT = Path(__file__).resolve().parents[2]
DIST = ROOT / 'dist'
BASE = os.environ.get('BASE', '/').rstrip('/') + '/'

SECTIONS = [
    # المعرّف، والمسار في مثابة، والموقع الأصلي (تحوّل إليه روابطه القديمة في المرحلة الثامنة)
    {'id': 'fasr', 'path': 'فسر', 'origin': 'https://aymanalsoed-beep.github.io/fasr/'},
    {'id': 'afnan', 'path': 'أفنان', 'origin': 'https://aymanalsoed-beep.github.io/afnan/'},
    {'id': 'marqum', 'path': 'مرقوم', 'origin': 'https://marqum.aaas.sa/', 'static': True},
    {'id': 'maknaz', 'path': 'مكنز', 'origin': 'https://aymanalsoed-beep.github.io/maknaz/', 'static': True},
]
only = sys.argv[1:]

BAR = ('<div class="mth-bar" style="background:#0F172A;color:#F8F7F4;font:14px/1.9 Zain,\'IBM Plex Sans Arabic\',system-ui,sans-serif;direction:rtl">'
       '<div style="max-width:1320px;margin:0 auto;padding:2px clamp(12px,3vw,32px);display:flex;gap:14px;align-items:center;flex-wrap:wrap">'
       '<a href="https://aaas.sa/" style="color:inherit;text-decoration:none">من مشاريع يمن</a>'
       f'<a href="{BASE}" style="color:inherit;text-decoration:none;font-weight:700">مثابة</a>'
       '<nav style="margin-inline-start:auto;display:flex;gap:14px">{links}</nav></div></div>')


# خط القراءة يختاره القارئ (public/read-font.js): يوجّه --font-naql في فسر وأفنان و--serif في مرقوم
RF = f'<script src="{BASE}read-font.js"></script>'
# المفضلة المشتركة (public/fav.js): نجمة على المصاحف المرتلة في مكنز والكتب في أفنان، وتظهر في «محفوظاتي»
RF += f'<script src="{BASE}fav.js"></script>'


# صفحات المصحف في كل قسم، وإعداد الإطار المشترك لها (انظر أول public/mushaf-shell.js)
SHELL = {
    # فسر: وجهان متقابلان، وكلماته روابط، فتُبدَّل الصفحات في مكانها (تقليب فوري وتمرير عمودي)
    'fasr': {'dir': 'صفحة', 'mode': 'swap', 'pair': True},
    # أفنان: صفحة واحدة بجانبها حاشية مربوطة بالصفحة، فالانتقال عادي مع تحميل مسبق للصفحة التالية
    'afnan': {'dir': 'مصحف', 'mode': 'nav', 'pair': False, 'vertical': False},
    # مرقوم ومكنز: المصحف تطبيق صفحة واحدة (index.html) بعارض صفحاته، فيقلّب الإطار به ويتبعه (ext).
    # مرقوم يرسم علامات التحزيب بنفسه (لكل الروايات)، فلا يضيف الإطار علامات الأرباع.
    'marqum': {'file': 'index.html', 'ext': 'marqum', 'marks': False, 'url': '#v2/{n}',
               'hide': '.bar .nav, #bnav', 'chrome': '.mth-bar, .site-h, .bar, .note, footer'},
    'maknaz': {'file': 'index.html', 'ext': 'maknaz', 'url': '#p/{n}', 'above': '#lens',
               'hide': 'header.top .ctl', 'chrome': '.mth-bar, header.top, .legend'},
}
# الوجهان المتقابلان في مرقوم ومكنز: على الشاشة العريضة، وعلى الجوال والآيباد بالعرض أيضًا
TWO_JS = "(innerWidth >= 1150 || matchMedia('(orientation: landscape) and (min-width: 640px)').matches)"


def shell_tags(sec):
    cfg = SHELL.get(sec['id'])
    if not cfg:
        return None
    conf = {k: v for k, v in cfg.items() if k not in ('dir', 'file')}
    conf.update(base=f"{BASE}{sec['path']}/{cfg.get('dir', '')}/".replace('//', '/'), root=BASE)
    if 'url' in conf:
        conf['url'] = f"{BASE}{sec['path']}/{conf['url']}"
    head = f'<link rel="stylesheet" href="{BASE}mushaf-shell.css">'
    body = (f'<script>window.MSHELL={json.dumps(conf, ensure_ascii=False)}</script>'
            f'<script src="{BASE}mushaf-shell.js" defer></script>')
    return cfg, head, body


def sites_links(current):
    out = []
    for name, href in [('مرقوم', f'{BASE}مرقوم/'), ('فسر', f'{BASE}فسر/'),
                       ('مكنز', f'{BASE}مكنز/'), ('أفنان', f'{BASE}أفنان/'), ('تعاهد', f'{BASE}تعاهد/')]:
        cur = ' aria-current="page"' if name == current else ''
        style = 'color:inherit;text-decoration:none;opacity:%s' % ('1;text-decoration:underline' if cur else '.85')
        out.append(f'<a href="{href}"{cur} style="{style}">{name}</a>')
    return ''.join(out)


def mushaf_data():
    """يربط sites/marqum/data/mushaf-data بمجلد MUSHAF_DATA إن لم يكن موجودًا."""
    link = ROOT / 'sites' / 'marqum' / 'data' / 'mushaf-data'
    if not link.exists():
        if not os.environ.get('MUSHAF_DATA'):
            sys.exit('مرقوم ومكنز يحتاجان MUSHAF_DATA: مجلد data/mushaf-data من مستودع مرقوم')
        link.symlink_to(Path(os.environ['MUSHAF_DATA']).resolve())
    return link


def build_static(sec, out):
    src = ROOT / 'sites' / sec['id']
    mushaf_data()
    if sec['id'] == 'marqum':
        subprocess.run(['bash', 'scripts/assemble_site.sh', str(out)], cwd=src, check=True)
        (out / '.nojekyll').unlink(missing_ok=True)
        # صفحات طبعة 1421 (v2) بخطوط مثابة المشتركة /fonts/pages/؛ وطبعة 1405 (v1) بخطوطها
        shutil.rmtree(out / 'fonts' / 'pages' / 'v2')
        app = out / 'app.js'
        old = 'url(fonts/pages/${lay}/p${n}.ttf)'
        t = app.read_text('utf-8')
        assert old in t, 'تغيّر تحميل خطوط الصفحات في مرقوم app.js'
        app.write_text(t.replace(old, "url(${lay === 'v2' ? '%sfonts/pages' : 'fonts/pages/' + lay}/p${n}.ttf)" % BASE), 'utf-8')
        two_pages(app, 'window.innerWidth >= 1150', 2)
    else:
        db = os.environ.get('MAKNAZ_DB', 'maknaz')
        subprocess.run(['bash', 'scripts/build.sh', db, str(ROOT / 'sites' / 'marqum' / 'data' / 'marqum.dump')], cwd=src, check=True)
        subprocess.run([sys.executable, 'scripts/build_site.py', db, '../marqum', str(out)], cwd=src, check=True)
        subprocess.run([sys.executable, 'scripts/fetch_recitations.py', str(out)], cwd=src, check=True)
        two_pages(out / 'app.js', 'innerWidth >= 1150', 3)


# أقسام يُفتح رابطها (/فسر/) على المصحف مباشرة، عند آخر صفحة قرأها القارئ (mathaba-last).
# صفحة القسم الرئيسة (السور والبحث) تنتقل إلى <القسم>/السور/، وروابطها داخل القسم تتبعها.
HOME_MUSHAF = {'fasr': 'صفحة'}


def home_to_mushaf(sec, out, base):
    idx = out / 'index.html'
    (out / 'السور').mkdir(exist_ok=True)
    shutil.move(idx, out / 'السور' / 'index.html')
    olds = {f'href="{base}"', f'href="{quote(base)}"'}
    for f in out.rglob('*.html'):
        t = f.read_text('utf-8')
        t2 = t
        for o in olds:
            t2 = t2.replace(o, f'href="{base}السور/"')
        if t2 != t:
            f.write_text(t2, 'utf-8')
    mushaf = f"{base}{HOME_MUSHAF[sec['id']]}/"
    idx.write_text(
        '<!doctype html><html lang="ar" dir="rtl"><head><meta charset="utf-8"><title>المصحف</title>'
        f'<meta http-equiv="refresh" content="0;url={mushaf}1/"><link rel="canonical" href="{mushaf}1/">'
        "<script>try{var l=JSON.parse(localStorage.getItem('mathaba-last'));var n=l&&+l.p;"
        f"location.replace('{mushaf}'+(n>0&&n<605?n:1)+'/'+location.hash)}}catch(e){{location.replace('{mushaf}1/')}}</script>"
        f'</head><body><a href="{mushaf}1/">المصحف</a> · <a href="{base}السور/">السور</a></body></html>', 'utf-8')


def two_pages(app, old, count):
    t = app.read_text('utf-8')
    assert t.count(old) == count, f'تغيّر شرط الوجهين في {app}'
    app.write_text(t.replace(old, TWO_JS), 'utf-8')


def build(sec):
    src = ROOT / 'sites' / sec['id']
    base = f"{BASE}{sec['path']}/"
    out = DIST / sec['path']
    if out.exists():
        shutil.rmtree(out)
    if sec.get('static'):
        build_static(sec, out)
    else:
        env = {**os.environ, 'BASE': base, 'SITE': os.environ.get('SITE', 'https://mathaba.aaas.sa')}
        subprocess.run(['npm', 'ci', '--no-audit', '--no-fund'], cwd=src, check=True)
        subprocess.run(['npm', 'run', 'check'], cwd=src, check=True)
        subprocess.run(['npm', 'run', 'build'], cwd=src, check=True, env=env)
        shutil.copytree(src / 'dist', out)
        shutil.rmtree(out / 'fonts' / 'pages', ignore_errors=True)

    if sec['id'] in HOME_MUSHAF:
        home_to_mushaf(sec, out, base)

    bar = BAR.replace('{links}', sites_links(sec['path']))
    fonts_from = re.compile(re.escape(base) + r'/?fonts/pages/p(\d+)\.(?:woff2|ttf)\'\)(?: format\(\'woff2\'\))?')
    shell = shell_tags(sec)
    n = m = 0
    for f in out.rglob('*.html'):
        t = f.read_text('utf-8')
        t2 = re.sub(r'(<body[^>]*>)', lambda m: m.group(1) + bar, t, count=1)
        t2 = t2.replace('</head>', RF + '</head>', 1)
        rel = f.relative_to(out).parts
        cfg = shell and shell[0]
        if cfg and (rel == (cfg['file'],) if 'file' in cfg else len(rel) == 3 and rel[0] == cfg['dir'] and rel[1].isdigit()):
            t2 = t2.replace('</head>', shell[1] + '</head>', 1).replace('</body>', shell[2] + '</body>', 1)
            m += 1
        t2 = fonts_from.sub(lambda m: f"{BASE}fonts/pages/p{m.group(1)}.ttf')", t2)
        if t2 != t:
            f.write_text(t2, 'utf-8'); n += 1
    print(f"{sec['path']}: {n} صفحة" + (f"، والإطار المشترك على {m} صفحة مصحف" if shell else ''), flush=True)
    if shell and m != (1 if 'file' in shell[0] else 604):
        sys.exit(f"{sec['path']}: صفحات المصحف {m} لا 604، تغيّر مسارها؟")


def main():
    if not DIST.exists():
        sys.exit('ابنِ مثابة أولًا (npm run build)')
    for s in SECTIONS:
        if not only or s['id'] in only:
            build(s)
    # تعاهد: متون الحفظ من مرقوم ومكنز (scripts/taahud/mutun.py)
    subprocess.run([sys.executable, str(ROOT / 'scripts' / 'taahud' / 'mutun.py'), str(DIST)], check=True)
    files = sum(1 for f in DIST.rglob('*') if f.is_file())
    size = sum(f.stat().st_size for f in DIST.rglob('*') if f.is_file())
    print(f'dist: {files} ملف، {size / 2**20:.0f} م.ب (حد Cloudflare للخطة المدفوعة ١٠٠ ألف ملف)')
    if files > 100_000:
        sys.exit('عدد الملفات تجاوز حد Cloudflare')


main()
