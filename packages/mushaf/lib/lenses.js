// ما تعرضه مثابة من بيانات الأقسام الأربعة عن آية أو صفحة. يشترك فيه لوح الآية وطرق العرض،
// وكل دالة تقرأ ملفات البيانات التي ينشرها القسم نفسه (فما يعدّله صاحب القسم يظهر هنا مباشرة).
import { SITES } from './sites';
export const sites = SITES.map(({ id, name, about, color, home, ayah: link }) => ({ id, name, about, color, home, link }));
export const moreLink = (id, s, a, p) => site[id].link.replace('{s}', s).replace('{a}', a).replace('{p}', p);
export const AR = '٠١٢٣٤٥٦٧٨٩';
export const ar = (n) => String(n).replace(/\d/g, (d) => AR[+d]);
export const esc = (s) => String(s ?? '').replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));
// وسم حالة مدخل أفنان: «النقل موثّق» لمسودة نقولها كلها مطابقة لمصادرها، و«مسودة» لما سواها (shown من data/a)
const tag = (e) => ''; // وسوم الحالة لا تظهر للقارئ
export const site = Object.fromEntries(sites.map((x) => [x.id, x]));
export const byName = Object.fromEntries(sites.map((x) => [x.name, x.id]));
const cache = {};
export const getJSON = (u) => (cache[u] ??= fetch(u).then((r) => (r.ok ? r.json() : null)).catch(() => null));
export const plural = (n, one, few, many, two) => (n === 2 && two ? two : `${ar(n)} ${n === 1 ? one : n > 2 && n < 11 ? few : many}`);

// هل الكلمة رأس آية؟ w كلمة من صفحة مرقوم، وd فيها: من عدّها (true) ومن لم يعدّها. يرجع {yes، no} في موضع الخلاف،
// و{all} إن كانت رأس آية في الأعداد كلها، وإلا null
export function fasila(w, meta) {
  const cs = meta.count_systems;
  if (w.d) return { yes: cs.filter((c) => w.d[c.id]).map((c) => c.name), no: cs.filter((c) => c.id in w.d && !w.d[c.id]).map((c) => c.name) };
  return w.e && cs.every((c) => w.e[c.id]) ? { all: true } : null;
}
export const fasilaText = (f) => (f.all ? 'رأس آية في الأعداد كلها، ولا خلاف في عدّها'
  : `عدّها رأس آية ${f.yes.map(esc).join(' و')}، ولم يعدّها ${f.no.map(esc).join(' و')}`);
// كلمات الآية المختلف في عدّها، لألواح الآية
export const khilafAdd = (words, meta) => words.filter((w) => w.d).map((w) => `<p><b>خلاف في العدّ:</b> <span class="q">${esc(w.h)}</span> ${fasilaText(fasila(w, meta))}.</p>`).join('');

