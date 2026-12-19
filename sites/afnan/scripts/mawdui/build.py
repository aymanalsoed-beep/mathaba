"""بناء src/data/mawdui.json (الخريطة الموضوعية) من صفحات الموسوعة المسحوبة.
الاستعمال: python3 scripts/mawdui/scrape.py /tmp/modoee && python3 scripts/mawdui/build.py /tmp/modoee
المصدر: موسوعة التفسير الموضوعي للقرآن الكريم، مركز تفسير للدراسات القرآنية، ط2، 18 مجلدًا (modoee.com).
- الإحالة «في المتن» (core=1): الآية أوردها كاتب البحث، و«عارضة» (0): داخل نقل بين «». الحواشي لا تدخل.
- وزن الآية في الموضوع: كل إحالة على مدى من n آيات تعطي كل آية 1/n.
"""
import json,sys,os,collections
sys.path.insert(0,os.path.dirname(__file__))
import parse as P
CACHE=sys.argv[1] if len(sys.argv)>1 else '/tmp/modoee'
OUT=os.path.join(os.path.dirname(__file__),'../../src/data/mawdui.json')
L=json.load(open(CACHE+'/topics_list.json'))
topics=[]
for t in L:
    if t['id'] in (583,586): continue  # قائمة المصادر، المقدمات
    p,rel=P.parse(f'{CACHE}/raw/r{t["id"]}.html')
    secs=[[lv,h] for lv,h in p.secs]
    refs=[[r['s'],r['a'],r['b'],1 if r['core'] else 0,r['sec']] for r in p.refs]
    # صفحات وُسمت فقرات متنها عناوين <h3> في الموقع: نكتفي بعناوينها الكبرى
    h3=[h for lv,h in secs if lv>0]
    broken=sum(1 for h in h3 if len(h)>55 or h.endswith('.'))
    keep=[i for i,(lv,h) in enumerate(secs) if lv==0] if (h3 and broken/len(h3)>0.25 and broken>8) else list(range(len(secs)))
    m={-1:-1};j=-1
    for i in range(len(secs)):
        if i in keep: j=keep.index(i)
        m[i]=j
    topics.append(dict(id=t['id'],title=t['title'],vol=t['vol'],cat=t['cat'] or 'متفرقات',related=rel,
        secs=[secs[i] for i in keep],refs=[[s,a,b,c,m[sec]] for s,a,b,c,sec in refs]))
ids={t['id'] for t in topics}
for t in topics: t['related']=[r for r in t['related'] if r in ids]
idx=collections.defaultdict(dict)
for t in topics:
    for s,a,b,c,sec in t['refs']:
        for x in range(a,b+1):
            d=idx[f'{s}:{x}'].setdefault(t['id'],[0,0,set()])
            d[0 if c else 1]+=1/(b-a+1)
            if sec>=0: d[2].add(sec)
index={k:sorted([[tid,round(v[0],2),round(v[1],2),sorted(v[2])] for tid,v in d.items()],key=lambda r:(-r[1],-r[2])) for k,d in idx.items()}
out=dict(source=dict(title='موسوعة التفسير الموضوعي للقرآن الكريم',publisher='مركز تفسير للدراسات القرآنية',edition='الطبعة الثانية، 18 مجلدًا',url='https://modoee.com',khizana=1100002),
    status='draft',topics=topics,index=index)
json.dump(out,open(OUT,'w'),ensure_ascii=False,separators=(',',':'))
print(len(topics),'topics',sum(len(t['refs']) for t in topics),'refs',len(index),'ayat')
