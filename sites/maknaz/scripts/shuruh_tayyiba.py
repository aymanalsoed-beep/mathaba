#!/usr/bin/env python3
"""يقسّم شروح الطيبة على أبياتها من كتب تراث، ويكتب data/mutun/src/shuruh/tayyiba_<key>_<id>.txt بصيغة gen_mutun.py.
  curl -o BOOK.json https://files.turath.io/books-v3/29596.json
  shuruh_tayyiba.py nazim 29596 "شرح طيبة النشر لابن الناظم" BOOK.json
يعرف سطر البيت بمشابهته لأبيات المتن (ولو كان بعض بيت، كما في «الهادي»)، ثم يأخذ أطول سلسلة مرتبة منها؛
وما خرج عنها استشهاد يبقى في الكلام. ويطبع في آخره ما سقط من أسطر الكتاب للمراجعة."""
import json,re,sys,pathlib
from difflib import SequenceMatcher
from collections import defaultdict
from itertools import groupby
ROOT=pathlib.Path(__file__).resolve().parent.parent
KEY,ID,TITLE,BOOK=sys.argv[1:5]
P=json.load(open(BOOK,encoding='utf-8'))['pages']
V={}
for l in open(ROOT/'data/mutun/src/tayyiba_7795.txt',encoding='utf-8'):
    m=re.match(r'[٠-٩]+ - (.*)',l.strip())
    if m:
        a,c=re.sub(r'\s*\(¬[٠-٩0-9]+\)','',m[1]).split('…'); V[len(V)+1]=(len(V)+1,a.strip(),c.strip())
D=re.compile('[\u064B-\u065F\u0670\u0640\u06D6-\u06ED\u200c-\u200f]')
def sk(s):
    s=D.sub('',s)
    s=re.sub('[أإآٱ]','ا',s).replace('ى','ي').replace('ة','ه').replace('ؤ','و').replace('ئ','ي').replace('ء','')
    return re.sub('[^ا-ي]','',s)
A={n:(sk(v[1]),sk(v[2])) for n,v in V.items()}
N=len(V)
def ratio(a,b):
    if not a or not b: return 0
    return SequenceMatcher(None,a,b,autojunk=False).ratio()
def dots(s): return re.fullmatch(r'[\s.…،]*',s) is not None
def parse_line(l):
    """(صدر، عجز) لسطر بيت، وما كان نقاطًا فهو None"""
    l=re.sub(r'\s*\([٠-٩0-9]+\)','',l).strip()   # أرقام الحواشي
    m=re.match(r'^(.*?)\s+(?:\.\.\.|…)\s+(.*)$',l)
    if not m: return None
    # سطر جزئي: نقاط كثيرة
    parts=[x for x in re.split(r'\s+\.\.\.\s+',l)]
    if len(parts)>2:
        k=[i for i,p in enumerate(parts)]
        mid=len(parts)//2; a=' '.join(parts[:mid]); b=' '.join(parts[mid:])
    else: a,b=parts if len(parts)==2 else (m[1],m[2])
    ca,cb=a.strip(' .…'),b.strip(' .…')
    return (ca or None, cb or None)
def score(pl,n):
    a,b=pl; s=[];w=[]
    for x,y in ((a,A[n][0]),(b,A[n][1])):
        if x:
            q=sk(x)
            if not q: continue
            r=ratio(q,y)
            if len(q)<len(y)*.8:  # جزء من الشطر
                M=SequenceMatcher(None,q,y,autojunk=False).get_matching_blocks()
                r=max(r,sum(m.size for m in M if m.size>1)/len(q)*.95)
            s.append(r*len(q)); w.append(len(q))
    return sum(s)/sum(w) if w else 0, sum(w)

# 1) الأسطر: (صفحة، نوع، نص)
L=[]
for p in P:
    body,_,foot=p['text'].partition('_________')
    nums=set(re.findall(r'(?m)^\s*\(([٠-٩0-9]+)\)',foot))
    if nums: body=re.sub(r'\s*\(('+'|'.join(nums)+r')\)','',body)
    pg=f"{p['vol']}/{p['page']}" if ID!='29596' else str(p['page'])
    def span(m):
        x=m[1].strip()
        if re.match(r'\[?ص\s*:',x) or parse_line(x.split('\n')[-1]) : return '\n'+x+'\n'   # نصّ المتن داخل العنوان
        return '\n§'+x.replace('\n',' ')+'\n'
    body=re.sub(r'<span data-type="title"[^>]*>(.*?)</span>',span,body,flags=re.S)
    body=re.sub(r'<[^>]+>','',body)
    for l in body.split('\n'):
        l=l.strip()
        if l: L.append([pg,l])
