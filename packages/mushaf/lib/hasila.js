// «حصيلة مثابة»: كل ما في مثابة عن الآية أو الكلمة في موضع واحد، معروضًا كاملًا بلا «المزيد».
// - للآية: آخر ألواح الآية في لوحة المصحف (مكان «الكل» السابق).
// - للكلمة: آخر تبويبات مستوى الكلمة، وتجمع التبويبات كلها.
// يختار القارئ الأبواب التي تظهر له من «ما يظهر لي»، ويُحفظ اختياره في متصفحه (mathaba-hasila-ayah / -word):
// يُحفظ ما أخفاه لا ما أظهره، فيظهر له كل باب جديد يضاف بعد ذلك.
import { site, getJSON, esc, ar, plural } from './lenses.js';
import { ROOT, tafsir } from './words.js';
import { marqumFull } from './marqum-full.js';
import { WORD, WORD_TABS, srcs } from './levels.js';

const fasrData = (s) => getJSON(`${site.fasr.home}data/s/${s}.json`);
const gharibOf = (s) => getJSON(`${ROOT}data/gharib/${s}.json`);
const jadwalOf = (s) => getJSON(`${ROOT}data/jadwal/${s}.json`);
const jadwalIrabOf = (s) => getJSON(`${ROOT}data/jadwal-irab/${s}.json`);
const kutubOf = (b, part, s) => getJSON(`${ROOT}data/kutub/${b}-${part}/${s}.json`);
const tafseelOf = (s) => getJSON(`${ROOT}data/tafseel/${s}.json`);
const hqsaOf = (s) => getJSON(`${ROOT}data/hqsa/${s}.json`);
const khilafOf = (s) => getJSON(`${site.maknaz.home}data/khilaf/${s}.json`);
const shadhOf = (s) => getJSON(`${site.maknaz.home}data/shadh/${s}.json`);
const raddOf = (s) => getJSON(`${site.maknaz.home}data/radd/${s}.json`);
const afnanOf = (s) => getJSON(`${site.afnan.home}data/a/${s}.json`);
const atharOf = (s, a) => getJSON(`${site.fasr.home}data/athar/${s}/${a}.json`);

const muted = (t) => `<p class="muted">${t}</p>`;
const qHtml = (t) => esc(t).replace(/﴿[^﴾]*﴾/g, (x) => `<span class="q">${x}</span>`);
const paras = (t) => String(t ?? '').split('\n').filter((x) => x.trim()).map((x) => `<p>${qHtml(x)}</p>`).join('');
const groupAt = (d, a) => d?.g?.find((x) => x.a[0] <= a && a <= x.a[1]);
const span = (g) => (g.a[0] === g.a[1] ? '' : ` <span class="muted">(الكلام على الآيات ${ar(g.a[0])}–${ar(g.a[1])} معًا)</span>`);
const cite = (d, g) => `<p class="muted">${esc(d.book?.title || '')}${d.book?.author ? `، ${esc(d.book.author)}` : ''}${g?.p?.length ? `، ج${ar(g.p[0][0])} ص${ar(g.p[0][1])}` : ''}${g ? span(g) : ''}</p>`;
const items = (list) => list.map((x) => `<p>${x[0] ? `<b>(${esc(x[0])})</b> ` : ''}${esc(x[1]).replace(/\n/g, '<br>')}</p>`).join('');
const inAyah = (s, a) => (keys) => keys?.some((k) => k.startsWith(`${s}:${a}:`));
const whoOf = (v) => [...new Set((v.attrs || []).map((x) => x.who + (x.khulf ? ' بخلف' : '')))].join('، ');
const wujuh = (ws) => `<ul class="wujuh">${ws.map((v) => `<li><span class="q">${esc(v.text)}</span>${v.desc ? ` ${esc(v.desc)}` : ''}${whoOf(v) ? `: <span class="who">${esc(whoOf(v))}</span>` : ''}</li>`).join('')}</ul>`;
// روابط «المزيد» وأمثالها لا تظهر في الحصيلة
const bare = (h) => String(h || '').replace(/<a class="more[^"]*"[^>]*>[\s\S]*?<\/a>/g, '');

