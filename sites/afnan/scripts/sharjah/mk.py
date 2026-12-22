"""يكتب content/sharjah/NNN.json من مواصفة مختصرة مستخرجة من «التفسير الموضوعي لسور القرآن الكريم» (جامعة الشارقة؛ خزانة المعارف 1300247).

الاستعمال: python3 scripts/sharjah/mk.py < spec.txt   (من مجلد sites/afnan)
المواصفة سطور، كل سطر حقول مفصولة بـ « | »:
  S | رقم السورة | اسمها | اسم السورة قبلها
  MS | خلاصة المحور (تحرير)
  M | ج/ص | نص المحور بلفظه | ملاحظة اختيارية
  I | ج/ص | عنوان المناسبة | النص بلفظه          (مناسبات داخل السورة)
  P | ج/ص | عنوان المناسبة | النص بلفظه          (مناسبتها لما قبلها)
  Q | من | إلى | عنوان المقطع بلفظه أو - | ج/ص   (المقاطع؛ «-» = بلا عنوان في الكتاب)
  V                                            (النقول طوبقت على خزانة المعارف)
  END                                          (نهاية سورة؛ يجوز أكثر من سورة في المواصفة)
"""
import json, sys, os

ORD = ['الأول', 'الثاني', 'الثالث', 'الرابع', 'الخامس', 'السادس', 'السابع', 'الثامن', 'التاسع', 'العاشر',
       'الحادي عشر', 'الثاني عشر', 'الثالث عشر', 'الرابع عشر', 'الخامس عشر', 'السادس عشر', 'السابع عشر', 'الثامن عشر', 'التاسع عشر', 'العشرون']
AR = str.maketrans('0123456789', '٠١٢٣٤٥٦٧٨٩')


def build(sp):
    n, name, prev = sp['S']
    n = int(n)
    out, ver = [], sp.get('V', False)
    ev = lambda loc, text, note=None: {k: v for k, v in (('book', 'sharjah'), ('loc', loc), ('text', text), ('note', note or None), ('verified', ver)) if v is not None}
    if sp['M']:
        out.append({'id': f'mihwar-{n}', 'kind': 'maqsad', 'title': f'محور سورة {name}', 'status': 'draft',
                    'summary': sp.get('MS') or f'محور سورة {name} في «التفسير الموضوعي لسور القرآن الكريم».',
                    'anchors': [{'s': n}], 'evidence': [ev(*m) for m in sp['M']]})
    if sp['I']:
        heads = '، '.join(dict.fromkeys(i[1] for i in sp['I']))
        out.append({'id': f'mun-in-{n}', 'kind': 'munasaba', 'scope': 'surah', 'title': f'مناسبات سورة {name}', 'status': 'draft',
                    'summary': f'مناسبات سورة {name} في «التفسير الموضوعي لسور القرآن الكريم»: {heads}.',
                    'anchors': [{'s': n}], 'evidence': [ev(loc, text, note) for loc, note, text in sp['I']]})
    if sp['P'] and n > 1:
        out.append({'id': f'mun-{n-1}-{n}-sharjah', 'kind': 'munasaba', 'scope': 'surah_surah', 'title': f'{prev} و{name}', 'status': 'draft',
                    'summary': f'مناسبة سورة {name} لسورة {prev} قبلها في «التفسير الموضوعي لسور القرآن الكريم».',
                    'anchors': [{'s': n - 1, 'role': 'from'}, {'s': n, 'role': 'to'}], 'evidence': [ev(loc, text, note) for loc, note, text in sp['P']]})
    if sp['Q']:
        untitled = all(q[2] == '-' for q in sp['Q'])
        secs = []
        for i, (a, b, t, loc) in enumerate(sp['Q']):
            secs.append({'from': int(a), 'to': int(b), 'title': t if t != '-' else f'المقطع {ORD[i] if i < len(ORD) else i + 1}', **({'loc': loc} if loc else {})})
        e = {'id': f'maqati-sharjah-{n}', 'kind': 'maqati', 'title': f'مقاطع سورة {name} في التفسير الموضوعي', 'status': 'draft',
             'summary': f'قُسّمت سورة {name} في «التفسير الموضوعي لسور القرآن الكريم» إلى ' + ('مقطعين' if len(secs) == 2 else f'{str(len(secs)).translate(AR)} مقاطع') + ('، ولم توضع لها عناوين.' if untitled else '، بعناوينها في الكتاب.'),
             'book': 'sharjah', 'anchors': [{'s': n}], 'sections': secs}
        if untitled: e['untitled'] = True
        out.append(e)
    p = f'content/sharjah/{n:03d}.json'
    with open(p, 'w', encoding='utf-8') as f:
        json.dump(out, f, ensure_ascii=False, indent=1); f.write('\n')
    print(p, len(out), 'مدخل')


sp = None
for line in sys.stdin.read().splitlines():
    if not line.strip(): continue
    f = [x.strip() for x in line.split(' | ')]
    k = f[0]
    if k == 'S': sp = {'S': f[1:4], 'M': [], 'I': [], 'P': [], 'Q': []}
    elif k == 'MS': sp['MS'] = f[1]
    elif k == 'M': sp['M'].append((f[1], f[2], f[3] if len(f) > 3 else None))
    elif k in ('I', 'P'): sp[k].append((f[1], f[2], f[3]))
    elif k == 'Q': sp['Q'].append((f[1], f[2], f[3], f[4] if len(f) > 4 else ''))
    elif k == 'V': sp['V'] = True
    elif k == 'END': build(sp); sp = None
if sp: build(sp)
