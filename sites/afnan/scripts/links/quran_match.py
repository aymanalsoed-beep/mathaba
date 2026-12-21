"""مطابقة نص آية منقول بالرسم الإملائي (كما في كتب التفسير) على موضعه في المصحف (s:a).

يُقارن الهيكل: تُحذف الحركات والألفات وعلامات الرسم، وتوحَّد الهمزات والتاء المربوطة والياء،
فيلتقي الرسم الإملائي والعثماني (السماوات/ٱلسَّمَٰوَٰتِ). ثم يُبحث عن هيكل المنقول في هيكل المصحف متصلًا."""
import bisect
import json
import os
import re

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
DIAC = re.compile('[\u0610-\u061a\u064b-\u065f\u0670\u06d6-\u06ed\u08d3-\u08ff\u0640]')


def skel(t):
    # الياء الصغيرة المحذوفة من الرسم (ٱلنَّبِيِّـۧنَ) حرف، وواو الصلة وياؤها (هُۥ، هِۦ) ليستا منه
    t = t.replace('\u06e7', 'ي')
    # الألف المقصورة بعدها ألف خنجرية وسط الكلمة ألفٌ في الإملاء: أَدۡرَىٰكَ/أدراك
    t = re.sub('ى\u0670(?=[\u0621-\u064a])', '', t)
    t = DIAC.sub('', t)
    t = re.sub('[اأإآٱء]', '', t)
    t = t.translate(str.maketrans({'ى': 'ي', 'ئ': 'ي', 'ؤ': 'و', 'ة': 'ه', }))
    t = re.sub('[^\u0621-\u064a]', '', t)
    # الحرف المكرر يُعدّ واحدًا: ٱلَّيۡلِ/اللَّيْلِ، ٱلنَّبِيِّـۧنَ/النَّبِيِّينَ
    return re.sub(r'(.)\1+', r'\1', t)


class Quran:
    def __init__(self):
        q = json.load(open(os.path.join(ROOT, 'src/data/quran.json'), encoding='utf-8'))
        self.ids, self.starts, parts, n = [], [], [], 0
        for k, v in q['ayat'].items():
            s = skel(v['t'])
            self.ids.append(k); self.starts.append(n); parts.append(s); n += len(s)
        self.text = ''.join(parts)

    def pos(self, aid):
        return self.starts[self.ids.index(aid)]

    def where(self, pos):
        return self.ids[bisect.bisect_right(self.starts, pos) - 1]

    def find(self, quote, prefer_surah=None, min_len=8, from_ayah=1, from_pos=None):
        """مواضع المنقول: قائمة [(من، إلى)] بمعرّفات s:a. يُقطع المنقول عند «إلى قوله» ونحوها."""
        quote = re.sub(r'\([٠-٩0-9]+\)', ' ', quote)
        pieces = [p for p in re.split(r'-?\s*إلى قوله\s*-?|…|\.\.\.', quote) if p.strip()]
        out, after = [], -1
        for p in pieces:
            k = skel(p)
            if len(k) < min_len:
                continue
            hits = [m.start() for m in re.finditer(re.escape(k), self.text)]
            if not hits:
                return None
            if after < 0 and from_pos is not None:
                hits = [h for h in hits if h >= from_pos]
                if not hits:
                    return None
            if after >= 0:
                hits = [h for h in hits if h > after][:1] or hits
            elif len(hits) > 1 and prefer_surah:
                pref = [h for h in hits if self.where(h).split(':')[0] == str(prefer_surah)]
                pref = [h for h in pref if int(self.where(h).split(':')[1]) >= from_ayah] or pref
                hits = pref or hits
            h = hits[0]
            after = h + len(k)
            out.append((self.where(h), self.where(h + len(k) - 1), len(hits)))
        return out or None

    def candidates(self, quote, min_len=4):
        """كل مواضع المنقول في المصحف: [(موضع البدء في الهيكل، [(من، إلى، عدد)])]."""
        quote2 = re.sub(r'\([٠-٩0-9]+\)', ' ', quote)
        first = next((skel(p) for p in re.split(r'-?\s*إلى قوله\s*-?|…|\.\.\.', quote2) if len(skel(p)) >= min_len), None)
        if not first:
            return []
        out = []
        for m in re.finditer(re.escape(first), self.text):
            f = self.find(quote, min_len=min_len, from_pos=m.start())
            if f:
                out.append((m.start(), f))
        return out
