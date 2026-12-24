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
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from tahrirat_kutub import books as kutub_books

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
    # (أحكام التجويد مواضع بلا أوجه، تُكتب في ملفات التجويد وحدها: tajweed())
    occ_rule = {int(sp): int(r) for r, sp in q(db, "SELECT o.rule_id, o.span_id FROM maknaz.rule_occurrences o "
                                                   "JOIN maknaz.usul_rules r ON r.id = o.rule_id WHERE NOT r.conditions ? 'tajweed'")}
    rule_title = {int(i): t for i, t in q(db, 'SELECT id, title FROM maknaz.usul_rules')}
    # قواعد النشر (الطيبة) مستقلة عن قواعد الشاطبية والدرة: "m": "t" في قالبها، وأبوابها في META.usul_tayyiba
    rule_t = {int(i) for i, in q(db, "SELECT id FROM maknaz.usul_rules WHERE conditions->>'marja' = 'tayyiba'")}
    by_surah = defaultdict(lambda: {'spans': [], 'texts': {}, 'verses': {}})
    for sid, sp in sorted(spans.items()):
        if not sp['wujuh'] or not sp['keys']: continue
        d = by_surah[sp['s']]
        r = occ_rule.get(sid)
        if r:
            # القالب للقاعدة، وما اختلفت نسبته في بعض مواضعها (كلمات يعقوب في الإدغام الكبير) قالب آخر لها: «رقم.ترتيب»
            rules = d.setdefault('rules', {})
            tpl = [{k: v for k, v in w.items() if k not in ('id', 'text')} for w in sp['wujuh']]
            sig = json.dumps(tpl, ensure_ascii=False, sort_keys=True)
            tk = d.setdefault('_tk', {}).get((r, sig))
            if tk is None:
                n = sum(1 for x in d['_tk'] if x[0] == r)
                tk = d['_tk'][(r, sig)] = str(r) if not n else f'{r}.{n}'
                rules[tk] = {'title': rule_title[r], 'wujuh': tpl, **({'m': 't'} if r in rule_t else {})}
            d.setdefault('occ', []).append([sid, tk, sp['keys'], [w['id'] for w in sp['wujuh']], [w['text'] for w in sp['wujuh']]])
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


