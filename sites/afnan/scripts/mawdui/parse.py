"""تحليل صفحة بحث من modoee.com: العناوين، وإحالات الآيات «[السورة: الآية]» مع موضعها، وهل هي في متن البحث أو داخل نقل بين «».
"""
import re,json,html,sys
from html.parser import HTMLParser
import os
S=json.load(open(os.path.join(os.path.dirname(__file__),'../../../../packages/mushaf/data/surahs.json')))
def norm(s):
    s=re.sub(r'[\u064B-\u0652\u0670\u0640]','',s)
    s=s.replace('أ','ا').replace('إ','ا').replace('آ','ا').replace('ى','ي').replace('ة','ه')
    s=re.sub(r'^سوره\s+','',s.strip())
    return re.sub(r'\s+',' ',s).strip()
SN={norm(x['name']):x['n'] for x in S}
AY={x['n']:x['ayat'] for x in S}
ALIAS={'تبارك':67,'المجادلة':58,'ال عمران':3,'الاسراء':17,'بني اسرائيل':17,'غافر':40,'المومن':40,'فصلت':41,'حم السجده':41,'محمد':47,'القتال':47,'الدهر':76,'الانسان':76,'التوبه':9,'براءه':9,'الطلاق':65,'التحريم':66,'المطففين':83,'الملك':67,'النبا':78,'الحشر':59,'الممتحنه':60,'الصف':61,'نوح':71,'الجن':72,'الزمر':39,'سبا':34,'ص':38,'ق':50,'طه':20,'يس':36,'الشوري':42,'الزخرف':43,'الدخان':44,'الجاثيه':45,'الاحقاف':46,'الفتح':48,'الحجرات':49,'الذاريات':51,'الطور':52,'النجم':53,'القمر':54,'الرحمن':55,'الواقعه':56,'الحديد':57,'المجادله':58,'الجمعه':62,'المنافقون':63,'التغابن':64,'القلم':68,'الحاقه':69,'المعارج':70,'المزمل':73,'المدثر':74,'القيامه':75,'المرسلات':77,'النازعات':79,'عبس':80,'التكوير':81,'الانفطار':82,'الانشقاق':84,'البروج':85,'الطارق':86,'الاعلي':87,'الغاشيه':88,'الفجر':89,'البلد':90,'الشمس':91,'الليل':92,'الضحي':93,'الشرح':94,'الانشراح':94,'التين':95,'العلق':96,'القدر':97,'البينه':98,'الزلزله':99,'العاديات':100,'القارعه':101,'التكاثر':102,'العصر':103,'الهمزه':104,'الفيل':105,'قريش':106,'الماعون':107,'الكوثر':108,'الكافرون':109,'النصر':110,'المسد':111,'الاخلاص':112,'الفلق':113,'الناس':114}
for k,v in ALIAS.items(): SN.setdefault(k,v)
D=str.maketrans('٠١٢٣٤٥٦٧٨٩۰۱۲۳۴۵۶۷۸۹','01234567890123456789')
bad=[]
RAW=re.compile(r'\[\s*([^\[\]:<>]{1,20}?)\s*:\s*([0-9٠-٩][0-9٠-٩\s\-–،,و]*)\]')
def parse_ref(t,quiet=False):
    t=html.unescape(t).translate(D).strip().strip('[]').strip()
    m=re.match(r'(.+?)\s*[:：]\s*(.+)$',t)
    if not m: bad.append(t); return []
    s=SN.get(norm(m.group(1))) or SN.get(norm(m.group(1)).replace(' ',''))
    if not s:
        if not quiet: bad.append(t)
        return []
    out=[]
    for part in re.split(r'[،,و]+',m.group(2)):
        nums=[int(x) for x in re.findall(r'\d+',part)]
        if not nums: continue
        a,b=nums[0],nums[-1]
        if b<a: b=a
        if a<1 or b>AY[s]: bad.append(t); continue
        out.append((s,a,b))
    return out
