"""يبني بيانات قسم المتون في الموقع من data/mutun/*.txt وشروحها data/mutun/sharh/<المتن>/<الشرح>.json.

صيغة المتن: سطر «# العنوان»، وأسطر «@ مفتاح: قيمة»، وعناوين الأبواب «## الباب|الموضع»،
والأبيات «رقم|الصدر|العجز».

لكل متن شروح كثيرة، كل شرح ملف JSON فيه book وshort (الاسم المختصر) وauthor وdeath (سنة الوفاة)
وedition وkhizana اختياريان، وitems، لكل عنصر from وto (أرقام الأبيات) وloc وtext، وbayan وnote اختياريان.

الناتج: web/data/mutun/<المتن>.json (المتن بأبوابه وأبياته وقائمة شروحه مرتبة بالوفاة)،
وweb/data/mutun/<المتن>/s<رقم الباب>.json (مقاطع الشروح على أبيات ذلك الباب) حتى لا يثقل ملف المتن.

الاستعمال: python3 scripts/build_mutun.py
"""
import json, os
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC, OUT = os.path.join(ROOT, 'data', 'mutun'), os.path.join(ROOT, 'web', 'data', 'mutun')
ORDER = [('aqila', 'رسم'), ('mawrid', 'رسم'), ('dhayl', 'ضبط'), ('nazima', 'عدّ'), ('faraid', 'عدّ')]


def parse(path):
    m = {'meta': {}, 'secs': []}
    for line in open(path, encoding='utf8'):
        line = line.rstrip('\n')
        if not line.strip(): continue
        if line.startswith('## '):
            t, _, loc = line[3:].partition('|')
            m['secs'].append({'t': t.strip(), 'loc': loc.strip(), 'v': []})
        elif line.startswith('# '): m['title'] = line[2:].strip()
        elif line.startswith('@ '):
            k, _, v = line[2:].partition(':'); m['meta'][k.strip()] = v.strip()
        else:
            n, a, b = line.split('|')
            m['secs'][-1]['v'].append([int(n), a.strip(), b.strip()])
    return m


def shuruh(mid, nums):
    d = os.path.join(SRC, 'sharh', mid)
    out = []
    for f in sorted(os.listdir(d)) if os.path.isdir(d) else []:
        if not f.endswith('.json'): continue
        sh = json.load(open(os.path.join(d, f), encoding='utf8'))
        sh['id'] = f[:-5]
        for k in ('book', 'short', 'author', 'items'): assert sh.get(k), (mid, f, k)
        for it in sh['items']: assert it['from'] in nums and it['to'] in nums and it['from'] <= it['to'], (mid, f, it['from'])
        out.append(sh)
    return sorted(out, key=lambda s: (s.get('death') or s.get('tartib') or 9999, s['id']))  # الأقدم وفاة أولًا؛ وtartib سنة تقريبية للترتيب وحده لمن لم تثبت وفاته أو المعاصر، ولا تظهر للقارئ


def main():
    os.makedirs(OUT, exist_ok=True)
    index = []
    for mid, fann in ORDER:
        m = parse(os.path.join(SRC, mid + '.txt'))
        nums = [v[0] for s in m['secs'] for v in s['v']]
        assert nums == list(range(nums[0], nums[0] + len(nums))), f'{mid}: ترقيم الأبيات غير متتابع'
        shs = shuruh(mid, nums)
        m['id'], m['fann'] = mid, fann
        m['shuruh'] = [{k: s[k] for k in ('id', 'book', 'short', 'author', 'death', 'edition', 'khizana') if s.get(k)} | {'n': len(s['items'])} for s in shs]
        sd = os.path.join(OUT, mid)
        if os.path.isdir(sd):
            for f in os.listdir(sd): os.remove(os.path.join(sd, f))
        for i, sec in enumerate(m['secs']):  # مقاطع الشروح لكل باب: يدخل المقطع في الباب الذي فيه آخر بيت منه
            lo, hi = sec['v'][0][0], sec['v'][-1][0]
            segs = [{'s': s['id'], 'f': it['from'], 't': it['to'], 'x': it['text'], 'pg': it.get('loc', ''),
                     **{k: it[k] for k in ('bayan', 'note') if it.get(k)}} for s in shs for it in s['items'] if lo <= it['to'] <= hi]
            sec['n'] = len(segs)
            if segs:
                os.makedirs(sd, exist_ok=True)
                json.dump(segs, open(os.path.join(sd, f's{i}.json'), 'w', encoding='utf8'), ensure_ascii=False, separators=(',', ':'))
        json.dump(m, open(os.path.join(OUT, mid + '.json'), 'w', encoding='utf8'), ensure_ascii=False, separators=(',', ':'))
        covered = len({n for s in shs for it in s['items'] for n in range(it['from'], it['to'] + 1)})
        index.append({'id': mid, 'title': m['title'], 'fann': fann, 'nazim': m['meta'].get('الناظم', ''),
                      'count': len(nums), 'partial': m['meta'].get('المنقول', ''), 'shuruh': [s['short'] for s in shs], 'covered': covered})
        print(f'{mid}: {len(nums)} بيتًا، {len(shs)} شروح، مشروح منها {covered}')
    json.dump(index, open(os.path.join(OUT, 'index.json'), 'w', encoding='utf8'), ensure_ascii=False, indent=1)


if __name__ == '__main__':
    main()
