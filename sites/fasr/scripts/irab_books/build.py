"""يستخرج كتابَي إعراب من نسخ «تراث» الكاملة آيةً آيةً، خياراتٍ للقارئ في لوحة الكلمة بجانب «الجدول» و«التفصيل»:

  darwish: «إعراب القرآن وبيانه» لمحيي الدين درويش (تراث 2163): اللغة (المفردات وصرفها)، والإعراب، والبلاغة، والفوائد.
  daas:    «إعراب القرآن الكريم» لأحمد عبيد الدعاس وصاحبيه (تراث 23584): إعراب مختصر كلمة كلمة، وقبله معاني بعض المفردات.

التنزيل:
  curl -o darwish.json https://files.turath.io/books-v3/2163.json
  curl -o daas.json https://files.turath.io/books-v3/23584.json
الاستعمال (من جذر المستودع):
  python3 -I sites/fasr/scripts/irab_books/build.py darwish darwish.json
  python3 -I sites/fasr/scripts/irab_books/build.py daas daas.json
الناتج: sites/fasr/content/<الكتاب>/<سورة>.json
  {book, status, g: [{a: [من، إلى], p: [[ج، ص]], irab: [[اللفظ، النص، [مفاتيح]]], lugha: [...], bayan, fawaid}]}
يُربط كل بند بكلماته آليًّا على ترتيب الآيات (انظر link)، وحواشي الصفحات محذوفة.
"""
import json
import os
import re
import sys

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'jadwal'))
from build import DIG, HEAD2, PARTICLE, REF_BEFORE, clean, norm, strip_pre  # noqa: E402

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..', '..', '..'))
FASR = os.path.join(ROOT, 'sites', 'fasr')
BOOKS = {
    'darwish': {'title': 'إعراب القرآن وبيانه', 'author': 'محيي الدين درويش', 'death': 1403,
                'source': 'https://app.turath.io/book/2163', 'edition': 'دار الإرشاد، حمص؛ دار اليمامة وابن كثير، دمشق وبيروت، ط٤، ١٤١٥هـ'},
    'daas': {'title': 'إعراب القرآن الكريم', 'author': 'أحمد عبيد الدعاس، أحمد محمد حميدان، إسماعيل محمود القاسم', 'death': None,
             'source': 'https://app.turath.io/book/23584', 'edition': 'دار المنير ودار الفارابي، دمشق، ط١، ١٤٢٥هـ'},
}
TITLE = re.compile(r'<span[^>]*data-type="?title"?[^>]*>(.*?)</span>', re.S)
# عناوين كُتبت في سطرها بلا وسم («الإعراب:»)، فكان ما بعدها يُلحق بالباب الذي قبله
BARE = re.compile(r'(?m)^[ \t]*(اللغة|الإعراب|الاعراب|الأعراب|البلاغة|الفوائد)[ \t]*:[ \t]*$')
# صفحات ساقطة من نسخة «تراث» سقط معها عنوان المجموعة التالية: يُثبت العنوان في أول الصفحة التي بعد السقط
# ٨/١٣٥-١٤٧ ساقطة (بقية فاطر ١١ إلى ٢٤)، وصفحة ١٤٨ تبدأ بلغة الآيات ٢٥ إلى ٢٨ وإعرابها
LOST_HEAD = {('darwish', 8, 148): '[سورة فاطر (٣٥): الآيات ٢٥ الى ٢٨]'}
KIND = {'اللغة': 'lugha', 'الإعراب': 'irab', 'الاعراب': 'irab', 'الأعراب': 'irab', 'البلاغة': 'bayan', 'الفوائد': 'fawaid'}
HARAKAT = re.compile(r'[\u064B-\u0652]')
QUOTE = {'darwish': re.compile(r'\(([^()\n]{1,150})\)'), 'daas': re.compile(r'«([^«»\n]{1,40})»')}


def items_of(text, rx, need_harakat):
    """بنود «(لفظ) كلام…»: لفظ القرآن مشكول، فما لم يُشكل أو وقع بعد «متعلّق ب» ونحوها فهو إحالة تبقى في كلام ما قبله."""
    parts = rx.split(text)
    items = [[None, parts[0].strip()]] if parts[0].strip() else []
    for i in range(1, len(parts), 2):
        w, rest = parts[i].strip(), parts[i + 1]
        prev = items[-1][1] if items else ''
        ref = items and (REF_BEFORE.search(prev) or re.search(r'(?:مثل|إعراب|إعرابها|وجملة|الجملة)\s*$', prev)
                         or (need_harakat and not HARAKAT.search(w)))
        if ref:
            items[-1][1] += f' «{w}»{rest}' if rx.pattern.startswith('«') else f' ({w}){rest}'
        else:
            items.append([w, rest.lstrip(' ،,:')])
    for it in items:
        it[1] = it[1].strip(' ،,')
    return items


