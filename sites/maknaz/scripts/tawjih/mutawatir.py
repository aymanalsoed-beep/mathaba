#!/usr/bin/env python3
"""توجيه القراءات المتواترة: خلاصة لكل موضع، ثم نصوص أهل التوجيه كاملة بحروفها.
المدخل: data/tawjih-mt/src/{سورة}.txt (الخلاصات وتعيين النصوص)، وكتب المصادر ملفات turath:
  https://files.turath.io/books-v3/<id>.json  (المعرّفات في SOURCES)
والمخرج: data/tawjih-mt/{سورة}.json

صيغة ملف السورة:
  @ مصدر أول آخر        مدى صفحات السورة في الملف (فهارس pages)
  [س:آ:ك س:آ:ك]          مواضع المسألة
  = س:آ:ك س:آ:ك > س:آ:ك   كلمات توجيهها هو توجيه كلمة في سورة سابقة (قبل المسائل)
  خ: الخلاصة
  مصدر رقم               نص المصدر: رقم قطعته في السورة (أو مدى: 9-10)
  مصدر رقم | من | إلى    بعض القطعة: من هذه العبارة، إلى ما قبل تلك (بلا تشكيل، وأيهما خلا فالطرف)
ملف الأصول usul.txt مثله، إلا أن مفاتيح المسألة عناوين قواعد data/usul (أو اسم الباب) وبينها «؛»، وقد تكون كلمات
س:آ:ك؛ والعنوان يتكرر في مسألتين، و«> س:آ:ك» مع الخلاصة: كلام آخر لهم في هذه الكلمة؛ وبعد @ «- -» أي الكتاب كله.
و«hasanin 347 348» حاشيتا د. محمد الحسانين على الوافي بترقيمهما (f10 من قسم الفرش)، من ملفي wafi-usul-notes.json
وwafi-farsh-notes.json في مجلد المصادر.
النصوص من متن الكتاب وحده بلا حواشي المحقق؛ ولا يُحذف منها إلا أرقام الحواشي وعلامات اللوحات.

  python3 -I scripts/tawjih/mutawatir.py <مجلد ملفات turath> 018 [--list مصدر]"""
import json, os, re, sys

HERE = os.path.dirname(os.path.abspath(__file__))
DATA = os.path.join(HERE, '..', '..', 'data', 'tawjih-mt')
# مرتبة على الوفيات؛ split يقسم متن السورة إلى قطع عند أول كلام المؤلف على كل حرف (على نص بلا تشكيل)
SOURCES = {
    'azhari': dict(id=8229, title='معاني القراءات', author='أبي منصور الأزهري', short='الأزهري', death=370, vols=True,
                   edition='مركز البحوث بكلية الآداب، جامعة الملك سعود', split=r'(?m)^\s*و?قول[هُ]+ ج[لَّ]+'),
    'ibnkh': dict(id=26140, title='الحجة في القراءات السبع', author='ابن خالويه', short='ابن خالويه', death=370,
                  editor='عبد العال سالم مكرم', edition='دار الشروق', split=r'(?m)^\s*قوله تعالى'),
    'irab': dict(id=31, title='إعراب القراءات السبع وعللها', author='ابن خالويه', short='ابن خالويه', death=370, vols=True,
                 editor='عبد الرحمن العثيمين', edition='مكتبة الخانجي', split=r'(?m)^[٠-٩]+ ?-'),
    'farisi': dict(id=35101, title='الحجة للقراء السبعة', author='أبي علي الفارسي', short='أبو علي الفارسي', death=377, vols=True,
                   editor='بدر الدين قهوجي وبشير جويجاتي', edition='دار المأمون للتراث', split=r'\[[ء-ي ]+: ?[٠-٩،\- ]+\]'),
    'zanjala': dict(id=5531, title='حجة القراءات', author='ابن زنجلة', short='ابن زنجلة', death=403, about=True,
                    editor='سعيد الأفغاني', edition='دار الرسالة', split=r'(?m)^﴿|(?<=\s)﴿[^﴾ ]+ [^﴾]{3,200}﴾[٠-٩ و]*\s*و?قرأ\s', split18=r'(?m)^﴿'),
    'kashf': dict(id=1271, title='الكشف عن وجوه القراءات السبع وعللها وحججها', author='مكي بن أبي طالب', short='مكي', death=437, vols=True,
                  editor='محيي الدين رمضان', edition='مؤسسة الرسالة', split=r'«[٠-٩]+(?:[-، ]+[٠-٩]+)*»\s*(?:قوله|وقوله)',
                  splitusul=r'(?<![﴿﴾ء-ي] )«[٠-٩]+»\s*(?=[ء-ي])'),
    'ithaf': dict(id=10010, title='إتحاف فضلاء البشر في القراءات الأربعة عشر', author='البنا الدمياطي', short='البنا', death=1117,
                  edition='دار الكتب العلمية', split=r'واختلف في', splitusul=r'(?m)^(?=.)'),
    'hadi': dict(id=8650, title='الهادي شرح طيبة النشر', author='محمد سالم محيسن', short='محيسن', death=1422, vols=True,
                 edition='دار الجيل', split=r'قال ابن الجزر[يى]\s*:', start='لمعنى:', splitusul=r'(?m)^(?=.)'),
}
# حاشية معاصرة على «الوافي في شرح الشاطبية» للقاضي، بترقيم حواشيها لا بصفحات مطبوعة
HASANIN = dict(title='تحبير الوافي في شرح الشاطبية', author='د. محمد بن عبد الله الحسانين', short='محمد الحسانين')
TITLE = re.compile(r'<span data-type="title"[^>]*>(.*?)</span>', re.S)
DIAC = re.compile('[\u064b-\u0652\u0670\u0640]')
LET = 'ء-ي\u064b-\u0652'
# حواشٍ للمحقق دخلت في المتن في النسخة الرقمية: (أولها، أول ما بعدها من المتن أو None إلى آخر القطعة)
LEAKS = {'irab': [('- الإسراء؛ آية', 'وفيها وجه ثالث'), ('(١ - ١) عبارة قلقة', None),
                  ('- أنشدها ابن السيرافى', 'مسجدا ولو مثل'), ('- وفى الصحاح للجوهرى', 'اللفظ، ألا ترى أن الأمر')]}