CORE_RE=re.compile(r'(قال|وقال|قوله|كقوله|يقول|ويقول|وفي قوله|في قوله|نحو|ومنه|ومن ذلك|ذلك|تعالى|سبحانه|عز وجل|جل|ثناؤه|شأنه)[^.«»]{0,25}[:،]?\s*$')
class P(HTMLParser):
    def __init__(s):
        super().__init__(); s.secs=[]; s.path=['','','']; s.cur=None; s.buf=''; s.refs=[]; s.inbody=False; s.depth=0; s.stop=False
        s.text=[]; s.inref=False; s.refbuf=''; s.tag=None; s.par=''; s.ayahbuf=''; s.inayah=False; s.infn=False; s.paras=[]
    def handle_starttag(s,tag,attrs):
        a=dict(attrs); c=a.get('class','') or ''
        if 'research-body' in c: s.inbody=True
        if not s.inbody or s.stop: return
        if a.get('id')=='footnotes' or 'footnotes' in c: s.stop=True; return
        if tag in('h2','h3','h4'): s.tag=tag; s.buf=''; s.par=''; s.hrefs=len(s.refs)
        if tag=='span' and 'ayah-ref' in c: s.inref=True; s.refbuf=''
        elif tag=='span' and c=='ayah': s.inayah=True; s.ayahbuf=''
        if tag=='sup' and 'fn' in c: s.infn=True
        if tag=='p': s.par=''
    def handle_endtag(s,tag):
        if not s.inbody or s.stop: return
        if tag in('h2','h3','h4') and s.tag==tag:
            t=re.sub(r'\s+',' ',s.buf).strip(); lv={'h2':0,'h3':1,'h4':2}[tag]
            s.tag=None
            if len(t)>90 or len(s.refs)>s.hrefs or '«' in t: s.par=''; return
            s.path[lv]=t
            for i in range(lv+1,3): s.path[i]=''
            s.secs.append((lv,t)); s.tag=None
        if tag=='span' and s.inref:
            s.inref=False
            ctx=s.par
            q=ctx.count('«')-ctx.count('»')
            pre=ctx[:-len(s.lastayah)] if s.lastayah and ctx.endswith(s.lastayah) else ctx
            pre=pre.rstrip()
            core= q<=0
            for (su,a,b) in parse_ref(s.refbuf):
                s.refs.append(dict(s=su,a=a,b=b,core=core,sec=len(s.secs)-1,txt=s.lastayah[:200]))
            s.par+=' '+s.refbuf
            s.lastayah=''
        elif tag=='span' and s.inayah:
            s.inayah=False; s.lastayah=s.ayahbuf; s.par+=s.ayahbuf
        if tag=='sup': s.infn=False
        if tag=='p':
            s.paras.append((len(s.secs)-1,s.par)); s.par=''
    lastayah=''
    def handle_data(s,d):
        if not s.inbody or s.stop or s.infn: return
        if s.inref: s.refbuf+=d; return
        if s.inayah: s.ayahbuf+=d; return
        if s.tag: s.buf+=d
        for m in RAW.finditer(d):
            pre=s.par+d[:m.start()]
            q=pre.count('«')-pre.count('»')
            for (su,a,b) in parse_ref(m.group(0),quiet=True):
                s.refs.append(dict(s=su,a=a,b=b,core=q<=0,sec=len(s.secs)-1,txt=s.lastayah[:200],raw=1))
            s.lastayah=''
        s.par+=d
def parse(path):
    h=open(path).read()
    p=P(); p.feed(h)
    rel=[int(x) for x in re.findall(r'class="chip" href="https://modoee.com/research/(\d+)"',h.split('مواضيع مترابطة')[1].split('</div>')[1])] if 'مواضيع مترابطة' in h else []
    return p,rel
if __name__=='__main__':
    p,rel=parse(sys.argv[1])
    print(len(p.secs),len(p.refs),sum(r['core'] for r in p.refs),rel)
    for lv,t in p.secs[:40]: print('  '*lv+t)
    print(bad[:20])