def linker(keys, words):
    forms = {k: strip_pre(norm(words[k].get('plain', ''))) | {norm(words[k].get('lemma', ''))} for k in keys}
    plain = [norm(words[k].get('plain', '')) for k in keys]
    stats = {'n': 0, 'miss': 0}

    def ok(i, tok):
        return tok == plain[i] or tok in forms[keys[i]] or (len(tok) >= 3 and tok in plain[i])

    def link(items):
        out, cur = [], 0
        for word, txt in items:
            hit = []
            w0 = norm(word or '')
            if w0 in {norm(p) for p in PARTICLE}:
                if cur < len(keys) and plain[cur].startswith(PARTICLE.get(word, PARTICLE.get('ال' + w0[2:], '~'))):
                    hit = [keys[cur]]
            elif word:
                stats['n'] += 1
                toks = [t for t in (norm(x) for x in re.split(r'[\s،,\-]+', word)) if t]
                if toks:
                    order = list(range(cur, len(keys))) + list(range(0, cur))
                    i = next((i for i in order if ok(i, toks[0])), None)
                    if i is not None:
                        hit, j = [keys[i]], i
                        for t in toks[1:]:
                            if j + 1 < len(keys) and ok(j + 1, t):
                                j += 1
                                hit.append(keys[j])
                        if i >= cur:
                            cur = j + 1
                stats['miss'] += not hit
            out.append([word, txt, hit])
        return out
    return link, stats


def main(name, src):
    book = json.load(open(src, encoding='utf-8'))
    quran = json.load(open(os.path.join(FASR, 'src', 'data', 'quran.json'), encoding='utf-8'))
    words, ayat = quran['words'], quran['ayat']
    groups, cur, kind = [], None, None
    for pg in book['pages']:
        body = re.split(r'\n?_{5,}', pg.get('text') or '')[0]
        if name == 'darwish':
            body = BARE.sub(r'<span data-type="title">\1:</span>', body)
        vp = [int(str(pg.get('vol', 0)).translate(DIG) or 0), pg.get('page')]
        if (name, *vp) in LOST_HEAD:
            body = f'<span data-type="title">{LOST_HEAD[(name, *vp)]}</span>\n' + body
        pos = 0
        for m in list(TITLE.finditer(body)) + [None]:
            seg = body[pos:m.start()] if m else body[pos:]
            if cur is not None and seg.strip():
                cur['raw'].append((kind, seg))
                if vp not in cur['p']:
                    cur['p'].append(vp)
            if not m:
                break
            pos = m.end()
            t = clean(m.group(1))
            h = HEAD2.search(t.translate(DIG))
            if h:
                cur = {'s': int(h.group(1)), 'a': [int(h.group(2)), int(h.group(3) or h.group(2))], 'p': [], 'raw': []}
                groups.append(cur)
                kind = 'text'
            elif re.match(r'^\(?[٠-٩0-9]+\)?\s*سورة', t):
                cur, kind = None, None
            elif re.search(r'باب\s*$', body[max(0, m.start() - 12):m.start()]):
                # عنوان وقع في وسط الكلام وهمٌ في النسخة («سيأتي في باب البلاغة»): يبقى نصًّا
                if cur is not None:
                    cur['raw'].append((kind, ' ' + t + ' '))
            else:
                k = KIND.get(t.rstrip(':.: ').strip())
                if k:
                    kind = k
    by_s, total, miss = {}, 0, 0
    for g in groups:
        s, (a1, a2) = g['s'], g['a']
        if not (1 <= s <= 114):
            continue
        keys = [k for a in range(a1, a2 + 1) for k in ayat.get(f'{s}:{a}', {}).get('words', [])]
        if not keys:
            continue
        link, st = linker(keys, words)
        sec = {}
        for k, seg in g['raw']:
            sec.setdefault(k, []).append(seg)
        e = {'a': g['a'], 'p': g['p']}
        if name == 'darwish':
            for k in ('lugha', 'irab'):
                t = clean('\n'.join(sec.get(k, [])))
                if t:
                    e[k] = link(items_of(t, QUOTE[name], k == 'irab'))
            for k in ('bayan', 'fawaid'):
                t = clean('\n'.join(sec.get(k, [])))
                if t:
                    e[k] = t
        else:
            t = clean('\n'.join(sec.get('text', [])))
            last = max((m.end() for m in re.finditer(r'\(\s*' + str(a2).translate(str.maketrans('0123456789', '٠١٢٣٤٥٦٧٨٩')) + r'\s*\)', t)), default=0)
            its = items_of(t[last:], QUOTE[name], True)
            first = plain0 = norm(words[keys[0]].get('plain', ''))
            idx = next((i for i, x in enumerate(its) if x[0] and plain0 in strip_pre(norm(x[0].split()[0]))), 0)
            if idx:
                e['lugha'] = link(its[:idx])
            e['irab'] = link(its[idx:])
            del first
        if len(e) > 2:
            by_s.setdefault(s, []).append(e)
        total, miss = total + st['n'], miss + st['miss']
    out = os.path.join(FASR, 'content', name)
    os.makedirs(out, exist_ok=True)
    for s, g in sorted(by_s.items()):
        with open(os.path.join(out, f'{s}.json'), 'w', encoding='utf-8') as f:
            json.dump({'book': BOOKS[name], 'status': 'draft', 'g': g}, f, ensure_ascii=False, separators=(',', ':'))
    print(f'{name}: {len(groups)} مقطعًا، {len(by_s)} سورة؛ البنود {total}، لم يُربط منها {miss}', file=sys.stderr)


if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2])