# في «إعراب القراءات»: حواشٍ في ذيل الصفحة بعد <hr>، وقد تأتي بلا فاصل: سطر يبدأ بـ«- » بعد فراغ، أو برقم الحاشية الأولى
IRAB_NOTES = re.compile(r'<hr>|\n\s*\n\s*\n\s*-\s|\n\s*\(١ ?- ?١\)\s|\n\s*\(\^?١\)\s+(?=سورة|ديوانه|رأى|فى الأصل|أسباب|قراءة|السبعة)')

ITHAF_NEXT = re.compile(r'(?<=[.؟!])\n(?!و?وافق)|(?<=\s)"?(?:و"?أمال"? |وعن(?!ه تلهى)|"وعن"|وعن:|وأدغم |وتقدم |ومر |وسبق |ونقل |وأبدل |ووقف |(?<!هنا )وسهل |وفتح ياء |و?أثبت |و"?قرأ"? ")')

QUOTED = re.compile(r'(?:قول[هت]ا?|قولهم|قبل[هها]+|بعد[هها]+|يقل|قال|فقال|يقول|تقول|فصارت?|وبين|إلى|مثل|أي|هو|هي|في|من|على|عز|تعالى|جل|﴾ و)[ :]*\s*$')


def hasanin(folder, notes):
    out = []
    for n in notes:
        f = 'wafi-farsh-notes.json' if n[0] == 'f' else 'wafi-usul-notes.json'
        t = json.load(open(os.path.join(folder, f), encoding='utf-8'))[n.lstrip('f')]
        out.append({'src': 'hasanin', 'note': int(n.lstrip('f')), 'text': re.sub(r'\s+', ' ', re.sub(r'^\s*\(\)\s*', '', t)).strip()}
                   | ({'part': 'farsh'} if n[0] == 'f' else {}))
    return out


def bare(t):
    """النص بلا تشكيل، ومع كل حرف موضعه في الأصل"""
    ix = [n for n, c in enumerate(t) if not DIAC.match(c)]
    return ''.join(t[n] for n in ix), ix + [len(t)]


SURA_END = re.compile(r'\s*(?:[٠-٩]+\s*-\s*سورة\s[^\n]{0,40}|\[[^\[\]]{0,25}(?:آخر|الكلام|تم)[^\[\]]{0,30}سورة[^\]]*\][\s\S]{0,120}|(?:\(والله أعلم\)\s*)?\(?تمت سورة[\s\S]{0,120})\s*$')


def find(t, phrase, at=0):
    b, ix = bare(t)
    k = next((i for i, x in enumerate(ix) if x >= at), 0)
    n = b.find(phrase, k)
    if n < 0:  # العبارة مقسومة على سطرين، أو فيها رقم حاشية
        m = re.compile(r'(?:\s*\(\^[٠-٩]+\))?\s+'.join(map(re.escape, phrase.split()))).search(b, k)
        n = m.start() if m else -1
    if n < 0: raise SystemExit(f'لم توجد العبارة: {phrase!r} في: {b[:80]}')
    return ix[n]


