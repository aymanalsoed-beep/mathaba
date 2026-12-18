// فهارس البحث الموحّد في مثابة، تُولَّد وقت البناء من بيانات الأقسام وتُقرأ في المتصفح (/بحث/ وبحث المصحف).
// ملف لكل قسم حتى يُحمَّل كل واحد وحده: /data/search/ayat.json و fasr و afnan و marqum و maknaz و kutub.
// الآيات: { r: [[سورة، آية، النص بالرسم المبسط، النص الإملائي أو 0]] }
// سواها:  { r: [[العنوان، المقتطف، الرابط، الصنف]] }، والتطبيع (حذف التشكيل وتوحيد الألفات) في المتصفح.
import fs from 'node:fs';
import path from 'node:path';
import { surahByNum, url, ayahText } from '../../../../packages/mushaf/lib/data';
import { SITES } from '../../../../packages/mushaf/lib/sites';

const ROOT = process.cwd();
const J = (f: string) => JSON.parse(fs.readFileSync(path.join(ROOT, f), 'utf8'));
const ok = (f: string) => fs.existsSync(path.join(ROOT, f));
const list = (d: string) => (ok(d) ? fs.readdirSync(path.join(ROOT, d)).filter((x) => x.endsWith('.json')).sort() : []);
const home = Object.fromEntries(SITES.map((s) => [s.id, s.home]));
const cut = (t: string, n = 110) => { t = String(t ?? '').replace(/\s+/g, ' ').trim(); return t.length > n ? `${t.slice(0, n)}…` : t; };
const ref = (s: number, a: number) => `${surahByNum.get(s)?.name ?? s} ${a}`;
type Row = [string, string, string, string];

// نص كل كلمة من النواة، لعرض الكلمة في نتائج مكنز
const wordText = new Map<string, string>();
for (const line of fs.readFileSync(path.join(ROOT, 'data/core/words.tsv'), 'utf8').split('\n').slice(1)) {
  if (!line) continue; const [k, , , t] = line.split('\t'); wordText.set(k, t);
}

