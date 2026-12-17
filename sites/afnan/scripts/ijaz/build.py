#!/usr/bin/env python3
"""وجوه الإعجاز من كتب الإعجاز الأولى (الرماني، الخطابي، الجرجاني).

المصدر: scripts/ijaz/quotes.json، وكل نقل فيه منقول بلفظه من الكتاب في خزانة المعارف
وفُحص حرفًا بحرف بأداة verify_quotes قبل إدخاله. الآيات (anchors) محددة يدويًّا،
والسكربت يتحقق من أن نص كل آية في المصحف موجود في النقل أو أن النقل يشرحها.

    python3 scripts/ijaz/build.py           # يكتب content/ijaz/NNN.json
    python3 scripts/ijaz/build.py --check   # يطبع ما لم يُعثر على لفظه في النقل
"""
import json, re, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
SRC = Path(__file__).with_name('quotes.json')
OUT = ROOT / 'content' / 'ijaz'
QURAN = json.loads((ROOT / 'src' / 'data' / 'quran.json').read_text())['ayat']
SPEAKER = {'rummani': 'الرماني', 'khattabi': 'الخطابي', 'jurjani-dalail': 'عبد القاهر الجرجاني', 'jurjani-shafiya': 'عبد القاهر الجرجاني', 'baqillani': 'الباقلاني'}


def skel(t):
    t = re.sub('[ً-ٰٟۖ-ۭـ]', '', t)
    t = re.sub('[اٱأإآءئؤوىيۥۦ]', '', t).replace('ة', 'ه')
    return re.sub('[^ء-ي ]', '', re.sub(r'\s+', ' ', t)).split()


def found(s, a, text):
    """هل في النقل ثلاث كلمات متتالية من الآية؟"""
    q = ' '.join(skel(text))
    w = skel(QURAN[f'{s}:{a}']['t'])
    return any(' '.join(w[i:i + 3]) in q for i in range(max(1, len(w) - 2)))


def main():
    items = json.loads(SRC.read_text())
    by_s = {}
    for it in items:
        anchors = []
        for an in it['anchors']:
            s, a, to = an[0], an[1], (an[2] if len(an) > 2 else None)
            assert f'{s}:{a}' in QURAN, an
            x = {'s': s, 'a': a, 'role': 'main'}
            if to: x['to'] = to
            anchors.append(x)
            if '--check' in sys.argv and not any(found(s, b, it['text']) for b in range(a, (to or a) + 1)):
                print('لا لفظ في النقل:', it['key'], f'{s}:{a}')
        ev = {'book': it['book'], 'loc': it['loc'], 'speaker': SPEAKER[it['book']],
              'text': it['text'], 'verified': True}
        if it.get('note'): ev['note'] = it['note']
        e = {'id': f"ijaz-{it['key']}", 'kind': 'ijaz', 'scope': 'ayah', 'status': 'draft',
             'title': it.get('title') or f"{it['type']} عند {SPEAKER[it['book']]}",
             'anchors': anchors, 'evidence': [ev]}
        if it.get('summary'): e['summary'] = it['summary']
        by_s.setdefault(anchors[0]['s'], []).append(e)
    OUT.mkdir(exist_ok=True)
    for f in OUT.glob('*.json'): f.unlink()
    for s, es in sorted(by_s.items()):
        es.sort(key=lambda e: (e['anchors'][0]['a'], e['id']))
        (OUT / f'{s:03}.json').write_text('[\n' + ',\n'.join(json.dumps(e, ensure_ascii=False) for e in es) + '\n]\n')
    print(f'{len(items)} مدخلًا في {len(by_s)} سورة، {sum(len(i["anchors"]) for i in items)} موضعًا')


if __name__ == '__main__':
    main()
