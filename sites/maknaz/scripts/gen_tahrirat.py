#!/usr/bin/env python3
"""تحريرات الأوجه: يحوّل data/tahrirat/src/<id>.txt إلى data/tahrirat/<id>.json ويفحصه.
صيغة المصدر: «@ من-إلى | الصفحة | العنوان» ثم سطر نص الكتاب بحروفه و[١] مواضع الحواشي، ثم أسطر:
  ح: رقم | حاشية المحقق      ر: القارئ | منع/خص/صح/عد | خلاصة مكنز      ت: ملحوظة على المطبوع
  python3 -I scripts/gen_tahrirat.py          يكتب ويفحص
  python3 -I scripts/gen_tahrirat.py --check  يفحص أن الناتج مطابق للمصدر"""
import json, pathlib, re, sys
here = pathlib.Path(__file__).resolve().parent.parent
D = here / 'data' / 'tahrirat'
WORKS = {'umda': {'id': 'umda', 'marja': 'tayyiba', 'status': 'draft', 'source': {
    'title': 'عمدة العرفان في تحرير أوجه القرآن', 'author': 'مصطفى بن عبد الرحمن الإزميري', 'death': 1156,
    'khizana_book_id': 1300144, 'page_note': 'ترقيم الصفحات في الخزانة آلي لا يوافق المطبوع، فالعزو بالسورة والموضع'}}}
KIND = {'منع': 'mana', 'خص': 'khass', 'صح': 'sahih', 'عد': 'adad'}
WHO = set('''كل القراء|القراء سوى حمزة|قالون|الأزرق عن ورش|الأصبهاني عن ورش|ابن كثير|البزي|قنبل|أبو عمرو|الدوري عن أبي عمرو|السوسي
هشام|ابن ذكوان|شعبة|حفص|حمزة|خلف عن حمزة|خلاد|الكسائي|أبو الحارث|الدوري عن الكسائي|أبو جعفر|ابن وردان|ابن جماز|يعقوب|رويس|روح|خلف العاشر|إسحاق|إدريس عن خلف العاشر'''.replace('\n', '|').split('|'))
AR = str.maketrans('٠١٢٣٤٥٦٧٨٩', '0123456789')
ayat = {tuple(map(int, l.split('\t', 1)[0].split(':')[:2]))
        for l in (here.parent.parent / 'data/core/words.tsv').read_text(encoding='utf-8').splitlines()[1:]}
err = []

def parse(f):
    items, it = [], None
    for n, l in enumerate(f.read_text(encoding='utf-8').splitlines(), 1):
        l, at = l.strip(), f'{f.name}:{n}'
        if not l or l.startswith('#'): continue
        if l.startswith('@'):
            ref, page, title = [x.strip() for x in l[1:].split('|')]
            a, b = [[int(x) for x in r.split(':')] for r in ref.split('-')]
            if tuple(a) not in ayat or tuple(b) not in ayat or a > b: err.append(f'{at}: موضع غير صحيح {ref}')
            it = {'from': a, 'to': b, 'page': page, 'title': title, 'text': '', 'rules': [], 'notes': [], 'remarks': []}
            items.append(it)
        elif l.startswith('ح: '):
            k, t = l[3:].split(' | ', 1); it['notes'].append({'n': int(k.translate(AR)), 'text': t})
        elif l.startswith('ر: '):
            who, k, t = l[3:].split(' | ', 2); who = who.split('، ')
            for w in who:
                if w not in WHO: err.append(f'{at}: قارئ غير معروف «{w}»')
            if k not in KIND: err.append(f'{at}: نوع غير معروف «{k}»')
            it['rules'].append({'who': who, 'kind': KIND.get(k), 'text': t})
        elif l.startswith('ت: '): it['remarks'].append(l[3:])
        elif it['text']: err.append(f'{at}: سطر نص ثانٍ')
        else: it['text'] = l
    for it in items:
        at = f"{f.name} {it['from']} {it['title']}"
        marks = [int(x.translate(AR)) for x in re.findall(r'\[([٠-٩]+)\]', it['text'])]
        if marks != [x['n'] for x in it['notes']]: err.append(f'{at}: مواضع الحواشي {marks} لا تطابق الحواشي')
        if not it['text']: err.append(f'{at}: بلا نص')
        if not it['rules'] and not it['remarks']: err.append(f'{at}: بلا خلاصة ولا ملحوظة')
        for k in ('notes', 'remarks', 'rules'):
            if not it[k]: del it[k]
    return items

for f in sorted((D / 'src').glob('*.txt')):
    items = parse(f)
    s = json.dumps(dict(WORKS[f.stem], items=items), ensure_ascii=False, indent=1) + '\n'
    o = D / f'{f.stem}.json'
    if '--check' in sys.argv:
        if not o.exists() or o.read_text(encoding='utf-8') != s: err.append(f'{o.name}: لا يطابق مصدره، أعد التوليد')
    elif not err: o.write_text(s, encoding='utf-8')
    print(f"{f.stem}: {len(items)} موضعًا، {sum(len(i.get('rules', [])) for i in items)} حكمًا، {sum(len(i.get('notes', [])) for i in items)} حاشية، {sum(len(i.get('remarks', [])) for i in items)} ملحوظة")
print('\n'.join(err) or 'التحريرات: لا أخطاء')
sys.exit(1 if err else 0)