def tajweed(db, marqum, out):
    """أحكام التجويد لحفص: الأحكام بأبوابها وشواهدها في meta، ولكل سورة الكلمات التي فيها حكم بنصها الموسوم
    (data/tajweed/{s}.json: المعرّف -> [[نص، رقم الحكم أو 0]...])، ولكل حكم مواضعه (data/tajweed/r{id}.json)."""
    rules = []
    for i, cls, color, t, rule, bab, parent in q(db, "SELECT r.id, r.conditions->>'tajweed', r.conditions->>'color', r.title, r.rule, b.name, p.name "
                                                 "FROM maknaz.usul_rules r JOIN maknaz.abwab b ON b.id = r.bab_id LEFT JOIN maknaz.abwab p ON p.id = b.parent_id "
                                                 "WHERE r.conditions ? 'tajweed' ORDER BY b.sort_order, r.id"):
        rules.append({'id': int(i), 'cls': cls, 'color': color, 'title': t, 'rule': rule, 'bab': bab, 'verses': []})
    if not rules: return None
    by_cls = {r['cls']: r for r in rules}
    by_id = {r['id']: r for r in rules}
    for rid, src, n, sadr, ajuz in q(db, 'SELECT s.usul_rule_id, v.source_id, v.verse_no, v.sadr, v.ajuz FROM maknaz.shawahid s '
                                         'JOIN maknaz.matn_verses v ON v.id = s.matn_verse_id WHERE s.usul_rule_id IS NOT NULL ORDER BY v.source_id, v.verse_no'):
        if int(rid) in by_id: by_id[int(rid)]['verses'].append({'src': int(src), 'no': int(n), 'sadr': sadr, 'ajuz': ajuz, 'rumuz': []})
    occ = defaultdict(set)   # المعرّف -> أرقام أحكامه، من القاعدة
    per_rule = defaultdict(list)
    for rid, k in q(db, "SELECT o.rule_id, k.key FROM maknaz.rule_occurrences o JOIN maknaz.usul_rules r ON r.id = o.rule_id "
                        "JOIN maknaz.spans s ON s.id = o.span_id JOIN maknaz.word_keys k ON k.surah_no = s.surah_no AND k.slot = s.from_slot "
                        "WHERE r.conditions ? 'tajweed' ORDER BY k.surah_no, k.slot"):
        occ[k].add(int(rid)); per_rule[int(rid)].append(k)
    tagged = json.load(open(os.path.join(marqum, 'data', 'mushaf-data', 'qul', 'text-word', 'qpc-hafs-tajweed-wbw.json'), encoding='utf-8'))
    # الوسم في نص QUL يأتي بلا تنصيص وبتنصيص (class=x وclass='x')، وقد تتبعه سمات أخرى، وقد يتداخل وسمان في الكلمة
    # (عَمِل<rule class=madda_obligatory_monfasel>ُوٓ<rule class=slnt>اۡ</rule>ۚ</rule>): الحرف للوسم الأقرب إليه.
    tag = re.compile(r'''<rule class=['"]?([a-z_]+)['"]?[^>]*>|</rule>''')
    surahs = defaultdict(dict)
    for k, ids in occ.items():
        t, segs, pos, stack = tagged[k]['text'], [], 0, []
        def add(x):
            if not x: return
            r = by_cls.get(stack[-1]) if stack else None
            rid = r['id'] if r and r['id'] in ids else 0
            if segs and segs[-1][1] == rid: segs[-1][0] += x
            else: segs.append([x, rid])
        for m in tag.finditer(t):
            add(t[pos:m.start()])
            if m.group(1): stack.append(m.group(1))
            elif stack: stack.pop()
            pos = m.end()
        add(t[pos:])
        # أحكام يولّدها مكنز (لا وسم لها في نص QUL): تُلحق بلا نص، فتظهر في قائمة أحكام الكلمة
        segs += [['', i] for i in sorted(ids - {x[1] for x in segs})]
        surahs[int(k.split(':')[0])][k] = segs
    for s_, d in surahs.items(): dump(os.path.join(out, 'data', 'tajweed', f'{s_}.json'), d)
    for r in rules:
        r['n'] = len(per_rule[r['id']])
        dump(os.path.join(out, 'data', 'tajweed', f"r{r['id']}.json"), per_rule[r['id']])
    return rules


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