# إصلاحات مواضع بعينها (بلا مساس بكلام الشارح)
def fix():
    global L
    out=[];i=0
    while i<len(L):
        pg,l=L[i]
        if KEY=='nuwayri' and 'ليس بحاجز وفطرت اختلف والبعض أه' in l:
            a,b=l.split('ش:',1); out+=[[pg,'ليس بحاجز وفطرت اختلف ... والبعض أه كالعشر أو غير الألف'],[pg,'ش:'+b]]
        elif KEY=='nazim' and l.startswith('أحلّ (ث) ب (صحبا) تجارة عدا'):
            nx=L[i+1][1]; k=nx.index('...'); out+=[[pg,l+' ... '+nx[:k].strip()],[L[i+1][0],nx[k+3:].strip()]]; i+=1
        elif KEY=='hadi' and l.startswith('وقبل ساكن أمل للرّا صفا في ...'): out.append([pg,l]); FORCE[len(out)-1]=303
        elif KEY=='hadi' and l.startswith('مخارج الحروف سبعة عشر ...'): out.append([pg,l]); FORCE[len(out)-1]=61
        elif KEY=='hadi' and l=='مالك نل ظلّا روى': out.append([pg,'مالك نل ظلّا روى .... ... ..........']); FORCE[len(out)-1]=112; i+=1
        else: out.append([pg,l])
        i+=1
    L=out
FORCE={}
if KEY=='hadi':  # شرح الفاتحة في أول الفرش: يقدَّم إلى موضعه من ترتيب الأبيات
    a=next(i for i,x in enumerate(L) if x[1]=='§سورة الفاتحة'); b=next(i for i,x in enumerate(L) if x[1]=='§سورة البقرة')
    c=next(i for i,x in enumerate(L) if x[1]=='§«باب الإدغام الكبير»')
    L=L[:c]+L[a:b]+L[c:a]+L[b:]
fix()
# 2) مرشحات البيت لكل سطر
G=defaultdict(set)
for n,(a,b) in A.items():
    for x in (a,b):
        for i in range(len(x)-3): G[x[i:i+4]].add(n)
cand={}
for i,(pg,l) in enumerate(L):
    if l[0]=='§' or len(l)>130: continue
    l2=re.sub(r'^\[?ص\s*:\s*','',l)
    q=parse_line(l2)
    if not q or not(q[0] or q[1]): continue
    c=defaultdict(int)
    for x in q:
        x=sk(x or '')
        for j in range(len(x)-3):
            for n in G.get(x[j:j+4],()): c[n]+=1
    r=[]
    for n,_ in sorted(c.items(),key=lambda t:-t[1])[:12]:
        s,w=score(q,n)
        if s>=.74 and w>=5: r.append((n,s*min(1,w/20)))
    if r: cand[i]=r
# 3) أطول سلسلة غير متناقصة (وما خرج عنها استشهاد يبقى في الكلام)
nodes=[(i,n,s) for i in sorted(cand) for n,s in cand[i]]
state=[(0,None)]*(N+2)  # أفضل سلسلة منتهاها n
for i,grp in groupby(nodes,key=lambda t:t[0]):
    grp=list(grp); pre=[(0,None)]*(N+2)
    m=(0,None)
    for n in range(N+1):
        if state[n][0]>m[0]: m=state[n]
        pre[n]=m
    upd=[]
    for _,n,s in grp:
        v,b=pre[n]
        # عقوبة قفز: كل بيت متروك
        prev=b[1] if b else 0
        upd.append((n,v+s-min(.6,.02*max(0,n-prev-1)),(i,n,b)))
    for n,v,b in upd:
        if v>state[n][0]: state[n]=(v,b)
m=max(state,key=lambda t:t[0])[1]; chain={}
while m: chain[m[0]]=m[1]; m=m[2]
chain.update(FORCE)
got=set(chain.values())
print(KEY,'أسطر',len(L),'مرشح',len(cand),'سلسلة',len(chain),'أبيات',len(got),'ناقص',[n for n in V if n not in got],file=sys.stderr)

