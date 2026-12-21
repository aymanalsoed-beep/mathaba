#!/usr/bin/env python3
"""توجيه القراءات الشاذة من «المحتسب» لابن جني (تراث 8660، ط المجلس الأعلى).

الاستعمال:
    curl -o /tmp/8660.json https://files.turath.io/books-v3/8660.json
    python3 -I scripts/tawjih/muhtasab.py /tmp/8660.json

يقسم نص الكتاب على مواضعه: كل موضع يبدأ بـ«ومن ذلك» (أو ما في معناه) ويحمل
حاشية «سورة كذا: رقم»، وفيه كلام ابن جني بعد «قال أبو الفتح». ثم يحدد كلمات
الموضع في الآية (s:a:w) بمطابقة اللفظ المقتبس، ويربطه بقراءات «معجم القراءات»
(data/shawadh) في تلك الكلمات. الناتج data/tawjih/muhtasab.json.
النص يُنقل كما هو من تراث؛ تُحذف منه أرقام الحواشي وعلامات أوراق المخطوط فقط.
"""
import json, os, re, sys, difflib

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..')
REPO = os.path.join(ROOT, '..', '..')
AR_DIG = str.maketrans('٠١٢٣٤٥٦٧٨٩', '0123456789')

SURAHS = None


def surah_names():
    """أسماء السور من ملفات الشواذ (title: «سورة البقرة»)، مع صيغ بديلة يستعملها المحقق."""
    names = {}
    for f in os.listdir(os.path.join(ROOT, 'data', 'shawadh')):
        if f.endswith('.json'):
            d = json.load(open(os.path.join(ROOT, 'data', 'shawadh', f), encoding='utf-8'))
            names[norm(d['title'].replace('سورة', '', 1))] = d['surah']
    extra = {'ال عمران': 3, 'الانعام': 6, 'الاعراف': 7, 'التوبه': 9, 'براءه': 9, 'الاسراء': 17, 'بني اسرائيل': 17,
             'المومنون': 23, 'المومنين': 23, 'غافر': 40, 'المومن': 40, 'فصلت': 41, 'حم السجده': 41, 'السجده': 32,
             'الدهر': 76, 'الانسان': 76, 'عم': 78, 'النبا': 78, 'المطففين': 83, 'التطفيف': 83, 'الانشقاق': 84,
             'الانفطار': 82, 'الاعلي': 87, 'البينه': 98, 'لم يكن': 98, 'الزلزله': 99, 'الزلزال': 99, 'الشرح': 94,
             'الانشراح': 94, 'المسد': 111, 'تبت': 111, 'اللهب': 111, 'الاخلاص': 112, 'الصف': 61, 'التحريم': 66,
             'القلم': 68, 'ن': 68, 'المعارج': 70, 'الحاقه': 69, 'الرحمن': 55, 'الواقعه': 56, 'الحديد': 57,
             'المجادله': 58, 'الحشر': 59, 'الممتحنه': 60, 'الجمعه': 62, 'المنافقون': 63, 'التغابن': 64,
             'الطلاق': 65, 'الملك': 67, 'نوح': 71, 'الجن': 72, 'المزمل': 73, 'المدثر': 74, 'القيامه': 75,
             'المرسلات': 77, 'النازعات': 79, 'عبس': 80, 'التكوير': 81, 'البروج': 85, 'الطارق': 86, 'الغاشيه': 88,
             'الفجر': 89, 'البلد': 90, 'الشمس': 91, 'الليل': 92, 'الضحي': 93, 'التين': 95, 'العلق': 96,
             'القدر': 97, 'العاديات': 100, 'القارعه': 101, 'التكاثر': 102, 'العصر': 103, 'الهمزه': 104,
             'الفيل': 105, 'قريش': 106, 'الماعون': 107, 'الكوثر': 108, 'الكافرون': 109, 'النصر': 110,
             'الفلق': 113, 'الناس': 114, 'ص': 38, 'ق': 50, 'يس': 36, 'طه': 20, 'الحج': 22, 'النور': 24}
    extra.update({'فاتحه الكتاب': 1, 'عسق': 42, 'المنافقين': 63, 'المعارج وسوره نوح': 70, 'عم يتسالون': 78,
                  'الم نشرح': 94, 'ارايت': 107, 'الفلق والناس': 113})
    names.update({norm(k): v for k, v in extra.items()})
    return names