def mutun(db, out):
    """مكتبة المتون: data/mutun/index.json (المتون وشروحها) و data/mutun/{id}.json (الأبواب والأبيات والشروح والمواضع)."""
    S = {int(i): {'id': int(i), 'title': t, 'short': st or t, 'author': a, 'death': int(d) if d else None, 'kind': k,
                  'science': sc, 'parent': int(pa) if pa else None, 'jami': j == 't', 'url': u, 'notes': n}
         for i, t, st, a, d, k, sc, pa, j, u, n in q(db, 'SELECT id, title, short_title, author, author_death_hijri, kind, science, '
                                                       'parent_source_id, is_jami, url, notes FROM maknaz.sources')}
    nseg = {int(s): int(c) for s, c in q(db, 'SELECT source_id, count(*) FROM maknaz.sharh_segments GROUP BY 1')}
    # ما كان من مقاطعه حاشيةً على مقطع شرح: يظهر تحت الشرح لا شرحًا مستقلًّا
    non = {int(s): int(c) for s, c in q(db, 'SELECT source_id, count(*) FROM maknaz.sharh_segments WHERE parent_segment_id IS NOT NULL GROUP BY 1')}
    nver = {int(s): int(c) for s, c in q(db, 'SELECT source_id, count(*) FROM maknaz.matn_verses GROUP BY 1')}

    def root(i):  # المتن الذي يرجع إليه الشرح أو الحاشية
        while S[i]['parent'] and S[i]['kind'] != 'matn': i = S[i]['parent']
        return i
    idx = []
    for i, m in sorted(S.items()):
        if m['kind'] != 'matn' or not nver.get(i): continue
        sh = [dict(x, segs=nseg.get(x['id'], 0), on=non.get(x['id'], 0)) for j, x in sorted(S.items())
              if x['kind'] in ('sharh', 'hashiya') and x['parent'] and root(j) == i]
        idx.append(dict(m, verses=nver[i], shuruh=sh))
    sec_order = {'tajwid': 0, 'qiraat': 1}
    idx.sort(key=lambda m: (sec_order.get(m['science'], 9), m['id']))
    dump(os.path.join(out, 'data', 'mutun', 'index.json'), idx)

    rules = {}  # قاعدة: عنوانها وعدد مواضعها وأوائلها
    for r, t, n, ks in q(db, "SELECT r.id, r.title, count(o.span_id), (array_agg(wk.key ORDER BY o.span_id))[1:40] "
                             "FROM maknaz.usul_rules r LEFT JOIN maknaz.rule_occurrences o ON o.rule_id = r.id AND o.origin <> 'excluded' "
                             "LEFT JOIN maknaz.spans sp ON sp.id = o.span_id "
                             "LEFT JOIN maknaz.word_keys wk ON wk.surah_no = sp.surah_no AND wk.slot = sp.from_slot GROUP BY r.id, r.title"):
        rules[int(r)] = {'t': t, 'n': int(n), 'k': [k for k in ks.strip('{}').split(',') if k and k != 'NULL']}
    for m in idx:
        i = m['id']
        secs = [{'id': int(a), 'p': int(b) if b else None, 't': t, 'f': int(f), 'to': int(to)} for a, b, t, f, to in
                q(db, f'SELECT id, parent_id, title, verse_from, verse_to FROM maknaz.matn_sections WHERE source_id = {i} ORDER BY sort_order')]
        vs = [{'n': int(n), 's': sa, 'a': aj, 'r': json.loads(r) if r else None} for n, sa, aj, r in
              q(db, f'SELECT verse_no, sadr, ajuz, rumuz FROM maknaz.matn_verses WHERE source_id = {i} ORDER BY verse_no')]
        by_n = {v['n']: v for v in vs}
        for n, kind, ref, t, cnt in q(db, f"""
            SELECT mv.verse_no, 'w', wk.key, NULL, NULL FROM maknaz.shawahid sh JOIN maknaz.matn_verses mv ON mv.id = sh.matn_verse_id
              JOIN maknaz.wujuh w ON w.id = sh.wajh_id JOIN maknaz.spans sp ON sp.id = w.span_id
              JOIN maknaz.word_keys wk ON wk.surah_no = sp.surah_no AND wk.slot = sp.from_slot WHERE mv.source_id = {i}
            UNION SELECT mv.verse_no, 'r', sh.usul_rule_id::text, NULL, NULL FROM maknaz.shawahid sh JOIN maknaz.matn_verses mv ON mv.id = sh.matn_verse_id
              WHERE mv.source_id = {i} AND sh.usul_rule_id IS NOT NULL
            UNION SELECT mv.verse_no, 'k', wk.key, NULL, NULL FROM maknaz.shawahid sh JOIN maknaz.matn_verses mv ON mv.id = sh.matn_verse_id
              JOIN maknaz.spans sp ON sp.id = sh.span_id JOIN maknaz.word_keys wk ON wk.surah_no = sp.surah_no AND wk.slot = sp.from_slot
              WHERE mv.source_id = {i}"""):
            v = by_n[int(n)]
            if kind == 'r': v.setdefault('rules', []).append(rules[int(ref)])
            else: v.setdefault('keys', []).append(ref)
        for v in vs:
            if v.get('keys'): v['keys'] = sorted(set(v['keys']), key=lambda k: tuple(map(int, k.split(':'))))
        segs = [{'id': int(a), 'src': int(b), 'f': int(f), 't': int(t), 'l': l or None, 'par': int(pa) if pa else None,
                 'pg': pg, 'x': x} for a, b, f, t, l, pa, pg, x in
                q(db, f'SELECT id, source_id, verse_from, verse_to, lafz, parent_segment_id, page, text FROM maknaz.sharh_segments '
                      f'WHERE matn_source_id = {i} ORDER BY source_id, sort_order')]
        top = [x for x in secs if not x['p']]
        if top and segs:  # الشروح ملف لكل باب أعلى (data/mutun/{i}/{أول بيت}.json) حتى لا يثقل ملف المتن
            for x in top:
                dump(os.path.join(out, 'data', 'mutun', str(i), f"{x['f']}.json"),
                     [g for g in segs if x['f'] <= g['f'] <= x['to']])
            segs = None
        dump(os.path.join(out, 'data', 'mutun', f'{i}.json'), {'id': i, 'sections': secs, 'verses': vs, 'segs': segs or [], 'split': segs is None})
    return len(idx)