class Book:
    def __init__(self, folder, sid, a, z, sura=0):
        self.sid, self.src, self.sura = sid, SOURCES[sid], sura
        pages = json.load(open(os.path.join(folder, f"{self.src['id']}.json"), encoding='utf-8'))['pages'][a:z]
        self.t, self.pos = '', []
        for p in pages:
            x = re.split(r'\n_{5,}', p['text'])[0]
            m = sid == 'irab' and IRAB_NOTES.search(bare(x)[0])
            if m: x = x[:bare(x)[1][m.start()]]
            x = re.sub('<[^>]+>', '', TITLE.sub(lambda m: '\n' if sura == 'usul' and sid == 'kashf' else m[1], x))
            self.pos.append((len(self.t), p.get('vol'), p.get('page')))
            self.t += x + ('\n' if x.rstrip()[-1:] in '.:؟!﴾' else ' ')
        b, ix = bare(self.t)
        st = [ix[m.start()] for m in re.finditer(self.src.get(f'split{sura}', self.src['split']), b)]
        if sid == 'zanjala' and sura not in (1, 2, 3, 18):  # هذه السور عُيّنت قطعها قبل هذا الضبط
            b0 = [m.start() for m in re.finditer(self.src['split'], b)]
            keep = []
            for n in b0:  # آية مستشهد بها في أول السطر، أو آية ذكرت في سطرين، ليست رأس مسألة
                if QUOTED.search(b[:n]) or keep and 'قرأ' not in b[keep[-1]:n]: continue
                keep.append(n)
            st = [ix[n] for n in keep]
        self.segs = list(zip(st, st[1:] + [len(self.t)]))

    def page(self, off):
        return [p for p in self.pos if p[0] <= off][-1]

    def cut(self, spec, start='', end=''):
        n = [int(x) for x in spec.split('-')]
        a, z = self.segs[n[0]][0], self.segs[n[-1]][1]
        t = self.t[a:z]
        i = find(t, start) if start else 0
        if not start and self.src.get('start') and self.sura != 'usul':  # ما بعد بيت الطيبة
            if self.src['start'] in bare(t)[0]:
                i = find(t, self.src['start']); i += t[i:].index(':') + 1
                while t[i].isspace(): i += 1
            else:  # موضع في الهادي بلا كلمة «المعنى»
                i = find(t, 'اختلف القراء')
        j = find(t, end, i + 1) if end else self.stop(t, i)
        while j > i and t[j - 1].isspace(): j -= 1
        p, q = self.page(a + i), self.page(a + j - 1)
        e = {'src': self.sid, 'page': int(p[2])}
        if self.src.get('vols'): e['vol'] = int(p[1])
        if q[2] != p[2]: e['to'] = int(q[2])
        e['text'] = self.clean(t[i:j])
        return e

    def stop(self, t, i):
        """الإتحاف: ينتهي الكلام على الحرف حيث يبدأ الكلام على غيره"""
        b, ix = bare(t)
        m = self.sid == 'ithaf' and self.sura != 'usul' and ITHAF_NEXT.search(b, ix.index(i) + 50)
        return ix[m.start()] if m else len(t)

    def clean(self, t):
        for a, z in LEAKS.get(self.sid, []):
            if a in bare(t)[0]:
                i = find(t, a)
                t = t[:i] + (t[find(t, z, i):] if z else '')
        t = re.sub(r'\s*\(\^[٠-٩]+\)', '', t)
        # الأزهري: نقاط موضع البياض في المخطوط ورقم حاشيته
        if self.sid == 'azhari': t = re.sub(r'(?:\s*\.){6,}\s*$', '.', t).replace('[...] (١)', '[...]')
        if self.sid in ('hadi', 'farisi', 'ibnkh'): t = re.sub(r'\s*«[٠-٩]+»', '', t)
        if self.sid == 'ibnkh':
            t = re.sub(r'\s+و?من سورة:?\s[^.\n]{0,45}$', '', t)  # عنوان السورة التالية
            t = re.sub(r' [٠-٩](?=\s*(?:[.؟]|$))', '', t)
        if self.sid == 'ithaf': t = re.sub(rf'(?<=[{LET}"])[٠-٩]+', '', t)
        if self.sid == 'irab':
            t = re.sub(r'^[٠-٩]+ ?-\s*', '', t)
            t = re.sub(r'\s*/\s*', ' ', t).replace('» ٢ ', '» ')
        if self.sid == 'farisi': t = re.sub(r'^\[[ء-ي\u064b-\u0652 ]+: ?[٠-٩،\- ]+\]\s*', '', t)
        # أرقام فقرات «الكشف» (لا أرقام الآيات): فقرة جديدة
        if self.sid == 'kashf': t = re.sub(rf'(^|[.)\]]\s*)«[٠-٩]+»\s*(?=و?[{LET}]*ق[{LET}]*و[{LET}]*ل|و[{LET}]*ح[{LET}]*ج)', lambda m: m[1].rstrip() + '\n', t)
        if self.sid == 'zanjala': t = re.sub(r'/\s*([^/\n]+?)\s*/', r'«\1»', t)
        t = re.sub(r'\s*(?:\* ?){3}\s*', '\n', t)
        b, ix = bare(t)
        m = SURA_END.search(b)  # خاتمة السورة وعنوان التالية
        if m: t = t[:ix[m.start()]]
        t = t.replace('*', ' ')
        t = re.sub(r'[ \t]+', ' ', t)
        t = re.sub(r' +([،؛:؟]|\.(?!\.))', r'\1', t)
        t = re.sub(r'(?<!\.)\.\.(?!\.)', '.', t)
        # سطر انقطع في وسط الجملة يوصل بما بعده، إلا الشعر
        out = []
        for l in re.split(r'\s*\n\s*', t.strip()):
            if out and out[-1][-1:] not in '.؟!﴾' and '...' not in out[-1] + l and '…' not in out[-1] + l: out[-1] += ' ' + l
            else: out.append(l)
        return re.sub('[\\s\u0652،]+$', '', '\n'.join(out))