DIAC = re.compile('[\u0610-\u061A\u064B-\u065F\u0670\u06D6-\u06ED\u0640]')


def norm(t):
    t = DIAC.sub('', t)
    t = re.sub('[ٱأإآ]', 'ا', t).replace('ى', 'ي').replace('ة', 'ه').replace('ؤ', 'و').replace('ئ', 'ي').replace('ء', '')
    return re.sub(r'\s+', ' ', re.sub(r'[^\u0621-\u064A ]', ' ', t)).strip()


def load_words():
    ws = {}
    for line in open(os.path.join(REPO, 'data', 'core', 'words.tsv'), encoding='utf-8'):
        k, _, _, t = line.rstrip('\n').split('\t')
        if k == 'key': continue
        s, a, w = map(int, k.split(':'))
        ws.setdefault((s, a), []).append((k, norm(t)))
    return ws


START = re.compile(r'^(?:ومن ذلك|ومنه|ومن ذاك)\b')
QUOTE = re.compile(r'"([^"]{1,400})"([٠-٩]+)?')
FOLIO = re.compile(r'\s*"[٠-٩]+[وظ]"\s*')
FNREF = re.compile(r'(?<=[^\s٠-٩])[٠-٩]{1,2}(?=[\s.،؛:؟!)\]»"]|$)')
SREF = re.compile(r'سورة ([^:\n]+?)\s*:\s*([٠-٩]+)')


def lines_of(pages, toc):
    """أسطر المتن بأرقام صفحاتها وسورتيها (من فهرس الكتاب)، وحواشي كل صفحة."""
    out = []
    for i, p in enumerate(pages):
        here = [s for pg, s in toc if pg <= i + 1]
        # سورة الصفحة، والتي بعدها (عناوين تجمع سورتين)، والتي قبلها (أول الصفحة)
        cand = tuple(dict.fromkeys(([here[-1], here[-1] + 1] if here else []) + here[-2:-1]))
        t = p['text'].replace('&quot;', '"')
        body, _, fn = t.partition('_________')
        notes = {}
        for ln in fn.split('\n'):
            m = re.match(r'\s*([٠-٩]+)\s+(.*)', ln)
            if m: notes[m.group(1)] = m.group(2)
        for ln in body.split('\n'):
            out.append((p.get('vol'), p.get('page'), ln, notes, cand))
    return out


def clean(t):
    t = FOLIO.sub(' ', t)
    t = FNREF.sub('', t)
    return re.sub(r'[ \t]+', ' ', t).strip()


READING = re.compile(r'قراءة|قرأ|يقرأ|قرئ|رواه|روى|حكى|حكاه|ذكر')
QANY = re.compile(r'"([^"﴾]{1,400})["﴾]|﴿([^﴾]{1,400})﴾')
# دعاء أو ترضٍّ بين علامتي تنصيص في بعض المواضع، لا لفظ قراءة
HONOR = re.compile(r'^(?:كرم الله وجهه|رضي الله عنهم?|رضي الله عنهما|رضي الله عنها|صلوات الله عليه|عليه السلام|صلي الله عليه وسلم|رحمه الله)$')