def shawadh(out):
    """القراءات الشاذة وما وافق المتواتر من غير العشرة (data/shawadh/*.json، من «معجم القراءات»):
    تُنسخ كما هي ملفًّا لكل سورة data/shadh/{s}.json، ولا تدخل الخلاف المتواتر ولا ألوان المصحف."""
    src = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'data', 'shawadh')
    done = []
    for f in sorted(os.listdir(src)) if os.path.isdir(src) else []:
        if not f.endswith('.json'): continue
        d = json.load(open(os.path.join(src, f), encoding='utf-8'))
        dump(os.path.join(out, 'data', 'shadh', f"{d['surah']}.json"), d)
        done.append(d['surah'])
    return sorted(done)


def radd(out):
    """رد الاعتراضات على القراءات المتواترة (data/radd/*.json، ملف لكل مصدر):
    تُجمع مسائل المصادر كلها وتُفرَّق على السور data/radd/{s}.json، ولكل مسألة مصدرها."""
    src = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'data', 'radd')
    by = {}
    for f in sorted(os.listdir(src)) if os.path.isdir(src) else []:
        if not f.endswith('.json'): continue
        d = json.load(open(os.path.join(src, f), encoding='utf-8'))
        meta = {k: d[k] for k in ('id', 'source', 'status') if k in d}
        for it in d['items']:
            for s in sorted({int(k.split(':')[0]) for k in it['keys']}):
                b = by.setdefault(s, {'surah': s, 'sources': {}, 'items': []})
                b['sources'][d['id']] = meta
                b['items'].append(dict(it, src=d['id']))
    for s, b in by.items():
        dump(os.path.join(out, 'data', 'radd', f'{s}.json'), b)
    return sorted(by)


def tahrirat(out):
    """تحريرات الأوجه (data/tahrirat/*.json، ملف لكل كتاب، من scripts/gen_tahrirat.py):
    تُفرَّق مواضعها على السور data/tahrirat/{s}.json، ولكل موضع مداه «from» إلى «to» ومصدره.
    وما صيغ من أحكامها قيودًا («q») يُجمع في data/tahrirat/qiyud.json ليُسقط به التحضير الأوجه الممتنعة."""
    src = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'data', 'tahrirat')
    by, qiyud = {}, {}
    for f in sorted(os.listdir(src)) if os.path.isdir(src) else []:
        if not f.endswith('.json'): continue
        d = json.load(open(os.path.join(src, f), encoding='utf-8'))
        qiyud[d['id']] = [dict(r, title=it['title'], **{k: it[k] for k in ('from', 'to', 'notes') if k in it})
                          for it in d['items'] for r in it.get('rules', []) if r.get('q')]
        if d.get('qiyud_only'): continue  # نصه في كتب التحريرات (kutub)
        for it in d['items']:
            for s in range(it['from'][0], it['to'][0] + 1):
                b = by.setdefault(s, {'surah': s, 'sources': {}, 'items': []})
                b['sources'][d['id']] = {k: d[k] for k in ('id', 'marja', 'source', 'status')}
                b['items'].append(dict(it, src=d['id']))
    for s, b in by.items():
        b['items'].sort(key=lambda x: (x['from'], x['to']))  # الكتاب يقدّم أحيانًا موضعًا على ما قبله
        dump(os.path.join(out, 'data', 'tahrirat', f'{s}.json'), b)
    if qiyud: dump(os.path.join(out, 'data', 'tahrirat', 'qiyud.json'), qiyud)
    return sorted(by)