def parse(path, usul=False):
    books, items, refs = {}, [], {}
    for n, l in enumerate(open(path, encoding='utf-8'), 1):
        l = l.strip()
        if not l or l.startswith('#'): continue
        if l.startswith('@'):
            _, sid, a, z = l.split(); books[sid] = (0, None) if a == '-' else (int(a), int(z))
        elif l.startswith('='):
            ks, to = l[1:].split('>')
            refs.update({k: to.strip() for k in ks.split()})
        elif l.startswith('['): items.append({'keys': [k.strip() for k in l.strip('[]').split('؛')] if usul else l.strip('[]').split(), 'khulasa': '', 'use': []})
        elif l.startswith('خ:'): items[-1]['khulasa'] = l[2:].strip()
        else:
            if l.startswith('> '): items[-1]['ref'] = l[2:].strip(); continue
            head, *cut = [x.strip() for x in l.split('|')]
            sid, seg = head.split(maxsplit=1)
            items[-1]['use'].append((sid, seg, *cut))
    return books, items, refs


def main():
    folder, sura = sys.argv[1], sys.argv[2]
    usul = sura == 'usul'
    ranges, items, refs = parse(os.path.join(DATA, 'src', f'{sura}.txt'), usul)
    # «farisi@2»: قطع الفارسي في سورة البقرة، لما تكلم عليه في سورة قبل هذه
    books = {sid: Book(folder, sid.split('@')[0], *r, sura if usul else int(sid.partition('@')[2] or sura)) for sid, r in ranges.items()}
    if '--list' in sys.argv:
        b = books[sys.argv[sys.argv.index('--list') + 1]]
        for i, (a, z) in enumerate(b.segs): print(i, b.page(a)[1:], bare(b.t[a:z])[0][:160].replace('\n', ' '))
        return
    out = []
    order = [*SOURCES, 'hasanin']
    for it in items:
        tx = [e for u in it['use'] for e in (hasanin(folder, u[1].split()) if u[0] == 'hasanin' else [books[u[0]].cut(*u[1:])])]
        tx.sort(key=lambda e: order.index(e['src']))
        out.append({'keys': it['keys']} | ({'ref': it['ref']} if 'ref' in it else {}) | ({'khulasa': it['khulasa']} if it['khulasa'] or 'ref' not in it else {}) | {'texts': tx})
    used = [s for s in SOURCES if any(e['src'] == s for i in out for e in i['texts'])]
    src = {s: {k: v for k, v in SOURCES[s].items() if k in ('title', 'author', 'short', 'death', 'about', 'editor', 'edition')}
           | {'url': f"https://app.turath.io/book/{SOURCES[s]['id']}"} for s in used}
    if any(e['src'] == 'hasanin' for i in out for e in i['texts']): src['hasanin'] = HASANIN
    f = os.path.join(DATA, f'{sura}.json')
    json.dump({'surah': sura if usul else int(sura), 'sources': src, 'items': out} | ({'refs': refs} if refs else {}), open(f, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
    print(f'{len(out)} مسألة، {sum(len(i["texts"]) for i in out)} نصًّا، {sum(len(i["keys"]) for i in out)} كلمة، {len(refs)} إحالة')


if __name__ == '__main__':
    main()
