# يفصل نسب النشر من 691 (الإدغام الكبير: المثلان) إلى قواعد مستقلة 802، ويحذفها من 691
import json
R='/home/user/mathaba/sites/maknaz/'
d=json.load(open(R+'data/usul/691_idgham_mithlayn.json'))
NT={k for k,v in d['texts'].items() if v['source']=='النشر'}
TAY={0:[122,123,124],1:[122,123,125,126]}
n={'title':'أصول النشر (٣): الإدغام الكبير، المثلان، على الطيبة والنشر','marja':'tayyiba','out':'db/seed/802_nusul_idgham_mithlayn.sql',
   'texts':{k:v for k,v in d['texts'].items() if k in NT},'rules':[]}
for i,r in enumerate(d['rules']):
    nr={k:v for k,v in r.items() if k!='wujuh'}; nr['wujuh']=[]
    nr['text']='n_kalima' if i==0 else 'n_idgham'
    nr['rule']=('لم يُدغم من المثلين في كلمة إلا «مناسككم» و«ما سلككم»: يدغمهما أبو عمرو من روايتي الدوري والسوسي بخلف عنهما، والباقون بالإظهار.' if i==0 else
      'المثلان في كلمتين: يدغم الأول في الثاني أبو عمرو من روايتي الدوري والسوسي بخلف عنهما، ووافقه يعقوب في «والصاحب بالجنب»، ورويس في كلمات معدودة (بعضها بخلف عنه)، والباقون بالإظهار.')
    for w in r['wujuh']:
        nw={k:v for k,v in w.items() if k not in ('who','shahid')}
        nw['shahid']=[['الطيبة',x] for x in TAY[i]]
        nw['who']=[a for a in w['who'] if a.get('text') in NT]
        w['who']=[a for a in w['who'] if a.get('text') not in NT]
        nr['wujuh'].append(nw)
    n['rules'].append(nr)
d['texts']={k:v for k,v in d['texts'].items() if k not in NT}
open(R+'data/usul/691_idgham_mithlayn.json','w').write(json.dumps(d,ensure_ascii=False,indent=1)+'\n')
open(R+'data/usul/802_nashr_idgham_mithlayn.json','w').write(json.dumps(n,ensure_ascii=False,indent=1)+'\n')