def entries(pages, names, toc):
    ls = lines_of(pages, toc)
    blocks, cur = [], None
    for vol, page, ln, notes, surah in ls:
        st = ln.strip()
        if 'data-type="title"' in st:
            # عنوان (سورة أو غيرها): ينتهي عنده الموضع
            if cur: blocks.append(cur)
            cur = None
            continue
        st = re.sub(r'<[^>]+>', '', st); ln = re.sub(r'<[^>]+>', '', ln)
        if START.match(st) and READING.search(st[:200]) and QANY.search(st):
            if cur: blocks.append(cur)
            cur = {'vol': vol, 'page': page, 'lines': [], 'notes': [], 'surah': surah}
        if cur is not None:
            cur['lines'].append(ln); cur['notes'].append(notes)
    if cur: blocks.append(cur)
    res, pending = [], []
    for b in blocks:
        head = b['lines'][0]
        ref = None
        quote = None
        for m0 in QANY.finditer(head):
            q = re.sub('[٠-٩]', '', m0.group(1) or m0.group(2)).strip()
            if len(norm(q).replace(' ', '')) >= 3 and not HONOR.match(norm(q)): quote = q; break
        # الآية: أول حاشية في أسطر الموضع الأولى فيها «سورة كذا: رقم»
        for ln, notes in zip(b['lines'][:3], b['notes'][:3]):
            for n in re.findall(r'[^\s٠-٩]\s?([٠-٩]{1,2})(?![٠-٩])', ln):
                sm = SREF.search(notes.get(n, ''))
                if sm and names.get(norm(sm.group(1))):
                    ref = (names[norm(sm.group(1))], int(sm.group(2).translate(AR_DIG))); break
            if ref: break
        text = '\n'.join(b['lines'])
        i = text.find('قال أبو الفتح')
        if i < 0 and quote and READING.search(head[:60]):
            # موضع بلا كلام: يجمعه ابن جني مع الذي بعده بتوجيه واحد
            pending.append((b, quote, ref)); continue
        if i < 0 or not quote:
            res.append({'skip': True, 'why': 'no-tawjih' if i < 0 else 'no-quote', 'vol': b['vol'], 'page': b['page'], 'head': clean(head)[:160]})
            continue
        tawjih = '\n'.join(clean(x) for x in text[i:].split('\n') if clean(x))
        for pb, pq, pr in pending + [(b, quote, ref)]:
            ptext = '\n'.join(pb['lines'])
            pi = ptext.find('قال أبو الفتح')
            report = clean(ptext[:pi] if pi >= 0 else ptext).replace('\n', ' ')
            # حاشية من سورة غير سورة الصفحة قد تكون لآية مستشهد بها: تُقبل إن طابق لفظها (انظر main)
            res.append({'s': pr[0] if pr else pb['surah'], 'a': pr[1] if pr else None, 'quote': pq, 'cand': pb['surah'],
                        'report': report, 'tawjih': tawjih, 'vol': int(pb['vol']), 'page': int(pb['page']),
                        **({'shared': True} if pending else {})})
        pending = []
    return res


def kun(t):
    """الكنية بحالة واحدة: أبي/أبا ← أبو."""
    return re.sub(r'(?<![^ ])اب[يا](?= )', 'ابو', t)


def short(n):
    """أول اسم القارئ (والكنية بجزأيها): «الحسن البصري» ← الحسن، «ابن أبي عبلة» ← ابن ابي."""
    t = n.split()
    if not t: return ''
    return ' '.join(t[:2]) if t[0] in ('ابن', 'ابو', 'ابي', 'ام', 'عبد') and len(t) > 1 else t[0]


# مواضع روجعت يدويًّا: حاشيتها غائبة أو خاطئة، والبحث الآلي اختار آية أخرى
# المفتاح (المجلد، الصفحة، أول المقتبس)
OVERRIDE = {('1', 164, 'لَمَّا آتيناكم'): (3, 81), ('1', 182, 'قيامًا وقِيَمًا'): (4, 5),
            ('1', 217, 'والصابِيين'): (5, 69), ('1', 273, 'أَمْنَةً نُعَاسًا'): (8, 11),
            ('2', 18, 'أَفًّا'): (17, 23), ('2', 106, 'يَتَأَلّ'): (24, 22)}


