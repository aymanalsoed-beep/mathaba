// الآيات الواردة في نص: ما كان بين ﴿ ﴾ أو { }، يُطابق على نص المصحف كله (/data/search/ayat.json).
// لا يُعزى موضع إلا إذا ثبت: أن يصرح النص بسورته ورقمها بعده، أو أن يكون من الآية التي فيها القارئ، أو ألا يرد اللفظ في القرآن إلا مرة.
// وما تكرر أو لم يطابق يُعدّ ويُخبر به القارئ، ولا يُخمَّن موضعه.
const ROOT = new URL('../', import.meta.url).href;
// هيكل الكلمة: بلا ضبط ولا همز ولا ألف، فيستوي الرسم العثماني والإملائي
const bone = (t) => String(t).normalize('NFC').replace(/\u0670/g, '').replace(/[^\u0621-\u063A\u0641-\u064A\u0671\s]/g, '').replace(/[ءأإآاٱ]/g, '')
  .replace(/[ىئ]/g, 'ي').replace(/ؤ/g, 'و').replace(/ة/g, 'ه').replace(/\s+/g, ' ').trim();
const digits = (t) => +String(t).replace(/[٠-٩۰-۹]/g, (d) => d.charCodeAt(0) & 15);

let IX = null;
const index = () => (IX ??= Promise.all([
  fetch(`${ROOT}data/search/ayat.json`).then((r) => r.json()), fetch(`${ROOT}fihris.json`).then((r) => r.json()),
]).then(([d, fx]) => {
  // نص كل سورة متصلًا، ومعه موضع بدء كل آية فيه
  const make = (col) => {
    const by = {};
    for (const r of d.r) { const x = (by[r[0]] ||= { t: ' ', at: [] }); x.at.push([x.t.length, r[1]]); const w = bone(r[col] || r[2]); if (w) x.t += `${w} `; }
    return by;
  };
  const names = {}; fx.s.forEach((s) => { names[bone(s[1])] = s[0]; });
  return { texts: [make(3), make(2)], names, surah: Object.fromEntries(fx.s.map((s) => [s[0], s[1]])) };
}).catch((e) => { IX = null; throw e; }));

function places(ix, q) { // كل مواضع اللفظ: [سورة، أول آية، آخر آية]
  for (const by of ix.texts) {
    const out = [];
    for (const s in by) {
      const { t, at } = by[s];
      for (let i = t.indexOf(` ${q} `); i >= 0; i = t.indexOf(` ${q} `, i + 1)) {
        const ay = (pos) => { let a = at[0][1]; for (const [p, n] of at) { if (p <= pos) a = n; else break; } return a; };
        out.push([+s, ay(i + 1), ay(i + q.length)]);
      }
    }
    if (out.length) return out;
  }
  return [];
}

// يرجع {list: [{s, a}] بترتيب ورودها، unknown: عدد ما لم يثبت موضعه}
export async function findAyat(text, here) {
  const ix = await index(), list = [], seen = new Set(); let unknown = 0;
  const add = (s, f, t) => { for (let a = f; a <= t; a++) if (!seen.has(`${s}:${a}`)) { seen.add(`${s}:${a}`); list.push({ s, a, surah: ix.surah[s] }); } };
  const re = /﴿([^﴾﴿]{2,1500})﴾|\{([^{}]{2,1500})\}/g;
  for (let m; (m = re.exec(text));) {
    const q = bone((m[1] || m[2]).replace(/[﴿﴾()[\]٠-٩0-9*…]+/g, ' ')); if (!q) continue;
    const ps = places(ix, q);
    if (!ps.length) { if (m[1] && q.includes(' ')) unknown++; continue; }
    const ref = /^[\s*»"]*[([]\s*(?:سورة\s+)?([\u0621-\u0652\s]{1,24}?)\s*[:،]?\s*(?:الآية\s*)?([٠-٩0-9]{1,3})/.exec(text.slice(re.lastIndex, re.lastIndex + 60));
    const said = ref && ix.names[bone(ref[1])], n = ref && digits(ref[2]);
    const hit = (said && ps.find(([s, f, t]) => s === said && f <= n && n <= t)) || (here && ps.find(([s, f, t]) => s === here.s && f <= here.a && here.a <= t)) ||
      (ps.length === 1 && q.includes(' ') ? ps[0] : null);
    if (hit) add(...hit); else unknown++;
  }
  return { list, unknown };
}