// ---------- أبواب الآية ----------
const MQ = {};
const marqumPart = (title) => async (s, a, p) => {
  const h = await (MQ[`${s}:${a}`] ??= marqumFull(s, a, p));
  const parts = h.split(/(?=<h4>)/);
  return (parts.find((x) => x.startsWith(`<h4>${title}`)) || '').replace(/^<h4>[^<]*<\/h4>/, '');
};
const AFNAN = [['sabab', 'أسباب النزول'], ['makan', 'المكي والمدني'], ['naskh', 'الناسخ والمنسوخ'], ['munasaba', 'المناسبات'], ['mutashabih', 'المتشابه اللفظي'],
  ['mushkil', 'مشكل القرآن'], ['hukm', 'آيات الأحكام'], ['ijaz', 'الإعجاز'], ['qaida', 'قواعد التفسير'], ['fadl', 'الفضائل'], ['link', 'روابط بين الآيات']];
const afnanEntry = (e) => `<div class="hs-e"><p><b>${qHtml(e.title)}</b></p>${e.summary ? `<p>${qHtml(e.summary)}</p>` : ''}${e.body ? paras(e.body) : ''}` +
  (e.aqwal?.length ? `<ul>${e.aqwal.map((q) => `<li>${qHtml(q.t)}${q.by ? ` <span class="muted">(${esc(q.by)})</span>` : ''}${q.r ? ' <span class="tag">الراجح</span>' : ''}</li>`).join('')}</ul>` : '') +
  (e.ev || []).filter((v) => v.t).map((v) => `<blockquote>${qHtml(v.t)}</blockquote><p class="muted">${esc(v.b)}${v.au ? ` (${esc(v.au)}${v.d ? ` ت${ar(v.d)}هـ` : ''})` : ''}${v.l ? `، ${esc(v.l)}` : ''}${v.sp ? ` · القائل: ${esc(v.sp)}` : ''}${v.n ? ` · ${esc(v.n)}` : ''}</p>`).join('') + '</div>';
const afnanKind = (k) => async (s, a) => {
  const es = ((await afnanOf(s))?.ayat?.[a] || []).filter((e) => e.kind === k);
  let h = es.map(afnanEntry).join('');
  if (k === 'munasaba') { // ومناسبة الآية لما قبلها من «موسوعة التفسير البلاغي»
    const g = ((await hqsaOf(s))?.g || []).find((x) => x.f <= a && a <= x.t);
    if (g?.mn?.length) h += `<div class="hs-e"><p><b>مناسبة ${g.f === g.t ? 'الآية' : 'الآيات'} لما قبلها</b></p>${g.mn.map((p) => `<p>${qHtml(p)}</p>`).join('')}<p class="muted">موسوعة التفسير البلاغي</p></div>`;
  }
  return h;
};