// ما يعرضه كل لوح عن الآية (s, a) في صفحة المصحف p.
export const fill = {
  async marqum(s, a, p) {
    const [meta, pg] = await Promise.all([getJSON(`${site.marqum.home}data/meta.json`), getJSON(`${site.marqum.home}data/v2/${p}.json`)]);
    if (!meta || !pg) return '';
    const KI = meta.count_systems.findIndex((c) => c.id === 6);
    const words = pg.l.flatMap((L) => L.k || []).filter((w) => w.s === s && w.h && w.a && w.a[KI] === a);
    if (!words.length) return '';
    const nums = meta.count_systems.map((c, i) => [c.name, words[0].a[i]]);
    const same = nums.every(([, n]) => n === a);
    const riw = Object.fromEntries(meta.riwayat.map((r) => [r.id, r.name]));
    const font = Object.fromEntries(meta.riwayat.map((r) => [r.id, r.font]));
    // خطوط مصاحف الروايات من موقع مرقوم، كما يعرضها هو (فيها حروف المغاربة وعلاماتهم)
    if (!document.getElementById('rw-fonts')) {
      const st = document.createElement('style'); st.id = 'rw-fonts';
      st.textContent = meta.riwayat.map((r) => `@font-face{font-family:"rw-${r.font}";src:url(${site.marqum.home}fonts/riwayat/${r.font}.ttf);font-display:swap}`).join('');
      document.head.append(st);
    }
    // الفرق في الحروف وحدها (الرسم والنقط)، لا في علامات الضبط التي تختلف في أكثر الكلمات
    const diff = words.map((w) => ({ w, d: Object.entries(w.t || {}).filter(([, t]) => bare(t) !== bare(w.h)) })).filter((x) => x.d.length);
    let h = same ? `<p>رقمها ${ar(a)} في الأعداد الستة.</p>`
      : `<p>رقمها في الأعداد: ${nums.map(([n, v]) => `${esc(n)} ${v == null ? '—' : ar(v)}`).join('، ')}.</p>`;
    h += khilafAdd(words, meta);
    if (diff.length) h += `<p>${plural(diff.length, 'كلمة', 'كلمات', 'كلمة', 'كلمتان')} يختلف رسمها في مصاحف الروايات:</p><ul>` +
      diff.slice(0, 8).map(({ w, d }) => `<li><span class="q">${esc(w.h)}</span>: ${d.map(([r, t]) => `${esc(riw[r] || r)} <span class="q" style="font-family:'rw-${font[r]}','Amiri Quran',serif">${esc(t)}</span>`).join('، ')}</li>`).join('') + '</ul>';
    else h += '<p>لا يختلف رسم كلماتها بين مصاحف الروايات السبع.</p>';
    return h;
  },
  async fasr(s, a) {
    const [d, athar] = await Promise.all([getJSON(`${site.fasr.home}data/s/${s}.json`), getJSON(`${site.fasr.home}data/athar/${s}/${a}.json`)]);
    if (!d) return '';
    const ids = d.ayat[a - 1] || [];
    let h = '<table class="mini"><tbody>' + ids.map((id) => {
      const w = d.words[id] || {};
      return `<tr><td class="q">${esc(w.t)}</td><td>${esc(w.root || '')}</td><td class="muted">${esc(w.sarf || '')}</td></tr>`;
    }).join('') + '</tbody></table>';
    const n = athar ? athar.sections.reduce((t, x) => t + x.items.length, 0) : 0;
    if (n) h += `<p>${plural(n, 'أثر', 'آثار', 'أثرًا', 'أثران')} في تفسيرها.</p>`;
    return h;
  },
  async maknaz(s, a) {
    const d = await getJSON(`${site.maknaz.home}data/khilaf/${s}.json`);
    const spans = (d?.spans || []).filter((sp) => sp.keys.some((k) => k.startsWith(`${s}:${a}:`)));
    if (!spans.length) return d ? 'لم يُدخَل في هذه الآية خلاف بعد.' : '';
    return `<p>${plural(spans.length, 'موضع خلاف', 'مواضع خلاف', 'موضع خلاف', 'موضعا خلاف')}:</p><ul>` +
      spans.map((sp) => `<li>${sp.wujuh.map((w) => `<span class="q">${esc(w.text)}</span>`).join(' / ')}</li>`).join('') + '</ul>';
  },
  async afnan(s, a) {
    const d = await getJSON(`${site.afnan.home}data/a/${s}.json`);
    if (!d) return '';
    const list = d.ayat[a] || [];
    if (!list.length) return 'لم يُدخَل في هذه الآية مدخل بعد.';
    return '<ul>' + list.map((e) => `<li><b>${esc(e.k)}</b>: ${esc(e.title)}${e.summary ? `<br><span class="muted">${esc(e.summary)}</span>` : ''}${tag(e)}</li>`).join('') + '</ul>';
  },
};


// حروف الكلمة دون ضبطها، للمقارنة بين مصاحف الروايات
export const bare = (t) => String(t).replace(/[\u064B-\u065F\u0670\u06D6-\u06ED\u08CA-\u08FF\u0640]/g, '').replace(/[\u06D2\u0649\u06CC]/g, 'ي')
  .replace(/[\u0671\u0870-\u0887\u0622\u0623\u0625]/g, 'ا').replace(/\s/g, '');

// كلمات صفحة من مرقوم بمعرّفها المشترك سورة:آية:كلمة (بالعدّ الكوفي)
export async function marqumWords(p) {
  const [meta, pg] = await Promise.all([getJSON(`${site.marqum.home}data/meta.json`), getJSON(`${site.marqum.home}data/v2/${p}.json`)]);
  if (!meta || !pg) return null;
  const KI = meta.count_systems.findIndex((c) => c.id === 6);
  const riw = Object.fromEntries(meta.riwayat.map((r) => [r.id, r.name]));
  const n = {}, out = [];
  for (const w of pg.l.flatMap((L) => L.k || [])) {
    if (!w.s || !w.h || !w.a || w.a[KI] == null) continue;
    const a = `${w.s}:${w.a[KI]}`; n[a] = (n[a] || 0) + 1;
    const d = Object.entries(w.t || {}).filter(([, t]) => bare(t) !== bare(w.h)).map(([r, t]) => [riw[r] || r, t]);
    out.push({ key: `${a}:${n[a]}`, ayah: a, h: w.h, diff: d, fas: fasila(w, meta), nums: n[a] === 1 ? meta.count_systems.map((c, i) => [c.name, w.a[i]]) : null });
  }
  return out;
}