# 4) المقاطع
def isq(i): return i in chain
SKIP=re.compile(r'^(\[?ص\s*:?\]?|(ثم )?قال (الإمام |الناظم )?«?ابن الجزري»?\s*[:،]?|§.*)$')
def partial(l): return bool(re.search(r'\.{4,}|\.\s\.\.\.\s\.|(^|\s)\.\.\.\s+\.\.\.|^\.\.\.|\.\.\.$|(?<!\.)\.\.\s',l))
BAB=re.compile(r'^§[«\[]*\s*(و?من )?(باب|سورة|فصل (ذال|دال|تاء|لام))')
segs=[];head=[];cur=None;i=0;inhead=False
while i<len(L):
    if isq(i):
        vs=[chain[i]];q=[L[i]];j=i+1
        while j<len(L):
            if isq(j): vs.append(chain[j]);q.append(L[j]);j+=1
            elif not L[j][1].startswith('§') and SKIP.match(L[j][1]) and j+1<len(L) and isq(j+1): j+=1
            else: break
        if head: segs.append({'h':min(vs),'lines':head}); head=[]
        if KEY=='hadi' and min(vs)==1000 and max(vs)==1007:
            while j in cand: j+=1
            inhead=True; cur=None; i=j; h0=len(segs); continue
        keep=q if any(partial(x[1]) for x in q) else []
        cur={'f':min(vs),'t':max(vs),'lines':list(keep),'nk':len(keep)}; segs.append(cur); inhead=False; i=j; continue
    pg,l=L[i]
    if BAB.match(l): inhead=True; head=[]; i+=1; continue
    if inhead: head.append([pg,l])
    elif cur: cur['lines'].append([pg,l])
    i+=1
# 5) الكتابة
def ptxt(l): return l[1:].strip(' :') if l[0]=='§' else l
out=[f'# {TITLE}: مقسوم على أبيات الطيبة من نص تراث ({ID}). الكلام بحروفه، وحُذفت حواشي المحقق وأبيات المتن التامة، وبقي ما نقله الشارح من بعض البيت.',
     '# @p الصفحة، @v مدى الأبيات، @h كلام على عنوان الباب (قبل أول بيت).']
st=dict(n=0,empty=[])
for s in segs:
    ls=s['lines']; nk=s.get('nk',0)
    while len(ls)>nk and (SKIP.match(ls[-1][1]) or dots(ls[-1][1]) or re.match(r'^(\[?ثم (قال|كمل( فقال)?|شرع فقال)\]?\s*:|\*+)$',ls[-1][1])): ls.pop()
    while len(ls)>nk and dots(ls[nk][1]): ls.pop(nk)
    if len(ls)<=nk: st['empty'].append((s.get('h'),s.get('f'),s.get('t'))); continue
    if 'h' in s and sum(len(x[1]) for x in ls)<30: continue
    if KEY=='nuwayri' and 'h' not in s: ls[nk][1]=re.sub(r'^\[?ش\]?\s*:\s*','',ls[nk][1])
    ls=[x for x in ls if x[1] and x[1] not in ('ص:','[ص:','ص:]')]
    pg=ls[0][0]; out.append('@p '+pg)
    out.append(f"@h {s['h']}" if 'h' in s else f"@v {s['f']}"+(f"-{s['t']}" if s['t']>s['f'] else ''))
    for p,l in ls:
        if p!=pg: out.append('@p '+p); pg=p
        l=ptxt(l); assert not l.startswith(('@','#')),l
        out.append(l)
    st['n']+=1
dst=ROOT/f'data/mutun/src/shuruh/tayyiba_{KEY}_{ID}.txt'
open(dst,'w',encoding='utf-8').write('\n'.join(out)+'\n')
cov={n for s in segs if 'f' in s for n in range(s['f'],s['t']+1)}
print(KEY,st,'غير مشروح',[n for n in V if n not in cov],'عناوين',[s['h'] for s in segs if 'h' in s],file=sys.stderr)

# 6) تحقق: كل سطر من الكلام إما خرج في الملف أو هو بيت أو عنوان
O=set(l for l in out); 
lost=[x for i,x in enumerate(L) if i not in chain and x[1] not in O and ptxt(x[1]) not in O and not SKIP.match(x[1]) and re.sub(r'^\[?ش\]?\s*:\s*','',x[1]) not in O]
first=min(chain); lost2=[x for x in lost if L.index(x)>first]
print(KEY,'سقط بعد أول بيت',len(lost2),[ (a,b[:90]) for a,b in lost2[:12]],file=sys.stderr)