export const AYAH = [
  // [المعرّف، الاسم، القسم، الدالة]
  ['count', 'العدّ', 'marqum', marqumPart('العدّ')],
  ['rasm', 'الرسم', 'marqum', marqumPart('الرسم')],
  ['waqf', 'الوقف والابتداء', 'marqum', marqumPart('الوقف')],
  ['farsh', 'فرش القراءات', 'maknaz', async (s, a) => {
    const sp = ((await khilafOf(s))?.spans || []).filter((x) => inAyah(s, a)(x.keys) && x.wujuh?.[0]?.kind !== 'usul');
    return sp.map((x) => wujuh(x.wujuh)).join('');
  }],
  ['usul', 'أصول القراءات', 'maknaz', async (s, a) => {
    const kh = await khilafOf(s);
    // قواعد النشر (m: t) لها عدسة «الطيبة» في مكنز؛ والحصيلة على الشاطبية والدرة كلوحة الكلمة
    const sp = (kh?.spans || []).filter((x) => inAyah(s, a)(x.keys) && x.wujuh?.[0]?.kind === 'usul').map((x) => wujuh(x.wujuh));
    const oc = (kh?.occ || []).filter((o) => inAyah(s, a)(o[2]) && kh.rules?.[o[1]]?.m !== 't').map(([, tk, , , texts]) => {
      const r = kh.rules?.[tk];
      return `<p><b>${esc(r?.title || 'أصل')}</b></p>${wujuh(texts.map((t, i) => ({ ...(r?.wujuh?.[i] || {}), text: t })))}`;
    });
    return sp.join('') + oc.join('');
  }],
  ['shadh', 'القراءات الشاذة', 'maknaz', async (s, a) => {
    const its = ((await shadhOf(s))?.items || []).filter((x) => x.class === 'shadh' && inAyah(s, a)(x.keys));
    const who = (x) => [...x.who.map((w) => w.p + (w.via ? ` (من رواية ${w.via})` : '')), ...(x.anon ? [x.anon] : [])].join('، ');
    return its.length ? `<ul class="wujuh">${its.map((x) => `<li><span class="q">${esc(x.text)}</span> ${esc(x.desc || '')}${who(x) ? `: <span class="who">${esc(who(x))}</span>` : ''}${x.tawjih ? `<br><b>التوجيه:</b> ${esc(x.tawjih)}` : ''}</li>`).join('')}</ul><p class="muted">من «معجم القراءات» لعبد اللطيف الخطيب.</p>` : '';
  }],
  ['radd', 'الاعتراضات على المتواتر', 'maknaz', async (s, a) => {
    const d = await raddOf(s), its = (d?.items || []).filter((x) => inAyah(s, a)(x.keys));
    return its.map((it) => {
      const src = d.sources?.[it.src]?.source || {};
      const side = (t, xs, sum) => `<p><b>${t}:</b> ${esc(xs.map((x) => x.who).join('، '))}</p>${sum ? `<p>${esc(sum)}</p>` : ''}${xs.map((x) => `<blockquote><b>${esc(x.who)}</b>: «${esc(x.quote)}»</blockquote>`).join('')}`;
      return `<div class="hs-e"><p><span class="q">${esc(it.text)}</span> <span class="muted">قراءة ${esc(it.readers)}</span></p>` +
        side(it.kind === 'ishkal' ? 'استشكلها' : 'اعترض عليها', it.objections, it.obj_sum) + side(it.kind === 'ishkal' ? 'ورفع الإشكال' : 'وردّ عليهم', it.replies, it.rep_sum) +
        `<p class="muted">${esc(src.title || '')}${src.author ? ` لـ${esc(src.author)}` : ''}${it.page ? `، ص${ar(it.page)}` : ''}</p></div>`;
    }).join('');
  }],
  ['tafsir', 'التفسير', 'fasr', async (s, a) => (await tafsir(s, a)).replace('<h4>التفسير</h4>', '')], // عنوان الباب يكفي
  ['ijmali', 'المعنى الإجمالي', 'fasr', async (s, a) => {
    const g = ((await hqsaOf(s))?.g || []).find((x) => x.f <= a && a <= x.t);
    return g?.ij ? `${g.ij.sum ? `<p><b>${qHtml(g.ij.sum)}</b></p>` : ''}${g.ij.p.map((p) => `<p>${qHtml(p)}</p>`).join('')}<p class="muted">موسوعة التفسير البلاغي${g.f !== g.t ? ` (الآيات ${ar(g.f)}–${ar(g.t)})` : ''}</p>` : '';
  }],
  ['gharib', 'معاني المفردات', 'fasr', async (s, a) => {
    const [d, gh] = await Promise.all([fasrData(s), gharibOf(s)]);
    const rows = (d?.ayat?.[a - 1] || []).map((id) => [d.words[id]?.t, gh?.w?.[id] || []]).filter(([, g]) => g.length);
    return rows.map(([t, g]) => `<div class="hs-e"><p><span class="q">${esc(t)}</span></p>${g.map((x) => `<p>${esc(x[3])} <span class="muted">(${esc(x[0])}${x[2] ? `، ${esc(x[2])}` : ''})</span></p>`).join('')}</div>`).join('');
  }],
  ['sarf', 'الصرف', 'fasr', async (s, a) => {
    const [d, jd, dw] = await Promise.all([fasrData(s), jadwalOf(s), kutubOf('darwish', 'sarf', s)]);
    const ws = (d?.ayat?.[a - 1] || []).map((id) => d.words[id]).filter(Boolean);
    const tbl = ws.length ? `<table class="mini"><thead><tr><th>الكلمة</th><th>الجذر</th><th>الأصل</th><th>الوزن</th><th>الصرف</th></tr></thead><tbody>${ws.map((w) => `<tr><td class="q">${esc(w.t)}</td><td>${esc(w.root || '')}</td><td>${esc(w.lemma || '')}</td><td>${esc(w.wazn || '')}</td><td>${esc(w.sarf || '')}</td></tr>`).join('')}</tbody></table>` : '';
    const list = [];
    const g = groupAt(jd, a); if (g?.sarf?.length) list.push({ name: 'الجدول', html: items(g.sarf) + cite(jd, g) });
    const gd = groupAt(dw, a); if (gd?.lugha?.length) list.push({ name: 'الدرويش', html: items(gd.lugha) + cite(dw, gd) });
    return (list.length ? srcs(list) : '') + (tbl ? `<p class="muted">من المدونة القرآنية:</p>${tbl}` : '');
  }],
  ['irab', 'الإعراب', 'fasr', async (s, a) => {
    const [jd, dw, da, tf] = await Promise.all([jadwalIrabOf(s), kutubOf('darwish', 'irab', s), kutubOf('daas', 'irab', s), tafseelOf(s)]);
    const list = [];
    for (const [name, d] of [['الجدول', jd], ['الدرويش', dw], ['الدعاس', da]]) {
      const g = groupAt(d, a);
      if (g?.irab?.length) list.push({ name, html: items(g.irab) + cite(d, g) });
    }
    const x = tf?.a?.[a];
    if (x) list.push({ name: 'التفصيل', html: paras(x[0].replace(/\*\*(.+?)\*\*/g, '$1')) + `<p class="muted">${esc(tf.book?.title || '')}${tf.book?.author ? `، ${esc(tf.book.author)}` : ''}${x[1] ? `، ${esc(x[1])}` : ''}</p>` });
    return srcs(list);
  }],
  ['balagha', 'البلاغة', 'fasr', async (s, a) => {
    const [hq, jd, dw] = await Promise.all([hqsaOf(s), jadwalOf(s), kutubOf('darwish', 'bayan', s)]);
    const g = (hq?.g || []).find((x) => x.f <= a && a <= x.t), list = [];
    if (g?.nk?.length) list.push({ name: 'موسوعة التفسير البلاغي', html: `<ol class="hs-nk">${g.nk.map(([h, sm]) => `<li><b>${qHtml(h)}</b>${sm ? `<br>${qHtml(sm)}` : ''}</li>`).join('')}</ol>` +
      `<p class="muted">موسوعة التفسير البلاغي${g.f !== g.t ? ` (الآيات ${ar(g.f)}–${ar(g.t)})` : ''}. نص كل نكتة في صفحة الآية في فسر.</p>` });
    const pane = (d, x) => (x.bayan ? paras(x.bayan) : '') + (x.fawaid ? `<p><b>الفوائد</b></p>${paras(x.fawaid)}` : '') + cite(d, x);
    const gj = groupAt(jd, a); if (gj?.bayan || gj?.fawaid) list.push({ name: 'الجدول', html: pane(jd, gj) });
    const gd = groupAt(dw, a); if (gd?.bayan || gd?.fawaid) list.push({ name: 'الدرويش', html: pane(dw, gd) });
    return srcs(list);
  }],
  ['uslub', 'أسلوب القرآن', 'fasr', async (s, a, p) => bare(await WORD.uslub(`${s}:${a}:0`, s, a, p).catch(() => '')).replace(/^<h4>في الآية<\/h4>/, '')],
  ['athar', 'التفسير بالمأثور', 'fasr', async (s, a) => {
    const d = await atharOf(s, a);
    return (d?.sections || []).filter((x) => x.items?.length).map((x) => `<div class="hs-e"><p><b>${esc(x.title)}</b></p>${x.items.map((i) =>
      `<p class="hs-at">${i.s ? `<b>${esc(i.s)}</b>${i.d ? ` <span class="muted">(ت${ar(i.d)})</span>` : ''}: ` : ''}${qHtml(i.x)}${i.fn ? `<br><span class="muted">${esc(i.fn)}</span>` : ''}</p>`).join('')}</div>`).join('');
  }],
  ...AFNAN.map(([k, n]) => [k, n, 'afnan', afnanKind(k)]),
];
export const WORDS = WORD_TABS.map(([id, n]) => [id, n]);

