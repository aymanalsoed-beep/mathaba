# نصوص النشر في ملفات data/usul/nashr/*.txt بصيغة verify_quotes: vq.py ملف [ملف...]
import json, sys, re
out = []
for f in sys.argv[1:]:
    jf = f.replace('/nashr/', '/').replace('.txt', '.json')
    J = json.load(open(jf))
    for k, t in J['texts'].items():
        line = open(f, encoding='utf-8').read().split('\n')[t['line'] - 1]
        w = line.split()
        txt = line if len(w) <= 40 else ' '.join(w[:18]) + ' ... ' + ' '.join(w[-18:])
        out.append({'book_id': 22642, 'location': f"ج{t['volume']}/ص{t['page'].split('-')[0]}", 'text': txt})
print(json.dumps(out, ensure_ascii=False))
