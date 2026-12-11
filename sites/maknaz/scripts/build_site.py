"""يولّد موقع مكنز الثابت من قاعدة البيانات.

المصحف: صفحات مصحف المدينة (طبعة 1421، خط QCF v2) من بيانات موقع مرقوم المولّدة
(web/data/v2/{n}.json فيها رموز كل كلمة ورؤوس الآي وأنواع الأسطر)، وتُبدَّل فيها
أرقام كلمات مرقوم بالمعرّف المشترك سورة:آية:كلمة من maknaz.word_keys.
الخلاف: من مخطط maknaz (الأوجه والنسبة والعبارات والشواهد) لكل سورة فيها خلاف.

الاستعمال:
  python3 scripts/build_site.py <قاعدة البيانات> <مجلد مرقوم> <مجلد الإخراج>
مثال:
  python3 scripts/build_site.py maknaz ../marqum _site
"""
import csv, io, json, os, re, shutil, subprocess, sys
from collections import defaultdict

# علامات الضبط تُحذف من أسماء السور في الواجهة لأن خطها لا يحمل علامات المصحف
# مصاحف الروايات المتوفرة نصًّا في مرقوم: اسم الراوي -> (رقم الطبعة في مرقوم، ملف الخط، رقم العدّ)
MARQUM_RIWAYAT = {('عاصم', 'حفص'): (1, 'hafs', 6), ('عاصم', 'شعبة'): (6, 'shubah', 6), ('نافع', 'قالون'): (2, 'qalun', 2),
                  ('نافع', 'ورش'): (5, 'warsh', 2), ('ابن كثير', 'البزي'): (3, 'bazzi', 3),
                  ('أبو عمرو', 'الدوري'): (4, 'duri', 5), ('أبو عمرو', 'السوسي'): (7, 'susi', 5)}
KFGQPC = {'hafs': 'hafs/KFGQPC Hafs V30.ttf', 'shubah': 'shubah/KFGQPC Shubah V30.ttf', 'qalun': 'qalun/KFGQPC Qalun V30.ttf',
          'warsh': 'warsh/KFGQPC Warsh V30.ttf', 'bazzi': 'bazzi/KFGQPC Bazzi V30.ttf', 'duri': 'duri/UthmanicDouri V20.ttf',
          'susi': 'susi/KFGQPC Susi V30.ttf'}
# المتون ومن تجمعهم: الشاطبية للسبعة، والدرة للثلاثة المتممة للعشرة، والطيبة للعشرة
MATN_QURRA = {'shatibiyya': ['نافع', 'ابن كثير', 'أبو عمرو', 'ابن عامر', 'عاصم', 'حمزة', 'الكسائي'],
              'durra': ['أبو جعفر', 'يعقوب', 'خلف']}
MATN_SOURCE = {'shatibiyya': 'حرز الأماني', 'durra': 'الدرة المضية', 'tayyiba': 'طيبة النشر'}
MARKS = re.compile('[\u0610-\u061A\u064B-\u065F\u0670\u06D6-\u06ED\u08D3-\u08FF]')


def q(db, sql):
    out = subprocess.run(['psql', db, '-X', '-q', '-c', f"COPY ({sql}) TO STDOUT WITH CSV"],
                         check=True, capture_output=True, text=True).stdout
    return list(csv.reader(io.StringIO(out)))


def dump(path, obj):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, 'w', encoding='utf-8') as f:
        json.dump(obj, f, ensure_ascii=False, separators=(',', ':'))