// ---------- الاختيار ----------
const KEY = (lv) => `mathaba-hasila-${lv}`;
const offOf = (lv) => { try { return new Set(JSON.parse(localStorage.getItem(KEY(lv)) || '[]')); } catch { return new Set(); } };
const LIST = (lv) => (lv === 'word' ? WORDS : AYAH);
function picker(lv) {
  const off = offOf(lv), L = LIST(lv), on = L.filter(([id]) => !off.has(id)).length;
  const chips = (xs) => xs.map(([id, n]) => `<button type="button" class="chip hs-c" data-hs="${id}" data-lv="${lv}" aria-pressed="${!off.has(id)}">${esc(n)}</button>`).join('');
  const body = lv === 'word' ? `<div class="hs-g">${chips(L)}</div>`
    : ['marqum', 'maknaz', 'fasr', 'afnan'].map((sec) => `<div class="hs-g"><b>${esc(site[sec].name)}</b>${chips(L.filter((x) => x[2] === sec))}</div>`).join('');
  return `<details class="hs-pick"><summary>ما يظهر لي <span class="muted">(${ar(on)} من ${ar(L.length)})</span></summary>${body}
    <div class="hs-g"><button type="button" class="btn ghost" data-hs-all="${lv}">أظهرها كلها</button><button type="button" class="btn ghost" data-hs-none="${lv}">أخفها كلها</button></div></details>
    <p class="hs-x"><button type="button" class="btn" data-hs-pdf="${lv}">صدّر الحصيلة PDF</button></p>`;
}
if (typeof document !== 'undefined') document.addEventListener('click', (e) => {
  const c = e.target.closest?.('[data-hs], [data-hs-all], [data-hs-none]');
  if (!c) return;
  const lv = c.dataset.lv || c.dataset.hsAll || c.dataset.hsNone, off = offOf(lv);
  if (c.dataset.hs) { if (off.has(c.dataset.hs)) off.delete(c.dataset.hs); else off.add(c.dataset.hs); }
  else if (c.dataset.hsAll) off.clear();
  else LIST(lv).forEach(([id]) => off.add(id));
  localStorage.setItem(KEY(lv), JSON.stringify([...off]));
  document.dispatchEvent(new CustomEvent('mathaba:hasila', { detail: { level: lv, open: true } }));
});