const PARTS: Record<string, () => unknown[]> = {
  // الآيات: من فهرس بحث مرقوم (الرسم بلا ضبط، والإملائي إن اختلف)
  ayat: () => (J('sites/marqum/web/data/search.json') as unknown[][]).map((x) => [x[0], x[1], x[5], x[6] || 0]),

  // فسر: الغريب (اللفظ ومعناه من أول نقل)، والجذور بمعاجمها
  fasr: () => {
    const out: Row[] = [];
    const books: Record<string, { title: string }> = ok('sites/fasr/content/books.json') ? J('sites/fasr/content/books.json') : {};
    for (const f of list('sites/fasr/content/gharib')) {
      for (const g of J(`sites/fasr/content/gharib/${f}`) as { lafz: string; root: string | null; locations: string[]; nuqul: { book: string; text: string }[] }[]) {
        const loc = g.locations[0]; if (!loc) continue;
        const [s, a] = loc.split(':').map(Number);
        const n = g.nuqul[0];
        out.push([`${g.lafz} (${ref(s, a)})`, n ? `${cut(n.text)}${books[n.book]?.title ? ` (${books[n.book].title})` : ''}` : '', `${home.fasr}كلمة/${loc}/`, 'معاني الكلمات']);
      }
    }
    for (const f of list('sites/fasr/content/mawad')) {
      const r = f.replace(/\.json$/, '');
      out.push([`مادة ${r.replaceAll('-', ' ')}`, `${r.replaceAll('-', '')}: الجذر ومواضعه وما في المعاجم`, `${home.fasr}جذر/${r}/`, 'الجذور']);
    }
    return out;
  },

  // أفنان: مواد العلوم (العنوان والخلاصة)، ومقاصد السور وأسماؤها
  afnan: () => {
    const out: Row[] = [];
    const K: Record<string, string> = { sabab: 'أسباب النزول', makan: 'المكي والمدني', naskh: 'الناسخ والمنسوخ', munasaba: 'المناسبات', mutashabih: 'المتشابه اللفظي', mushkil: 'مشكل القرآن', hukm: 'آيات الأحكام', ijaz: 'الإعجاز', fadl: 'الفضائل', asma: 'أسماء السور', maqati: 'مقاطع السورة', maqsad: 'المقاصد', link: 'روابط بين الآيات' };
    const seen = new Set<string>();
    for (const d of fs.readdirSync(path.join(ROOT, 'sites/afnan/content'))) {
      if (['library', 'surahs'].includes(d) || !fs.statSync(path.join(ROOT, 'sites/afnan/content', d)).isDirectory()) continue;
      for (const f of list(`sites/afnan/content/${d}`)) {
        const arr = J(`sites/afnan/content/${d}/${f}`);
        if (!Array.isArray(arr)) continue;
        for (const e of arr as { id: string; kind: string; title: string; summary?: string; anchors?: { s: number; a?: number }[] }[]) {
          if (!e?.id || seen.has(e.id)) continue; seen.add(e.id);
          const an = e.anchors?.[0];
          const u = an ? `${home.afnan}سورة/${an.s}/${an.a ? `#a${an.a}` : ''}` : home.afnan;
          out.push([`${cut(e.title, 90)}${an ? ` (${an.a ? ref(an.s, an.a) : `سورة ${surahByNum.get(an.s)?.name ?? an.s}`})` : ''}`, cut(e.summary ?? ''), u, K[e.kind] ?? e.kind]);
        }
      }
    }
    if (ok('sites/afnan/content/surahs/index.json')) {
      for (const [n, x] of Object.entries(J('sites/afnan/content/surahs/index.json') as Record<string, { names?: string[]; maqasid?: string[] }>)) {
        const nm = surahByNum.get(+n)?.name ?? n;
        if (x.names?.length) out.push([`أسماء سورة ${nm}`, x.names.join('، '), `${home.afnan}سورة/${n}/`, 'أسماء السور']);
        if (x.maqasid?.length) out.push([`مقاصد سورة ${nm}`, cut(x.maqasid.join('؛ '), 200), `${home.afnan}سورة/${n}/`, 'المقاصد']);
      }
    }
    return out;
  },

  // مرقوم: أحكام كتب الوقف والابتداء بنصوصها، وأبيات متون الرسم والضبط والعدّ، والدراسات
  marqum: () => {
    const out: Row[] = [];
    const W = J('sites/marqum/web/data/waqf.json') as { books: { key: string; short: string }[]; surahs: number[] };
    const short = Object.fromEntries(W.books.map((b) => [b.key, b.short]));
    // أحكام كل سورة في ملفها (sites/marqum/web/data/waqf/<السورة>.json)
    for (const sn of W.surahs) {
      const P = J(`sites/marqum/web/data/waqf/${sn}.json`) as { w: Record<string, { b: string; g: string; q?: string; l?: string }[]>; ctx: Record<string, [number, number, number, string]> };
      for (const [i, rules] of Object.entries(P.w)) {
        const c = P.ctx[i]; if (!c) continue;
        const [s, a, , word] = c;
        for (const r of rules) {
          out.push([`الوقف على «${word}» (${ref(s, a)}): ${r.g}`, `${short[r.b] ?? r.b}${r.l ? ` ${r.l}` : ''}${r.q ? `: ${cut(r.q)}` : ''}`, `${url.ayah(s, a)}#مرقوم`, 'الوقف والابتداء']);
        }
      }
    }
    for (const f of list('sites/marqum/web/data/mutun').filter((x) => x !== 'index.json')) {
      const m = J(`sites/marqum/web/data/mutun/${f}`) as { id: string; title: string; secs: { t: string; v: [number, string, string][] }[] };
      for (const sec of m.secs) for (const [n, a, b] of sec.v) out.push([`${a} … ${b}`, `${m.title}، البيت ${n}، ${sec.t}`, `${home.marqum}mutun.html#${m.id}/v${n}`, 'المتون']);
    }
    for (const d of J('sites/marqum/web/data/dirasat.json') as { title: string; author: string; fann: string; url: string }[]) {
      out.push([d.title, `${d.author}، ${d.fann}`, d.url, 'الدراسات']);
    }
    return out;
  },

  // مكنز: الفرش بأوجه القراءة ومن قرأ بها
  maknaz: () => {
    const out: Row[] = [], seen = new Set<string>();
    for (const f of list('sites/maknaz/data/farsh')) {
      const d = J(`sites/maknaz/data/farsh/${f}`);
      for (const it of (d.items ?? []) as { keys: string[]; wujuh: { text?: string; desc?: string; hafs?: boolean; who?: { p: string }[] }[] }[]) {
        const k = it.keys?.[0]; if (!k) continue;
        const [s, a] = k.split(':').map(Number);
        const snip = it.wujuh.map((w) => `${w.text ? `${w.text}: ` : ''}${w.desc ?? ''}${w.who?.length ? ` (${w.who.map((x) => x.p).join('، ')})` : ''}`).join(' · ');
        const id = `${k}|${snip}`; if (seen.has(id)) continue; seen.add(id);
        out.push([`${wordText.get(k) ?? k} (${ref(s, a)})`, cut(snip, 200), `${home.maknaz}#w/${k}`, 'فرش الحروف']);
      }
    }
    // المتون: أبيات التحفة والجزرية والشاطبية والدرة؛ الرابط باسم المتن المختصر (#m/<الاسم>/<البيت>، يحله mutun.js)
    const AN = '٠١٢٣٤٥٦٧٨٩';
    const num = (t: string) => +t.replace(/[٠-٩]/g, (d) => String(AN.indexOf(d)));
    const clean = (t: string) => t.replace(/¬\d+/g, '').replace(/\s+/g, ' ').trim();
    for (const f of list('sites/maknaz/data/mutun')) {
      const d = J(`sites/maknaz/data/mutun/${f}`), m = d.matn ?? {};
      const name = m.short_title as string | undefined; if (!name) continue;
      const push = (n: number, line: string, sec: string) => {
        const [a, b] = clean(line).split(/\s*(?:…|\.\.\.)\s*/);
        if (a) out.push([b ? `${a} … ${b}` : a, `${name}، البيت ${n}${sec ? `، ${sec}` : ''}`, `${home.maknaz}#m/${encodeURIComponent(name)}/${n}`, 'المتون']);
      };
      if (m.file && ok(`sites/maknaz/${m.file}`)) {
        let sec = '';
        for (const line of fs.readFileSync(path.join(ROOT, 'sites/maknaz', m.file), 'utf8').split('\n')) {
          if (line.startsWith('@s ')) { sec = line.slice(3).trim(); continue; }
          const v = line.match(/^([٠-٩0-9]+)\s*-\s*(.+)$/);
          if (v) push(num(v[1]), v[2], sec);
        }
      } else if (Array.isArray(d.verses)) {
        const secs = (d.sections ?? []) as { title: string; from: number; to: number }[];
        let n = 0;
        for (const pg of d.verses as { lines: string[] }[]) for (const line of pg.lines) { n++; push(n, line, secs.find((x) => n >= x.from && n <= x.to)?.title ?? ''); }
      }
    }
    return out;
  },

  // نص الآيات بالرسم العثماني مضبوطًا، لعرض نتائج البحث في المصحف (public/mushaf-shell.js) لا للبحث نفسه: { r: {"2:255": "…"} }
  uthmani: () => Object.fromEntries(ayahText) as unknown as unknown[],

  // الجذور لبحث المصحف بالجذر (public/mushaf-shell.js): من صرف كلمات القرآن في فسر (sites/fasr/src/data/quran.json)
  // { r: { roots: ["ص ر ط"…], k: ["1:6:2 1:7:1 …"…] كلمات كل جذر، p: {صيغة الكلمة بلا ضبط ولا ألفات ولا همزات: رقم جذرها الأكثر} } }
  roots: () => {
    const W = J('sites/fasr/src/data/quran.json').words as Record<string, { plain?: string; root?: string }>;
    const norm = (t: string) => t.replace(/[\u0610-\u061A\u064B-\u065F\u0670\u06D6-\u06ED\u0640]/g, '')
      .replace(/[أإآٱ]/g, 'ا').replace(/ى/g, 'ي').replace(/ة/g, 'ه').replace(/ؤ/g, 'و').replace(/ئ/g, 'ي').replace(/[اء]/g, '').trim();
    const idx = new Map<string, number>(), roots: string[] = [], keys: string[][] = [], forms = new Map<string, Map<number, number>>();
    for (const [k, w] of Object.entries(W)) {
      if (!w.root) continue;
      const r = w.root.split('-').join(' ');
      if (!idx.has(r)) { idx.set(r, roots.length); roots.push(r); keys.push([]); }
      const i = idx.get(r)!; keys[i].push(k);
      const f = norm(w.plain ?? ''); if (!f) continue;
      if (!forms.has(f)) forms.set(f, new Map());
      forms.get(f)!.set(i, (forms.get(f)!.get(i) ?? 0) + 1);
    }
    const p = Object.fromEntries([...forms].map(([f, m]) => [f, [...m].sort((a, b) => b[1] - a[1])[0][0]]));
    return { roots, k: keys.map((x) => x.join(' ')), p } as unknown as unknown[];
  },

  // الكتب: جدول الكتب الموحّد، ورابط كل كتاب في قسمه
  kutub: () => {
    const NAME = Object.fromEntries(SITES.map((s) => [s.id, s.name]));
    const link = (site: string, key: string) => site === 'fasr' ? `${home.fasr}كتاب/${key}/` : site === 'afnan' ? `${home.afnan}كتاب/${key}/` : home[site];
    return (J('data/core/books.json').books as { title: string; author?: string; death?: number; sites: Record<string, string> }[]).map((b) => {
      const [site, key] = Object.entries(b.sites)[0];
      return [b.title, `${b.author ?? ''}${b.death ? ` (ت ${b.death}هـ)` : ''}، في ${Object.keys(b.sites).map((x) => NAME[x]).join(' و')}`, link(site, key), 'الكتب'];
    });
  },
};

export function getStaticPaths() {
  return Object.keys(PARTS).map((part) => ({ params: { part } }));
}
export function GET({ params }: { params: { part: string } }) {
  return new Response(JSON.stringify({ r: PARTS[params.part]() }), { headers: { 'Content-Type': 'application/json; charset=utf-8' } });
}