def tahrirat_kutub(out, meta):
    """كتب التحريرات بنصوصها (data/tahrirat/kutub/*.txt، من scripts/tahrirat_kutub.py): ملف لكل قسم من الكتاب
    data/tahrirat/kutub/{كتاب}-{قسم}.json، وفهرس لكل سورة data/tahrirat/kutub/{s}.json بمواضعها وعناوينها بلا نص:
    يعرض لوح الآية العناوين، ولا يحمّل النص إلا إذا فُتح الموضع."""
    by, meta['tahrirat_kutub'] = {}, []
    for w, secs in kutub_books():
        for n, sec in enumerate(secs):
            dump(os.path.join(out, 'data', 'tahrirat', 'kutub', f"{w['id']}-{n}.json"), sec)
            for i, it in enumerate(sec['items']):
                for s in {s for a, b in it['r'] for s in range(a[0], b[0] + 1)}:
                    by.setdefault(s, []).append({'b': w['id'], 'n': n, 'i': i, **{k: it[k] for k in 'rpt'}})
        meta['tahrirat_kutub'].append({**w, 'secs': [x.get('s') or x.get('t') or 0 for x in secs]})
    for s, items in by.items():
        dump(os.path.join(out, 'data', 'tahrirat', 'kutub', f'{s}.json'), items)
    meta['tahrirat_kutub_surahs'] = sorted(by)


def tahrir_nashr(out):
    """عزو الأوجه إلى الكتب من «تحرير النشر» (data/tahrir-nashr/nashr.json، من scripts/gen_tahrir_nashr.py):
    الكتاب كله في data/tahrir-nashr/book.json لصفحته، وفقرات كل سورة في data/tahrir-nashr/{s}.json للوح الكلمة والآية."""
    f = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'data', 'tahrir-nashr', 'nashr.json')
    if not os.path.exists(f): return []
    d = json.load(open(f, encoding='utf-8'))
    dump(os.path.join(out, 'data', 'tahrir-nashr', 'book.json'), d)
    by = {}
    for i, it in enumerate(d['items']):
        for s in {int(k.split(':')[0]) for k in it.get('k', [])}:
            by.setdefault(s, []).append(dict(it, i=i, k=[k for k in it['k'] if k.startswith(f'{s}:')]))
    for s, items in by.items():
        dump(os.path.join(out, 'data', 'tahrir-nashr', f'{s}.json'),
             {'surah': s, 'items': items, **{k: d[k] for k in ('marja', 'status', 'source', 'qurra')}})
    return sorted(by)


def ghayth(out):
    """«غيث النفع في القراءات السبع» (data/ghayth/book.json، من scripts/gen_ghayth.py): ملف لكل سورة data/ghayth/{s}.json
    فيه قسمها من الكتاب على ترتيبه، و0.json لما قبل الفاتحة و115.json لتكميل الختم. و«x» فقرات ذُكرت في سورة أخرى وكلماتها من هذه."""
    f = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'data', 'ghayth', 'book.json')
    if not os.path.exists(f): return []
    d = json.load(open(f, encoding='utf-8'))
    files = {}
    for sec in d['secs']:
        n = sec.get('s') or (115 if 114 in files else 0)
        files.setdefault(n, {'surah': n, 'secs': [], 'x': []})['secs'].append({'t': sec['t'], 'items': sec['items']})
    for sec in d['secs']:
        for it in sec['items']:
            for s in {int(k.split(':')[0]) for k in it.get('k', [])} - {sec.get('s')}:
                files[s]['x'].append(dict(it, sec=sec['s']))
    for n, x in files.items():
        dump(os.path.join(out, 'data', 'ghayth', f'{n}.json'), {**x, **{k: d[k] for k in ('marja', 'status', 'source')}})
    return sorted(n for n in files if 1 <= n <= 114)


TAWJIH_MT_PART = 250_000  # بايت تقريبًا لكل جزء، ليحمّل القارئ ما يخص كلمته لا السورة كلها