const section = (title, sec, h) => `<section class="hs-s" style="--c:${sec ? site[sec].color : '#0F172A'}"><h4>${esc(title)}${sec ? ` <small>${esc(site[sec].name)}</small>` : ''}</h4>${h}</section>`;
// حصيلة الآية
export async function ayahHasila(s, a, p, openPick) {
  const off = offOf('ayah'), L = AYAH.filter(([id]) => !off.has(id));
  const hs = await Promise.all(L.map(([, , , f]) => f(s, a, p).catch(() => '')));
  const body = L.map(([, n, sec], i) => (hs[i] ? section(n, sec, hs[i]) : '')).join('');
  return picker('ayah').replace('<details', openPick ? '<details open' : '<details') +
    (body || muted(L.length ? 'لا شيء مما اخترته مدخل في هذه الآية بعد.' : 'أخفيت الأبواب كلها. اختر ما يظهر لك من «ما يظهر لي».'));
}
// أبواب الحصيلة لملف PDF (public/malaf/malaf.js): كل باب، وكل مصدر فيه وحده، ليختار القارئ منها.
// المختار ابتداءً ما يظهر له من الحصيلة، أو أبواب القسم المفتوح؛ من كل باب مصدره الأول، لئلا يطول الملف
const isEmpty = /^<p class="muted">[^<]*<\/p>$/;
function partsOf(n, note, h, on) {
  const t = document.createElement('template'), out = []; t.innerHTML = h;
  const box = t.content.querySelector('.srcs');
  if (box) {
    const names = [...box.querySelectorAll(':scope > .src-chips [data-src]')].map((x) => x.textContent);
    box.querySelectorAll(':scope > .src-pane').forEach((el, j) => out.push({ t: `${n}: ${names[j]}`, note, html: el.innerHTML, on: on && !j }));
    box.remove();
  }
  if (t.content.textContent.trim()) out.push({ t: n, note, html: t.innerHTML, on });
  return out;
}
export async function ayahParts(s, a, p, lens) {
  const off = offOf('ayah'), hs = await Promise.all(AYAH.map(([, , , f]) => f(s, a, p).catch(() => '')));
  return AYAH.flatMap(([id, n, sec], i) => (hs[i] ? partsOf(n, site[sec].name, hs[i], site[lens] ? sec === lens && id !== 'athar' : !off.has(id)) : []));
}
// tab: لوح واحد من ألواح الكلمة، بكل مصادره، أولها هو المختار ابتداءً (at: ترتيب المصدر المفتوح)
export async function wordParts(key, p, tab, at = 0) {
  const [s, a] = key.split(':').map(Number), w = (await fasrData(s))?.words?.[key] || {}, off = offOf('word');
  const list = tab ? WORDS.filter(([id]) => id === tab) : WORDS, hs = await Promise.all(list.map(([id]) => Promise.resolve(WORD[id]?.(key, s, a, p, w)).catch(() => '')));
  return { word: w.t || '', parts: list.flatMap(([id, n], i) => { const h = bare(hs[i]).trim(); return h && !isEmpty.test(h) ? partsOf(n, '', h, !!tab || !off.has(id)).map((x, j) => (tab ? { ...x, on: j === at } : x)) : []; }) };
}
// حصيلة الكلمة: تبويبات الكلمة كلها بعضها تحت بعض
export async function wordHasila(key, p, openPick) {
  const [s, a] = key.split(':').map(Number);
  const d = await fasrData(s), w = d?.words?.[key] || {};
  const off = offOf('word'), L = WORDS.filter(([id]) => !off.has(id));
  const hs = await Promise.all(L.map(([id]) => WORD[id]?.(key, s, a, p, w).catch(() => '') ?? ''));
  const empty = /^<p class="muted">[^<]*<\/p>$/;
  const body = L.map(([, n], i) => { const h = bare(hs[i]).trim(); return h && !empty.test(h) ? section(n, null, h) : ''; }).join('');
  return picker('word').replace('<details', openPick ? '<details open' : '<details') +
    (body || muted(L.length ? 'لا شيء مما اخترته مدخل في هذه الكلمة بعد.' : 'أخفيت الأبواب كلها. اختر ما يظهر لك من «ما يظهر لي».'));
}