// خلاصة قصيرة لكل قسم عن الآية، لطريقة «الحواشي». تُرجع نصًّا قصيرًا أو '' إذا لم يكن فيها شيء.
export const summary = {
  async marqum(s, a, p) {
    const ws = (await marqumWords(p))?.filter((w) => w.ayah === `${s}:${a}`);
    if (!ws?.length) return '';
    const out = [];
    const nums = ws.find((w) => w.nums)?.nums;
    if (nums && !nums.every(([, v]) => v === a)) {
      // تُجمع الأعداد المتفقة: «٦ في الكوفي، و٥ في المدني الأول والمكي…»
      const g = new Map(); for (const [n, v] of nums) g.set(v, [...(g.get(v) || []), n]);
      out.push(`رقمها ${[...g].map(([v, ns]) => `${v == null ? 'غير معدودة' : ar(v)} في ${ns.map(esc).join(' و')}`).join('، و')}`);
    }
    const d = ws.filter((w) => w.diff.length);
    if (d.length) out.push(`يختلف رسم ${d.slice(0, 3).map((w) => `<span class="q">${esc(w.h)}</span>`).join('، ')}${d.length > 3 ? ' وغيرها' : ''} في مصاحف الروايات`);
    return out.join('<br>');
  },
  async fasr(s, a) {
    const [d, athar] = await Promise.all([getJSON(`${site.fasr.home}data/s/${s}.json`), getJSON(`${site.fasr.home}data/athar/${s}/${a}.json`)]);
    const out = [];
    for (const id of d?.ayat[a - 1] || []) {
      const g = d.words[id]?.gharib?.[0];
      if (g && out.length < 2) out.push(`<span class="q">${esc(d.words[id].t)}</span>: ${esc(String(g.text).slice(0, 110))}${String(g.text).length > 110 ? '…' : ''} <span class="muted">(${esc(g.b)})</span>`);
    }
    const n = athar ? athar.sections.reduce((t, x) => t + x.items.length, 0) : 0;
    if (n) out.push(`${plural(n, 'أثر', 'آثار', 'أثرًا', 'أثران')} في تفسيرها`);
    return out.join('<br>');
  },
  async maknaz(s, a) {
    const d = await getJSON(`${site.maknaz.home}data/khilaf/${s}.json`);
    const spans = (d?.spans || []).filter((sp) => sp.keys.some((k) => k.startsWith(`${s}:${a}:`)));
    return spans.map((sp) => sp.wujuh.map((w) => `<span class="q">${esc(w.text)}</span>`).join(' / ')).join('، ');
  },
  async afnan(s, a) {
    const d = await getJSON(`${site.afnan.home}data/a/${s}.json`);
    return (d?.ayat[a] || []).map((e) => `<b>${esc(e.k)}</b>: ${esc(e.title)}${tag(e)}`).join('<br>');
  },
};

// ما يُلوَّن في المصحف لكل علم: مجموعة معرّفات كلمات (س:آ:ك) أو آيات (س:آ).
export const marks = {
  async maknaz(surahs) {
    const set = new Set();
    for (const s of surahs) for (const sp of (await getJSON(`${site.maknaz.home}data/khilaf/${s}.json`))?.spans || []) sp.keys.forEach((k) => set.add(k));
    return set;
  },
  async fasr(surahs) {
    const set = new Set();
    for (const s of surahs) { const d = await getJSON(`${site.fasr.home}data/s/${s}.json`); for (const [id, w] of Object.entries(d?.words || {})) if (w.gharib) set.add(id); }
    return set;
  },
  async afnan(surahs) {
    const set = new Set();
    for (const s of surahs) { const d = await getJSON(`${site.afnan.home}data/a/${s}.json`); for (const [a, l] of Object.entries(d?.ayat || {})) if (l.length) set.add(`${s}:${a}`); }
    return set;
  },
  async marqum(surahs, pages) {
    const set = new Set();
    for (const p of pages) for (const w of (await marqumWords(p)) || []) if (w.diff.length) set.add(w.key);
    return set;
  },
};
