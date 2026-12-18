import json
ROOT = '/home/user/mathaba/sites/maknaz'
B = json.load(open(f'{ROOT}/data/usul/699_waqf_hamza.json'))['rules']
TAY = {'ibdal': [241], 'naql': [241], 'alif_mid': [242], 'alif_final': [242, 253], 'idgham': [243], 'ya': [244], 'waw': [244], 'bb': [245]}
def tok(a):
    n = a['p'].replace(' ', '_')
    return n + ('/' + a['qari'].replace(' ', '_') if a.get('qari') and a['p'] in ('قالون', 'ورش', 'هشام', 'ابن ذكوان') else '')
rules = []
for i, r in enumerate(B):
    ops = r['match']['args']['ops']; tay = sorted({v for o in ops for v in TAY.get(o, [])} | {240})
    his = r['match']['args'].get('hisham', 'none') != 'none'
    ws = []
    for j, w in enumerate(r['wujuh']):
        names = [tok(a) for a in w['who']]
        if j == 0:
            if his: names = [n for n in names if not n.startswith('هشام')] + ['هشام/ابن_عامر~:hisham']
            ws.append({'bw': 0, 'tay': tay, 'who': ' '.join(names)}); continue
        out = []
        for n in names:
            if n.startswith('هشام'): out.append('هشام/ابن_عامر~:hisham')
            elif n == 'حمزة': out.append('حمزة')
            else: out.append(n)
        ws.append({'bw': j, 'tay': sorted(set(tay + ([253] if any(n.startswith('هشام') for n in names) else []))), 'who': ' '.join(out)})
    rules.append({'base': ('699_waqf_hamza', i), 'text': 'hamza',
                  'rule': (r['rule'].replace('هشام', 'هشام بخلف عنه') if his else r['rule']).replace('على قياس الشاطبية', 'على القياس'), 'wujuh': ws})
SPEC = {'out': '810_nashr_waqf_hamza', 'title': 'أصول النشر (١٢): وقف حمزة وهشام على الهمز، على الطيبة والنشر',
 'q': {'hamza': (438, 'وقد اختص حمزه بذلك من حيث ان قراءته', 'الا باثر'),
       'hisham': (438, 'وعلى تسهيل المتطرف منه هشام بن عمار في احد وجهيه', 'في احد وجهيه')},
 'rules': rules}