def khilaf(db):
    """الخلاف لكل سورة: المواضع وأوجهها ونسبتها وعبارات المصادر والشواهد."""
    key_of = {}  # (surah, slot) -> key
    for s, sl, k in q(db, 'SELECT surah_no, slot, key FROM maknaz.word_keys'):
        key_of[(int(s), float(sl))] = k
    slots = defaultdict(list)
    for s, sl in key_of: slots[s].append(sl)
    for s in slots: slots[s].sort()

    abwab = {int(i): n for i, n in q(db, 'SELECT id, name FROM maknaz.abwab')}
    sources = {int(i): {'title': t, 'short': st or t, 'author': a, 'death': int(d) if d else None}
               for i, t, st, a, d in q(db, 'SELECT id, title, short_title, author, author_death_hijri FROM maknaz.sources')}
    persons = {int(i): n for i, n in q(db, 'SELECT id, name FROM maknaz.persons')}
    riwayat = {int(i): {'qari': persons[int(qa)], 'rawi': persons[int(ra)], 'order': int(o or 0)}
               for i, qa, ra, o in q(db, 'SELECT id, qari_id, rawi_id, sort_order FROM maknaz.riwayat')}
    qari_order = {}
    for r in riwayat.values(): qari_order.setdefault(r['qari'], r['order'] // 10)
    turuq = {int(i): n for i, n in q(db, 'SELECT id, name FROM maknaz.turuq')}

    spans = {}
    for i, s, a, b, notes in q(db, 'SELECT id, surah_no, from_slot, to_slot, notes FROM maknaz.spans'):
        s, a, b = int(s), float(a), float(b)
        keys = [key_of[(s, x)] for x in slots[s] if a <= x <= b and (s, x) in key_of]
        spans[int(i)] = {'s': s, 'keys': keys, 'notes': notes or None, 'wujuh': []}
    wujuh = {}
    for i, sp, t, kind, bab, desc, hafs, st in q(db, 'SELECT id, span_id, text, kind, bab_id, description, is_hafs, status '
                                                   'FROM maknaz.wujuh ORDER BY span_id, is_hafs DESC, id'):
        w = {'id': int(i), 'text': t, 'kind': kind, 'bab': abwab.get(int(bab)) if bab else None,
             'desc': desc or None, 'hafs': hafs == 't', 'status': st, 'attrs': [], 'shawahid': []}
        wujuh[int(i)] = w
        spans[int(sp)]['wujuh'].append(w)
    texts, verses = defaultdict(dict), defaultdict(dict)
    rows = q(db, 'SELECT wajh_id, person_id, riwaya_id, tariq_id, grade, with_khulf, mode, source_id, source_text_id, '
                 'volume, page, status, notes FROM maknaz.attributions ORDER BY id')
    used_texts = set()
    for wid, pid, rid, tid, grade, khulf, mode, sid, stid, vol, page, st, notes in rows:
        w = wujuh[int(wid)]
        who = persons[int(pid)]
        r = riwayat.get(int(rid)) if rid else None
        order = r['order'] if r else qari_order.get(who, 99) * 10
        w['attrs'].append({'who': who, 'qari': r['qari'] if r else None, 'rid': int(rid) if rid else None, 'tid': int(tid) if tid else None, 'level': 'rawi' if r else 'qari',
                           'tariq': turuq.get(int(tid)) if tid else None, 'grade': grade, 'khulf': khulf == 't',
                           'mode': mode, 'src': int(sid), 'text': int(stid) if stid else None,
                           'vol': vol or None, 'page': page or None, 'notes': notes or None, 'o': order})
        if stid: used_texts.add(int(stid))
    for w in wujuh.values(): w['attrs'].sort(key=lambda a: (a['o'], a['level'] != 'qari'))
    all_texts = {int(i): {'src': int(s), 'vol': v or None, 'page': p or None, 'text': t, 'url': u or None}
                 for i, s, v, p, t, u in q(db, 'SELECT id, source_id, volume, page, text, url FROM maknaz.source_texts')}
    matn = {}
    for i, s, n, sadr, ajuz, rumuz in q(db, 'SELECT id, source_id, verse_no, sadr, ajuz, rumuz FROM maknaz.matn_verses'):
        matn[int(i)] = {'src': int(s), 'no': int(n), 'sadr': sadr, 'ajuz': ajuz, 'rumuz': json.loads(rumuz) if rumuz else []}
    for vid, wid in q(db, 'SELECT matn_verse_id, wajh_id FROM maknaz.shawahid WHERE wajh_id IS NOT NULL ORDER BY id'):
        wujuh[int(wid)]['shawahid'].append(int(vid))

    # مواضع الأصول المطّردة (rule_occurrences) كثيرة وأوجهها ونسبتها واحدة في القاعدة كلها، فتُكتب مضغوطة:
    # قالب الأوجه مرة في كل سورة (rules)، ولكل موضع [رقمه، القاعدة، كلماته، أرقام أوجهه، نصوصها] في occ،
    # وتبسطها الواجهة عند التحميل (app.js: khilafOf)
    occ_rule = {int(sp): int(r) for r, sp in q(db, 'SELECT rule_id, span_id FROM maknaz.rule_occurrences')}
    rule_title = {int(i): t for i, t in q(db, 'SELECT id, title FROM maknaz.usul_rules')}
    by_surah = defaultdict(lambda: {'spans': [], 'texts': {}, 'verses': {}})
    for sid, sp in sorted(spans.items()):
        if not sp['wujuh'] or not sp['keys']: continue
        d = by_surah[sp['s']]
        r = occ_rule.get(sid)
        if r:
            rules = d.setdefault('rules', {})
            if r not in rules:
                rules[r] = {'title': rule_title[r], 'wujuh': [{k: v for k, v in w.items() if k not in ('id', 'text')} for w in sp['wujuh']]}
            d.setdefault('occ', []).append([sid, r, sp['keys'], [w['id'] for w in sp['wujuh']], [w['text'] for w in sp['wujuh']]])
        else:
            d['spans'].append({'id': sid, 'keys': sp['keys'], 'notes': sp['notes'], 'wujuh': sp['wujuh']})
        for w in sp['wujuh']:
            for a in w['attrs']:
                if a['text']: d['texts'][a['text']] = all_texts[a['text']]
            for v in w['shawahid']: d['verses'][v] = matn[v]
    # أثر القراءات في الوقف والابتداء: لكل موضع وقف أحكامه، ولكل حكم أوجهه وقراؤه (روايات):
    # أوجه الموضع الواحد بدائل، والمواضع المختلفة تجتمع (تقاطع)
    wajh_span = {int(i): int(sp) for i, sp in q(db, 'SELECT id, span_id FROM maknaz.wujuh')}
    rids_of_qari = defaultdict(set)
    for i, r in riwayat.items(): rids_of_qari[r['qari']].add(i)
    def wajh_rids(wid):
        out = set()
        for a in wujuh[wid]['attrs']:
            out |= {a['rid']} if a['rid'] else rids_of_qari.get(a['who'], set())
        return out
    jw = defaultdict(list)
    for jid, wid in q(db, 'SELECT judgment_id, wajh_id FROM maknaz.waqf_judgment_wujuh ORDER BY judgment_id, wajh_id'):
        jw[int(jid)].append(int(wid))
    points = {}
    for pid, s, sl in q(db, 'SELECT id, surah_no, slot FROM maknaz.waqf_points'):
        points[int(pid)] = {'s': int(s), 'o': float(sl), 'k': key_of[(int(s), float(sl))], 'j': []}
    for jid, pid, g, g2, cond, mw, sid, stid, vol, page, st, notes in q(db,
            'SELECT j.id, j.point_id, j.grade, j.grade_alt, j.condition, j.muanaqa_with, j.source_id, j.source_text_id, j.volume, j.page, j.status, j.notes '
            'FROM maknaz.waqf_judgments j JOIN maknaz.sources s ON s.id = j.source_id ORDER BY j.point_id, s.author_death_hijri NULLS LAST, j.id'):
        ws = jw.get(int(jid), [])
        by_span = defaultdict(set)
        for w in ws: by_span[wajh_span[w]] |= wajh_rids(w)
        rids = set.intersection(*by_span.values()) if by_span else None
        j = {'g': g, 'src': int(sid), 'w': ws}
        if g2: j['g2'] = g2
        if cond: j['c'] = cond
        if notes: j['n'] = notes
        if mw: j['m'] = points[int(mw)]['k'] if int(mw) in points else None
        if vol: j['vol'] = vol
        if page: j['page'] = page
        if stid: j['text'] = int(stid)
        if st != 'draft': j['st'] = st
        if rids is not None: j['r'] = sorted(rids)
        points[int(pid)]['j'].append(j)
    for pt in sorted(points.values(), key=lambda x: (x['s'], x['o'])):
        d = by_surah[pt['s']]
        d.setdefault('waqf', []).append({'k': pt['k'], 'j': pt['j']})
        for j in pt['j']:
            if 'text' in j: d['texts'][j['text']] = all_texts[j['text']]
    # نوع الخلاف في كل كلمة لتلوين المصحف: f فرش، u أصول
    marks = {}
    for sp in spans.values():
        kinds = {w['kind'] for w in sp['wujuh']}
        if not kinds: continue
        for k in sp['keys']:
            marks[k] = 'f' if 'farsh' in kinds or marks.get(k) == 'f' else 'u'  # الفرش أولى بالتلوين
    return by_surah, marks, sources


def riwayat_meta(db):
    persons = {int(i): n for i, n in q(db, 'SELECT id, name FROM maknaz.persons')}
    out = []
    for i, qa, ra, o in q(db, 'SELECT id, qari_id, rawi_id, sort_order FROM maknaz.riwayat ORDER BY sort_order'):
        qari, rawi = persons[int(qa)], persons[int(ra)]
        m = MARQUM_RIWAYAT.get((qari, rawi))
        out.append({'id': int(i), 'qari': qari, 'rawi': rawi,
                    'matn': next((k for k, v in MATN_QURRA.items() if qari in v), None),
                    'ed': m[0] if m else None, 'font': m[1] if m else None, 'count': m[2] if m else 6})
    turuq = defaultdict(list)
    for i, rid, parent, name in q(db, 'SELECT id, riwaya_id, parent_id, name FROM maknaz.turuq ORDER BY riwaya_id, parent_id NULLS FIRST, sort_order, id'):
        turuq[int(rid)].append({'id': int(i), 'name': name, 'parent': int(parent) if parent else None})
    return out, turuq


def divisions(db, key, page_of):
    out = defaultdict(list)
    for unit, n, wid in q(db, "SELECT d.unit, d.number, d.start_word_id FROM quran.divisions d JOIN quran.division_schemes s "
                              "ON s.id = d.scheme_id WHERE s.name LIKE 'أجزاء وأحزاب وأرباع%' AND d.unit IN ('rub', 'hizb', 'juz') ORDER BY d.unit, d.number"):
        k = key.get(int(wid))
        if k: out[unit].append([k, page_of.get(k)])
    return out


def main(db, marqum, out):
    web = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'web')
    brand = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'brand')
    if os.path.exists(out): shutil.rmtree(out)
    shutil.copytree(web, out)
    shutil.copytree(brand, os.path.join(out, 'brand'))
    shutil.copy(os.path.join(brand, 'maknaz-favicon.svg'), os.path.join(out, 'favicon.svg'))

    key = {}
    for i, k in q(db, 'SELECT w.id, k.key FROM quran.words w JOIN maknaz.word_keys k '
                      'ON k.surah_no = w.surah_no AND k.slot = w.slot'):
        key[int(i)] = k
    by_surah, marks, sources = khilaf(db)
    riwayat, turuq = riwayat_meta(db)

    mdata = os.path.join(marqum, 'web', 'data')
    mmeta = json.load(open(os.path.join(mdata, 'meta.json'), encoding='utf-8'))
    ayat = defaultdict(lambda: defaultdict(lambda: {'w': [], 'p': None, 'q': None, 'z': []}))
    page_of = {}  # المعرّف -> صفحته، لحدود الأرباع والأحزاب في منصة التحضير
    # بدايات الآي في كل عدّ: لكل سورة ولكل عدّ، موضع أول كلمة من كل آية بين كلمات السورة (بترتيبها)،
    # ليُظلَّل مع التلاوة ما يقرؤه القارئ على عدّ روايته. البسملة التي لا تُعدّ آية تبقى قبل الآية الأولى.
    starts = defaultdict(lambda: {c: [] for c in '123456'})
    nwords = defaultdict(int)
    pend = defaultdict(lambda: {c: True for c in '123456'})   # التالية أول آية جديدة في هذا العدّ
    last = None  # آخر آية، تُلحق بها الكلمة الزائدة في بعض المصاحف (مثل «من» التوبة 100 عند البزي)
    for n in range(1, 605):
        d = json.load(open(os.path.join(mdata, 'v2', f'{n}.json'), encoding='utf-8'))
        lines = []
        for L in d['l']:
            if L['t'] in ('s', 'b'):
                lines.append({k: v for k, v in L.items()}); continue
            ks = []
            for w in L['k']:
                if 'm' in w:
                    ks.append({'m': w['m'], 'g': w['g']}); continue
                k = key.get(w['i'])
                if not k and not w.get('t'): continue
                o = {'k': k, 'g': w.get('g'), 'h': w.get('h')} if k else {'g': None}
                if k in marks: o['x'] = marks[k]
                if w.get('t'): o['t'] = w['t']      # نص الكلمة في مصاحف الروايات إن خالف حفصًا
                if w.get('e'): o['e'] = w['e']      # رأس آية في كل عدّ
                if w.get('bas'): o['bas'] = 1
                ks.append(o)
                if not k:                           # كلمة ليست في مصحف حفص: z = [موضعها بين كلمات الآية، نصها في الروايات]
                    if last: ayat[last[0]][last[1]]['z'].append([len(ayat[last[0]][last[1]]['w']), w['t']])
                    continue
                s, a, _ = map(int, k.split(':'))
                last = (s, a)
                e = w.get('e') or {}
                for c in '123456':
                    if pend[s][c] and not (w.get('bas') and not any(x.get('bas') and str(c) in (x.get('e') or {}) for x in L['k'])):
                        starts[s][c].append(nwords[s]); pend[s][c] = False
                    if c in e: pend[s][c] = True
                nwords[s] += 1
                ay = ayat[s][a]
                ay['w'].append([k, w['h'], marks.get(k), w.get('t')])
                if ay['p'] is None: ay['p'] = n
                ay['q'] = n
                page_of[k] = n
            line = {'t': 'a', 'k': ks}
            if L.get('c'): line['c'] = 1
            lines.append(line)
        dump(os.path.join(out, 'data', 'pages', f'{n}.json'), {'p': n, 'l': lines})

    for s, aa in ayat.items():
        dump(os.path.join(out, 'data', 'ayat', f'{s}.json'),
             {'s': s, 'a': [{'n': a, 'p': v['p'], 'w': v['w'], **({'q': v['q']} if v['q'] != v['p'] else {}),
                             **({'z': v['z']} if v['z'] else {})}
                            for a, v in sorted(aa.items())],
              'c': starts[s]})
    for s, d in by_surah.items():
        dump(os.path.join(out, 'data', 'khilaf', f'{s}.json'), d)

    lay = mmeta['layouts']['v2']
    meta = {
        'surahs': [{'n': x['n'], 'name': MARKS.sub('', x['name']), 'ayat': x['ayat']['6'], 'page': lay['surah_start'][str(x['n'])]}
                   for x in mmeta['surahs']],
        'juz': lay.get('juz_start'), 'pages': lay['pages'],
        'khilaf_surahs': sorted(by_surah), 'sources': sources,
        'farsh_surahs': sorted(s for s, d in by_surah.items() if d['spans']),  # ما أُدخل فرشه موضعًا موضعًا
        'riwayat': riwayat, 'turuq': turuq,
        # لمنصة التحضير: أول كلمة في كل ربع وحزب وجزء (تقسيم المشارقة في مرقوم) وصفحتها، وأبواب الأصول
        'div': divisions(db, key, page_of),
        # الأبواب وفروعها (كميم الجمع تحت «سورة أم القرآن») مرتبة: الباب ثم فروعه
        'abwab': [n for n, in q(db, 'SELECT a.name FROM maknaz.abwab a LEFT JOIN maknaz.abwab p ON p.id = a.parent_id '
                                    'ORDER BY COALESCE(p.sort_order, a.sort_order), a.parent_id IS NOT NULL, a.sort_order')],
        'matn': {k: next((i for i, x in sources.items() if x['title'].startswith(v)), None) for k, v in MATN_SOURCE.items()},
        'waqf_surahs': sorted(s for s, d in by_surah.items() if d.get('waqf')),
        'counts': {'waqf': sum(len(d.get('waqf', [])) for d in by_surah.values()),
                   'usul': sum(len(d.get('occ', [])) for d in by_surah.values()),
                   'spans': sum(len(d['spans']) for d in by_surah.values()),
                   'wujuh': sum(len(sp['wujuh']) for d in by_surah.values() for sp in d['spans'])},
    }
    dump(os.path.join(out, 'data', 'meta.json'), meta)

    # الخطوط: خط كل صفحة (QCF v2) بصيغة woff2، وترويسة السورة والبسملة واسمها.
    # التحويل بطيء (دقائق)، فيُحفظ في مجلد FONT_CACHE إن عُيّن ولا يُعاد ما وُجد فيه.
    from fontTools.ttLib import TTFont
    F = os.path.join(marqum, 'data', 'mushaf-data', 'qul', 'fonts')
    cache = os.environ.get('FONT_CACHE') or os.path.join(out, 'fonts')
    jobs = [(os.path.join(F, 'page-fonts', 'qpc-v2-1421-604-pages', f'p{n}.ttf'), f'pages/p{n}.woff2') for n in range(1, 605)]
    jobs += [(os.path.join(F, 'other', 'quran-common.ttf'), 'quran-common.woff2'),
             (os.path.join(F, 'surah-names', 'surah-name-v2.ttf'), 'surah-name-v2.woff2')]
    os.makedirs(os.path.join(cache, 'pages'), exist_ok=True)
    for src, rel in jobs:
        dst = os.path.join(cache, rel)
        if not os.path.exists(dst):
            f = TTFont(src); f.flavor = 'woff2'; f.save(dst)
    if os.path.abspath(cache) != os.path.abspath(os.path.join(out, 'fonts')):
        shutil.copytree(cache, os.path.join(out, 'fonts'), dirs_exist_ok=True)
    # خطوط مصاحف الروايات تُنسخ كما هي (ttf) بلا تحويل: رخصة المجمع المضمّنة فيها تبيح الاستعمال والنسخ
    # والتوزيع مجانًا، وتمنع تعديل الخط أو تغييره.
    K = os.path.join(marqum, 'data', 'mushaf-data', 'kfgqpc')
    os.makedirs(os.path.join(out, 'fonts', 'riwayat'), exist_ok=True)
    for n, f in KFGQPC.items():
        shutil.copy(os.path.join(K, f), os.path.join(out, 'fonts', 'riwayat', f'{n}.ttf'))
    open(os.path.join(out, '.nojekyll'), 'w').close()
    print(f"الموقع جاهز في {out}: {meta['counts']['spans']} موضع خلاف، {meta['counts']['wujuh']} وجه، "
          f"في {len(by_surah)} سورة.")


if __name__ == '__main__':
    if len(sys.argv) != 4:
        sys.exit(__doc__)
    main(*sys.argv[1:])
