"""سحب أبحاث «موسوعة التفسير الموضوعي» من موقعها الرسمي modoee.com إلى مجلد مؤقت.
الاستعمال: python3 scripts/mawdui/scrape.py [/tmp/modoee]
"""
import re,os,sys,time,json,subprocess
CACHE=sys.argv[1] if len(sys.argv)>1 else '/tmp/modoee'
os.makedirs(CACHE+'/raw',exist_ok=True)
def get(url,path):
    if os.path.exists(path) and os.path.getsize(path)>1000: return open(path).read()
    for i in range(4):
        r=subprocess.run(['curl','-s','-L','--max-time','60','-A','Mozilla/5.0 (research script)',url,'-o',path])
        if r.returncode==0 and os.path.getsize(path)>1000: break
        time.sleep(3*(i+1))
    time.sleep(0.6)
    return open(path).read()
topics=[]
for v in range(1,19):
    h=get(f'https://modoee.com/volumes/{v}',CACHE+f'/raw/vol{v}.html')
    sec=h[h.find('list-rows'):]
    for m in re.finditer(r'href="https://modoee.com/research/(\d+)">\s*<span class="no">([^<]*)</span>.*?<span class="t">([^<]*)</span><br>\s*<span class="m">([^<]*)</span>',sec,re.S):
        rid,no,t,meta=m.groups()
        cat=meta.split('·')[0].strip()
        topics.append(dict(id=int(rid),vol=v,no=no,title=t.strip(),cat=cat))
json.dump(topics,open(CACHE+'/topics_list.json','w'),ensure_ascii=False,indent=0)
print(len(topics))
for t in topics:
    get(f'https://modoee.com/research/{t["id"]}',CACHE+f'/raw/r{t["id"]}.html')
print('done')
