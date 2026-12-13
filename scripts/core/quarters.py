"""يستخرج أوائل أرباع الأحزاب (۞) لمصحف المدينة من بيانات مرقوم، ويكتبها في packages/mushaf/data/quarters.json.

مصدر العلامات: sites/marqum/web/data/v2/{صفحة}.json (الحقل v["1"] = رقم الربع على طريقة المشارقة،
وفيه الأرباع الـ240 كلها، ومنها الـ41 التي تبدأ بها سور ولا تُرسم عليها العلامة).
تُطابَق كلمات كل سطر بكلمات المصحف في packages/mushaf/data/mushaf-pages.json بترتيبها، فيخرج مفتاح
الكلمة بالترقيم المشترك (سورة:آية:كلمة) دون أي تغيير فيه. الناتج: قائمة من 240 «سورة:آية».

الاستعمال (من جذر المستودع): python3 scripts/core/quarters.py
"""
import json, sys

MP = 'packages/mushaf/data/mushaf-pages.json'
OUT = 'packages/mushaf/data/quarters.json'


def main():
    mp = json.load(open(MP, encoding='utf8'))
    q = {}
    for pg in mp['pages']:
        d = json.load(open(f"sites/marqum/web/data/v2/{pg['p']}.json", encoding='utf8'))
        ml = [L for L in pg['l'] if L['t'] == 'a']
        ql = [L for L in d['l'] if L['t'] == 'a']
        assert len(ml) == len(ql), f"page {pg['p']}: line count differs"
        for a, b in zip(ml, ql):
            keys = [t[0] for t in a['k'] if t[0]]
            words = [w for w in b['k'] if 'm' not in w]
            assert len(keys) == sum(1 for w in words if w.get('g')), f"page {pg['p']}: word count differs"
            pend, gi = None, 0
            for w in words:
                if w.get('v', {}).get('1'):
                    pend = w['v']['1']
                if w.get('g'):
                    if pend:
                        q[pend] = keys[gi]
                        pend = None
                    gi += 1
    assert sorted(q) == list(range(1, 241)), 'expected 240 quarters'
    assert all(k.endswith(':1') for k in q.values()), 'a quarter should start at the first word of an ayah'
    out = [q[i].rsplit(':', 1)[0] for i in range(1, 241)]
    json.dump(out, open(OUT, 'w', encoding='utf8'), ensure_ascii=False, separators=(',', ':'))
    print(f'{OUT}: {len(out)} quarters')


if __name__ == '__main__':
    sys.exit(main())