def tawjih_mt(out):
    """توجيه القراءات المتواترة (data/tawjih-mt/{سورة}.json، من scripts/tawjih/mutawatir.py): خلاصة كل موضع
    ثم نصوص أهل التوجيه كاملة. فهرس لكل سورة data/tawjih-mt/{s}.json: المصادر، و«keys» كلمة ← [جزء، رتبة]،
    و«refs» كلمة ← كلمة تقدم توجيهها في سورة سابقة، و«ref» في المسألة مثلها ومعها نصوص هذا الموضع؛ والمسائل في أجزاء data/tawjih-mt/{s}-{جزء}.json.
    والأصول في usul.json: مفتاحها اسم القاعدة أو الباب كما في لوح الكلمة، أو كلمة بعينها، ولكل مفتاح مسائل [[جزء، رتبة]…]."""
    src = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'data', 'tawjih-mt')
    dst = os.path.join(out, 'data', 'tawjih-mt')
    done = []
    for f in sorted(os.listdir(src)) if os.path.isdir(src) else []:
        if not f.endswith('.json'): continue
        d = json.load(open(os.path.join(src, f), encoding='utf-8'))
        parts, size, keys = [[]], 0, {}
        for it in d['items']:
            n = len(json.dumps(it, ensure_ascii=False).encode())
            if parts[-1] and size + n > TAWJIH_MT_PART: parts.append([]); size = 0
            at = [len(parts) - 1, len(parts[-1])]
            for k in it['keys']:
                if d['surah'] == 'usul': keys.setdefault(k, []).append(at)
                else: keys[k] = at
            parts[-1].append({k: it[k] for k in ('khulasa', 'ref', 'texts') if k in it}); size += n
        for i, p in enumerate(parts): dump(os.path.join(dst, f"{d['surah']}-{i}.json"), p)
        dump(os.path.join(dst, f"{d['surah']}.json"), {'sources': d['sources'], 'keys': keys, 'refs': d.get('refs', {})})
        done.append(d['surah'])
    return [s for s in done if s != 'usul'], 'usul' in done


def athar(out):
    """أثر القراءتين من أبحاث المعاصرين (data/athar/{باب}.json، بنص الباحث): تُنسخ الأبواب كما هي، ومعها في meta
    أسماؤها وأعدادها، وكلمة ← [[باب، رتبة]…] ليعرف لوح الكلمة موضعه بلا تحميل."""
    src = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'data', 'athar')
    doors, keys = [], {}
    for id in ('anbiya', 'sira', 'usra'):
        d = json.load(open(os.path.join(src, f'{id}.json'), encoding='utf-8'))
        dump(os.path.join(out, 'data', 'athar', f'{id}.json'), d)
        doors.append({'id': id, 'name': d['name'], 'n': len(d['items'])})
        for i, it in enumerate(d['items']):
            for k in it['keys']: keys.setdefault(k, []).append([id, i])
    return {'doors': doors, 'keys': keys}


def takbir(out):
    """التكبير عند ختم المصحف (data/takbir/takbir.json): جدول العمل من المتنين، ونصوص القراء والمحدثين والفقهاء."""
    src = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'data', 'takbir', 'takbir.json')
    dump(os.path.join(out, 'data', 'takbir.json'), json.load(open(src, encoding='utf-8')))


def tawjih(out):
    """توجيه القراءات الشاذة (data/tawjih/*.json، ملف لكل مصدر، من scripts/tawjih):
    تُفرَّق مواضعه على السور data/tawjih/{s}.json، ولكل موضع مصدره، و«items» فيه مواقع
    قراءاته في data/shadh/{s}.json. ويكتب فهرسًا data/tawjih/index.json لقائمة التوجيه."""
    src = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'data', 'tawjih')
    by, idx = {}, {}
    for f in sorted(os.listdir(src)) if os.path.isdir(src) else []:
        if not f.endswith('.json'): continue
        d = json.load(open(os.path.join(src, f), encoding='utf-8'))
        sid = f[:-5]
        meta = {k: d[k] for k in ('source', 'status') if k in d}
        for e in d['entries']:
            b = by.setdefault(e['s'], {'surah': e['s'], 'sources': {}, 'entries': []})
            b['sources'][sid] = meta
            b['entries'].append({k: v for k, v in e.items() if k not in ('win_score', 's')} | {'src': sid})
            idx.setdefault(e['s'], {}).setdefault(sid, 0)
            idx[e['s']][sid] += 1
    for s, b in by.items():
        dump(os.path.join(out, 'data', 'tawjih', f'{s}.json'), b)
    dump(os.path.join(out, 'data', 'tawjih', 'index.json'), {'surahs': {str(s): idx[s] for s in sorted(idx)}})
    return sorted(by)