def window(qn, ayah):
    """أنسب نافذة متصلة من كلمات الآية للفظ المقتبس، بمقارنة الحروف بلا فواصل
    (لأن الرسم قد يصل ما يفصله الإملاء: أَوَكُلَّمَا، قطران)."""
    q = qn.replace(' ', '')
    if not q or not ayah: return [], 0
    L = len(qn.split())
    best, bs = [], -1
    for n in range(max(1, L - 1), L + 2):
        for i in range(0, max(1, len(ayah) - n + 1)):
            win = ayah[i:i + n]
            sc = difflib.SequenceMatcher(None, q, ''.join(t for _, t in win)).ratio()
            if sc > bs + 1e-9: best, bs = win, sc
    return best, bs


def main():
    src = sys.argv[1]
    names = surah_names()
    words = load_words()
    shadh = {}
    for f in os.listdir(os.path.join(ROOT, 'data', 'shawadh')):
        if f.endswith('.json'):
            d = json.load(open(os.path.join(ROOT, 'data', 'shawadh', f), encoding='utf-8'))
            shadh[d['surah']] = d['items']
    book = json.load(open(src, encoding='utf-8'))
    pages = book['pages']
    # فهرس الكتاب: قائمة عناوين {title, level, page} في بيانات تراث (مفاتيحها حروف لا أسماء)
    heads = next(v for m in book.values() if isinstance(m, dict) for v in m.values()
                 if isinstance(v, list) and v and isinstance(v[0], dict) and 'title' in v[0])
    toc = []
    for h in heads:
        t = h['title']
        if t.startswith('سورة'):
            n = names.get(norm(t.replace('سورة', '', 1)))
            # «المؤمنون» و«السجدة» بعد الزمر في هذه الطبعة: غافر (المؤمن) وفصلت (حم السجدة)
            if n and toc and n < toc[-1][1]: n = {23: 40, 32: 41}.get(n, n)
            if n: toc.append((h['page'], n))
            else: print('toc?', t, file=sys.stderr)
    es = entries(pages, names, toc)
    out, skipped, weak = [], [], 0
    for e in es:
        if e.get('skip'): skipped.append(e); continue
        if not e['s']: skipped.append({**e, 'why': 'no-surah'}); continue
        ov = next((v for (vo, pg, q), v in OVERRIDE.items() if str(e['vol']) == vo and e['page'] == pg and norm(e['quote']).startswith(norm(q))), None)
        if ov: e['s'], e['a'] = ov; e['cand'] = [ov[0]]
        win, sc = window(norm(e['quote']), words.get((e['s'], e['a']), [])) if e['a'] else ([], 0)
        if ov: sc = max(sc, 0.6)
        if e['a'] and e['s'] not in e['cand'] and sc < 0.85:
            sc = 0
        if sc < 0.6:
            if e['a']: e['ref_s'] = e['s']; e['s'] = tuple(e['cand'])
            # لا حاشية، أو حاشية لا يطابق لفظُ آيتها المقتبسَ: يُبحث في السورة كلها
            if isinstance(e['s'], int): e['s'] = (e['s'],)
            if e.get('ref_s') and e['ref_s'] not in e['s']: e['s'] = e['s'] + (e['ref_s'],)
            e['ref_ayah'] = e['a']
            # لا حاشية: يُبحث عن اللفظ في آيات السورة كلها
            win, sc, a = [], -1, None
            for (s_, a_), ay in words.items():
                if s_ not in e['s']: continue
                w_, c_ = window(norm(e['quote']), ay)
                if c_ > sc: win, sc, a = w_, c_, (s_, a_)
            e['s'], e['a'] = a if a else (None, None); e['guessed'] = True
            if e.get('ref_ayah') and e['ref_ayah'] != e['a']: e['note'] = f"الحاشية: آية {e['ref_ayah']}"
            if sc < 0.6: skipped.append({**e, 'why': 'ayah-not-found'}); continue
        keys = [k for k, _ in win]
        rep = kun(' '.join(w[1:] if w.startswith('و') and len(w) > 3 else w for w in norm(e['report']).split()))
        # قراءات المعجم في الآية: يُقدَّم ما وافق قرّاءَه أسماءُ من ذكرهم ابن جني (ولو خالف مفتاحُه النافذة،
        # فبعض مفاتيح المعجم على أول الآية)، وإلا ما طابق لفظُه المقتبسَ في كلمات النافذة
        qn = norm(e['quote'])
        strong, weak_m = [], []
        for idx, it in enumerate(shadh.get(e['s'], [])):
            if not all(k.startswith(f"{e['s']}:{e['a']}:") for k in it['keys']): continue
            t = norm(it['text'])
            n, qs = len(t.split()), qn.split()
            tsim = max((difflib.SequenceMatcher(None, t, ' '.join(qs[j:j + n])).ratio()
                        for j in range(0, max(1, len(qs) - n + 1))), default=0)
            inwin = bool(set(it['keys']) & set(keys))
            who = [kun(short(norm(w.get('p', '')))) for w in it.get('who', [])]
            nm = any(w and re.search(r'(?<![^ ])' + re.escape(w) + r'(?![^ ])', rep) for w in who)
            if nm and tsim >= 0.6 and (inwin or tsim >= 0.9): strong.append(idx)
            elif inwin and tsim >= 0.9: weak_m.append(idx)
        items = strong or weak_m
        # كلمات الموضع: ما خالف رسمُه رسمَ الآية من النافذة، وإلا النافذة كلها (خلاف في الحركات وحدها)؛
        # ومع قراءات مرتبطة: كلماتها التي في النافذة
        qw = qn.split()
        diff = [k for (k, t), q in zip(win, qw) if t != q] or keys
        ik = {k for i in items for k in shadh[e['s']][i]['keys']} & set(keys)
        if not ik and items:
            # مفتاح القراءة في المعجم خارج النافذة: كلمات النافذة التي يطابق رسمُها كلماتِ القراءة
            iw = {w for i in items for w in norm(shadh[e['s']][i]['text']).split()}
            ik = {k for k, t in win if t in iw}
        ks = sorted(ik or diff, key=lambda k: int(k.split(':')[2]))
        if not items: weak += 1
        out.append({'s': e['s'], 'a': e['a'], 'keys': ks, 'items': items, 'quote': e['quote'],
                    'report': e['report'], 'tawjih': e['tawjih'], 'vol': e['vol'], 'page': e['page'],
                    'win_score': round(sc, 2), **({'ayah_guessed': True} if e.get('guessed') else {}),
                    **({'note': e['note']} if e.get('note') else {}), **({'shared': True} if e.get('shared') else {})})
    out.sort(key=lambda x: (x['s'], x['a'], int(x['keys'][0].split(':')[2]) if x['keys'] else 0))
    for i, x in enumerate(out): x['id'] = i + 1
    res = {'source': {'title': 'المحتسب في تبيين وجوه شواذ القراءات والإيضاح عنها', 'author': 'ابن جني',
                      'death': 392, 'edition': 'المجلس الأعلى للشؤون الإسلامية',
                      'turath_book_id': 8660, 'url': 'https://app.turath.io/book/8660'},
           'status': 'draft', 'entries': out}
    dst = os.path.join(ROOT, 'data', 'tawjih', 'muhtasab.json')
    os.makedirs(os.path.dirname(dst), exist_ok=True)
    json.dump(res, open(dst, 'w', encoding='utf-8'), ensure_ascii=False, indent=0)
    print(f'entries {len(out)}, linked to items {len(out) - weak}, unlinked {weak}, skipped {len(skipped)}', file=sys.stderr)
    json.dump(skipped, open('/tmp/muhtasab_skipped.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=1)


if __name__ == '__main__':
    main()