def nusus(out):
    """نصوص «التيسير» و«تحبير التيسير» (data/nusus، من scripts/nusus): ملف لكل سورة data/nusus/{s}.json
    فيه البنود وخريطة الكلمة ← أرقام بنودها. البند العام («حيث وقع»، «وشبهه») يُربط بكل كلمة لها الرسم نفسه،
    إلا كلمة لها بند خاص بها في الكتاب نفسه. وأبواب الأصول تُنسخ كما هي في data/nusus/abwab.json."""
    here = os.path.dirname(os.path.abspath(__file__))
    src = os.path.join(here, '..', 'data', 'nusus')
    if not os.path.isdir(src):
        return []
    sys.path.insert(0, os.path.join(here, 'nusus'))
    from extract import skel, WORDS
    words = [l.rstrip('\n').split('\t') for l in open(WORDS, encoding='utf-8')][1:]
    sk = {w[0]: skel(w[3]) for w in words}
    # أصل الرسم بلا سوابق (و، ف، ال): «لبيوت» و«بيوت»، «وبرهيم» و«برهيم»
    def base(x):
        x = re.sub('^[وف]', '', x) if len(x) > 3 else x
        x = x[1:] if x.startswith('ل') and len(x) > 3 else x
        c = re.sub('[ايو]', '', x)    # وبلا حروف المد: «إبرهيم» في البقرة و«إبرهم» بعدها
        return c if len(c) > 2 else x
    per = defaultdict(lambda: {'items': [], 'keys': defaultdict(list)})
    sources = {}
    # مواضع الفرش بترتيب المصحف: (سورة، [(الكلمات، قيود الأوجه)])
    farsh = []
    for s in range(1, 115):
        f = os.path.join(out, 'data', 'khilaf', f'{s}.json')
        if not os.path.exists(f):
            continue
        sps = []
        for sp in json.load(open(f, encoding='utf-8'))['spans']:
            if sp.get('rule') is None and sp['wujuh'] and all(w['kind'] == 'farsh' for w in sp['wujuh']):
                sps.append((sp['keys'], tuple(sorted(w['desc'] or '' for w in sp['wujuh'])),
                            frozenset(a['who'] for w in sp['wujuh'] if not w['hafs'] for a in w['attrs'])))
        sps.sort(key=lambda x: tuple(int(n) for n in x[0][0].split(':')))
        farsh.append((s, sps))
    for key in ('taysir', 'tahbir'):
        f = os.path.join(src, f'{key}.json')
        if not os.path.exists(f):
            continue
        d = json.load(open(f, encoding='utf-8'))
        sources[key] = d['source']
        direct = {k for it in d['items'] for k in it['k']}
        general = defaultdict(list)
        for it in d['items']:
            if it.get('g'):
                for k in it['k']:
                    general[sk[k]].append(it)
        targets = defaultdict(set)  # (سورة، بند) ← الكلمات
        for it in d['items']:
            for k in it['k']:
                targets[(int(k.split(':')[0]), id(it))].add(k)
        for k, s_ in sk.items():
            if k in direct:
                continue
            for it in general.get(s_, []):
                targets[(int(k.split(':')[0]), id(it))].add(k)
        byid = {id(it): it for it in d['items']}
        # الكلمة المحال عليها: ذكر المؤلف الحرف مرة واحدة ثم أحال («وكذلك ما بعده»)، فلا بند لها.
        # تأخذ نص أقرب موضع قبلها له بند وأوجهه بالقيود نفسها: في السورة نفسها بأول الرسم نفسه (وأنه، وأنا)، أو بالرسم نفسه كله في سورة قبلها
        linked = defaultdict(set)
        for (s, i), ks in targets.items():
            for k in ks:
                linked[k].add(i)
        prev_s, prev_sk, prev_b = {}, {}, {}
        for s, sps in farsh:
            for keys, sig, rd in sps:
                have = set().union(*(linked.get(k, set()) for k in keys))
                w0 = sk.get(keys[0], '')
                if not have:
                    have = prev_s.get((s, w0[:2], sig)) or (len(w0) > 2 and prev_sk.get((w0, sig))) or set()
                    if not have and len(base(w0)) > 2:    # الأصل نفسه في سورة قبلها، يشترك معه في قيد وجه وفي قارئ واحد على الأقل
                        have = next((h for sg, r, h in reversed(prev_b.get(base(w0), [])) if set(sg) & set(sig) and r & rd), set())
                    for i in have:
                        targets[(s, i)].update(keys)
                if have:
                    prev_s[(s, w0[:2], sig)] = have
                    prev_sk[(w0, sig)] = have
                    prev_b.setdefault(base(w0), []).append((sig, rd, have))
        for (s, i), ks in targets.items():
            it = byid[i]
            S = per[s]
            n = len(S['items'])
            S['items'].append({'b': key, 't': it['t'], 'p': it['p']})
            for k in ks:
                S['keys'][k].append(n)
    for s, S in per.items():
        dump(os.path.join(out, 'data', 'nusus', f'{s}.json'), {'items': S['items'], 'keys': S['keys']})
    ab = os.path.join(src, 'abwab.json')
    if os.path.exists(ab):
        dump(os.path.join(out, 'data', 'nusus', 'abwab.json'), json.load(open(ab, encoding='utf-8')))
    # نص «النشر» في كل قاعدة من الأصول (scripts/nusus/nashr_usul، لعدسة «الطيبة»): يُنسخ كما هو
    nu = os.path.join(src, 'nashr_usul.json')
    if os.path.exists(nu):
        dump(os.path.join(out, 'data', 'nusus', 'nashr_usul.json'), json.load(open(nu, encoding='utf-8')))
    return {'surahs': sorted(per), 'sources': sources, 'nashr_usul': os.path.exists(nu)}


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
        d.pop('_tk', None)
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
        'abwab': [n for n, in q(db, "SELECT a.name FROM maknaz.abwab a LEFT JOIN maknaz.abwab p ON p.id = a.parent_id "
                                    "WHERE 'التجويد' NOT IN (a.name, COALESCE(p.name, '')) "
                                    "ORDER BY COALESCE(p.sort_order, a.sort_order), a.parent_id IS NOT NULL, a.sort_order")],
        # أحكام التجويد لحفص بأبوابها وتعريفها ولونها وعدد مواضعها وشواهدها (مصحف التجويد ولوحة الكلمة وصفحة #j)
        'tajweed': tajweed(db, marqum, out),
        'matn': {k: next((i for i, x in sources.items() if x['title'].startswith(v)), None) for k, v in MATN_SOURCE.items()},
        'waqf_surahs': sorted(s for s, d in by_surah.items() if d.get('waqf')),
        # أبواب الأصول المدخلة على النشر: فيها تُعرض قواعد النشر وحدها مع «الطيبة»، وفي غيرها قواعد الشاطبية والدرة مع تنبيه
        'usul_tayyiba': [b for b, in q(db, "SELECT DISTINCT b.name FROM maknaz.usul_rules r JOIN maknaz.abwab b ON b.id = r.bab_id "
                                           "WHERE r.conditions->>'marja' = 'tayyiba' ORDER BY 1")],
        'counts': {'waqf': sum(len(d.get('waqf', [])) for d in by_surah.values()),
                   'usul': sum(len(d.get('occ', [])) for d in by_surah.values()),
                   'spans': sum(len(d['spans']) for d in by_surah.values()),
                   'wujuh': sum(len(sp['wujuh']) for d in by_surah.values() for sp in d['spans'])},
    }
    meta['mutun'] = mutun(db, out)
    meta['shadh_surahs'] = shawadh(out)
    meta['radd_surahs'] = radd(out)
    meta['tawjih_surahs'] = tawjih(out)
    meta['tawjih_mt_surahs'], meta['tawjih_mt_usul'] = tawjih_mt(out)
    meta['athar'] = athar(out)
    takbir(out)
    meta['tahrirat_surahs'] = tahrirat(out)
    tahrirat_kutub(out, meta)
    meta['tahrir_nashr_surahs'] = tahrir_nashr(out)
    meta['ghayth_surahs'] = ghayth(out)
    meta['nusus'] = nusus(out)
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
    # مصحف التجويد الملوّن: خطوط صفحات المجمع الملوّنة (QCF v4، طبقات ألوان COLR/CPAL) بصيغة woff2 كخطوط v2،
    # والضغط لا يمس الجداول (تبقى طبقات الألوان ولوحاتها)
    import zipfile
    os.makedirs(os.path.join(cache, 'tajweed'), exist_ok=True)
    with zipfile.ZipFile(os.path.join(F, 'page-fonts', 'qpc-v4-tajweed-color-604-pages.zip')) as z:
        for n in range(1, 605):
            dst = os.path.join(cache, 'tajweed', f'p{n}.woff2')
            if not os.path.exists(dst):
                f = TTFont(io.BytesIO(z.read(f'p{n}.ttf'))); f.flavor = 'woff2'; f.save(dst)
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
