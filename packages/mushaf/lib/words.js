// ما يُعرض عن الكلمة وعن الآية كاملة من الأقسام كلها، فوق ما في lenses.js:
// - لوح فسر في لوحة الآية: نص التفسير (يختار القارئ كتابه) وكلمات الآية بغريبها وجذرها.
// - لوح «الكل»: لمحات قصيرة من الأقسام كلها عن الآية بعضها تحت بعض، والتفصيل في لوح كل قسم.
// - بطاقة الكلمة ومعلومتها المختصرة عند المرور (public/mushaf-tap.js).
// يستورده لوح الآية في مثابة، ويُحزم مع lenses.js لمصاحف الأقسام (src/pages/mushaf-lenses.js.ts).
import { sites, site, fill, getJSON, esc, ar, plural, marqumWords, fasilaText } from './lenses.js';
import { loader } from './rosette.js';

// جذر مثابة: مسار فسر بلا «فسر/»
export const ROOT = site.fasr.home.slice(0, -'فسر/'.length);
const fasrData = (s) => getJSON(`${site.fasr.home}data/s/${s}.json`);
const gharibOf = (s) => getJSON(`${ROOT}data/gharib/${s}.json`);
// نكت «موسوعة التفسير البلاغي» المربوطة بالكلمات (src/pages/data/balagha/[s].json.ts)
const balaghaOf = (s) => getJSON(`${ROOT}data/balagha/${s}.json`);
export const balaghaFor = (b, key) => (b?.w?.[key] || []).map((i) => b.n[i]);
export const balaghaLink = (key, n) => { const [s, a] = key.split(':'); return `${site.fasr.home}آية/${s}/${a}/#hq-${n[3]}-${n[4]}`; };
const nkMore = (n) => (n === 1 ? 'نكتة أخرى' : n === 2 ? 'نكتتان أخريان' : plural(n, 'نكتة أخرى', 'نكت أخرى', 'نكتة أخرى', 'نكتتان أخريان'));
const qHtml = (t) => esc(t).replace(/﴿[^﴾]*﴾/g, (x) => `<span class="q">${x}</span>`);
const short = (t, n) => { t = String(t ?? ''); return t.length > n ? t.slice(0, n) + '…' : t; };
const naql = (g) => `${esc(g[3])} <span class="muted cite">(${esc(g[0])}${g[2] ? `، ${esc(g[2])}` : ''})</span>`;

// نص الآية من بيانات فسر (للنسخ والمشاركة)
export async function ayahText(s, a) {
  const d = await fasrData(s);
  return (d?.ayat[a - 1] || []).map((id) => d.words[id]?.t).filter(Boolean).join(' ');
}

// ---------- التفسير ----------
const TF_KEY = 'fasr-kutub'; // مشترك مع صفحة الآية في فسر
const tfBook = () => { try { return JSON.parse(localStorage.getItem(TF_KEY) || '{}').book; } catch { return null; } };
const tfCache = {};
// نصوص الكتب من ملفات فسر، وفي فهرس الكتب أوائل حزمها p0 وp1 … [[سورة، آية]، …] (انظر fetchText في sites/fasr/src/lib/kutub-text.ts)
async function tfText(meta, slug, s, a) {
  const parts = meta.books.find((b) => b[0] === slug)?.[5];
  const k = (parts ?? []).filter(([x, y]) => x < s || (x === s && y <= a)).length - 1;
  if (k < 0) return '';
  const url = `${site.fasr.home}data/tafsir/${slug}/p${k}.json`;
  const rows = await (tfCache[url] ??= fetch(url).then((r) => { if (!r.ok) throw 0; return r.json(); }).catch(() => { delete tfCache[url]; throw new Error('تعذّر جلب النص'); }));
  return rows.find((r) => r[0] === s && r[1] <= a && a <= r[2])?.at(-1) ?? '';
}
function tfHtml(text) {
  if (!text) return '<p class="muted">لا كلام لهذا الكتاب على الآية.</p>';
  const notes = [];
  let t = text.replace(/\[\[([\s\S]+?)\]\]/g, (_, n) => { notes.push(n.trim()); return `\u0001${notes.length}\u0002`; });
  let h = esc(t).replace(/﴿([^﴾]*)﴾/g, '<span class="q">﴿$1﴾</span>').replace(/\u0001(\d+)\u0002/g, (_, n) => `<sup>(${ar(n)})</sup>`);
  h = h.split(/\n+/).filter((x) => x.trim()).map((x) => `<p>${x}</p>`).join('');
  if (notes.length) h += `<div class="tf-n">${notes.map((n, i) => `<p>(${ar(i + 1)}) ${esc(n)}</p>`).join('')}</div>`;
  return h;
}
export async function tafsir(s, a) {
  const meta = await getJSON(`${ROOT}data/tafsir-books.json`);
  if (!meta?.books?.length) return '';
  const slugs = meta.books.map((b) => b[0]);
  const cur = slugs.includes(tfBook()) ? tfBook() : slugs.includes('ar-tafsir-muyassar') ? 'ar-tafsir-muyassar' : slugs[0];
  const opts = meta.cats.map(([id, label]) => `<optgroup label="${esc(label)}">${meta.books.filter((b) => b[1] === id).map((b) =>
    `<option value="${b[0]}"${b[0] === cur ? ' selected' : ''}>${esc(b[3])}${b[4] ? ` (${ar(b[4])}هـ)` : ''}: ${esc(b[2])}</option>`).join('')}</optgroup>`).join('');
  let body;
  try { body = tfHtml(await tfText(meta, cur, s, a)); } catch (e) { body = `<p class="muted">${e.message}</p>`; }
  return `<div class="tf" data-k="${s}:${a}"><h4>التفسير</h4><select class="tf-sel" aria-label="كتاب التفسير">${opts}</select><div class="tf-t">${body}</div>
    <p class="muted tf-src">النصوص من نسخ QUL و«تراث»، وفي صفحة الآية في فسر كل الكتب والمقارنة بينها.</p></div>`;
}
if (typeof document !== 'undefined') document.addEventListener('change', async (e) => {
  const sel = e.target.closest?.('.tf-sel');
  if (!sel) return;
  const box = sel.closest('.tf'), [s, a] = box.dataset.k.split(':').map(Number), t = box.querySelector('.tf-t');
  try { const o = JSON.parse(localStorage.getItem(TF_KEY) || '{}'); o.book = sel.value; localStorage.setItem(TF_KEY, JSON.stringify(o)); } catch {}
  t.innerHTML = loader();
  try { t.innerHTML = tfHtml(await tfText(await getJSON(`${ROOT}data/tafsir-books.json`), sel.value, s, a)); } catch (er) { t.innerHTML = `<p class="muted">${er.message}</p>`; }
});

// ---------- لوح فسر: التفسير ثم الكلمات بغريبها ----------
const baseFasr = fill.fasr;
fill.fasr = async function (s, a, p) {
  const [d, gh, athar, tf] = await Promise.all([fasrData(s), gharibOf(s), getJSON(`${site.fasr.home}data/athar/${s}/${a}.json`), tafsir(s, a).catch(() => '')]);
  if (!d) return tf || baseFasr(s, a, p);
  const rows = (d.ayat[a - 1] || []).map((id) => {
    const w = d.words[id] || {}, g = gh?.w?.[id] || [];
    const gl = g.length ? `${naql(g[0])}${g.length > 1 ? `<details><summary>${plural(g.length - 1, 'نقل آخر', 'نقول أخرى', 'نقلًا آخر', 'نقلان آخران')}</summary>${g.slice(1).map((x) => `<p>${naql(x)}</p>`).join('')}</details>` : ''}` : '';
    return gl ? `<tr><td class="q"><a href="${site.fasr.home}كلمة/${id}/">${esc(w.t)}</a></td><td>${gl}</td></tr>` : '';
  }).join('');
  const n = athar ? athar.sections.reduce((t, x) => t + x.items.length, 0) : 0;
  return `${tf}${rows ? `<h4>معاني الكلمات</h4><table class="mini gw"><thead><tr><th>الكلمة</th><th>المعنى</th></tr></thead><tbody>${rows}</tbody></table>
    ` : ''}` +
    (n ? `<p>${plural(n, 'أثر', 'آثار', 'أثرًا', 'أثران')} في تفسيرها، تجدها في فسر.</p>` : '');
};

// ---------- «الكل»: ما في الأقسام كلها عن الآية ----------
// «حصيلة مثابة» (كان اسمها «الكل»): آخر الألواح، وتعرض ما في الأقسام كلها كاملًا من lib/hasila.js
export const ALL = { id: 'all', name: 'حصيلة مثابة', about: 'كل ما في مثابة عن الآية، كاملًا، وتختار ما يظهر لك', color: '#0F172A' };
// خلاصة أحكام كتب الوقف والابتداء على كلمات الآية (من بيانات جدول المقارنة في مرقوم)
const waqfData = (s) => [getJSON(`${site.marqum.home}data/waqf.json`), getJSON(`${site.marqum.home}data/waqf/${s}.json`)];
function waqfLamha(s, a, W, wq) {
  if (!wq) return '';
  const books = Object.fromEntries((W?.books || []).map((b) => [b.key, b.short]));
  const es = Object.keys(wq.k || {}).filter((k) => k.startsWith(`${s}:${a}:`)).flatMap((k) => (wq.w?.[wq.k[k]] || []).map((e) => ({ ...e, t: wq.ctx?.[wq.k[k]]?.[3] })));
  if (!es.length) return '';
  const nb = new Set(es.map((e) => e.b)).size, strong = es.filter((x) => /تام|كاف|حسن|قبيح|لازم/.test(x.g)), e = pick(strong.length ? strong : es);
  return `الوقف على <span class="q">${esc(e.t)}</span> ${esc(e.g)} عند ${esc(books[e.b] || e.b)}${es.length > 1 ? ` <span class="muted">ومعه ${plural(es.length - 1, 'حكم آخر', 'أحكام أخرى', 'حكمًا آخر', 'حكمان آخران')} من ${nb === 1 ? 'كتاب واحد' : plural(nb, 'كتاب', 'كتب', 'كتابًا', 'كتابين')}</span>` : ''}`;
}
// لوح مرقوم في مثابة: العدّ والرسم (lenses.js) وتحتهما لمحة الوقف والابتداء
const baseMarqum = fill.marqum;
fill.marqum = async function (s, a, p) {
  const [h, W, wq] = await Promise.all([baseMarqum(s, a, p), ...waqfData(s)]);
  const w = waqfLamha(s, a, W, wq);
  return h + (w ? `<p><b>الوقف والابتداء:</b> ${w}</p>` : '');
};

// لمحات قصيرة من كل قسم عن الآية، تشوّق إلى ما فيه وتتنوّع في كل مرة:
// يُجمع لكل قسم ما يتوفر عن الآية من أصنافه (سطر لكل صنف يبدأ باسمه، مختصر لا كامل)، ثم يُعرض صنفان منها
// بترتيب عشوائي ومثال عشوائي، وزر «لمحات أخرى» يُظهر الباقي، والتفصيل كله بـ«المزيد في …».
const line = (name, h) => (h ? `<b>${name}:</b> ${h}` : '');
const pick = (xs) => xs[Math.floor(Math.random() * xs.length)];
const shuffle = (xs) => { const a = [...xs]; for (let i = a.length - 1; i > 0; i--) { const j = Math.floor(Math.random() * (i + 1)); [a[i], a[j]] = [a[j], a[i]]; } return a; };
const SHOW = 2;
function LIST(xs, weak = []) {
  let all = shuffle(xs.filter(Boolean));
  if (!all.length) all = weak.filter(Boolean);
  if (!all.length) return '';
  const li = (h, i) => `<li${i >= SHOW ? ' hidden' : ''}>${h}</li>`;
  return `<ul class="lamha">${all.map(li).join('')}</ul>${all.length > SHOW ? `<button type="button" class="lamha-more">لمحات أخرى (${ar(all.length - SHOW)})</button>` : ''}`;
}
if (typeof document !== 'undefined') document.addEventListener('click', (e) => {
  const b = e.target.closest?.('.lamha-more');
  if (!b) return;
  b.previousElementSibling?.querySelectorAll('li[hidden]').forEach((x) => (x.hidden = false));
  b.remove();
});
const one = (n, w1, few, many, two) => (n === 1 ? `${w1} واحد` : plural(n, w1, few, many, two));
const firstLine = (t) => { const ls = String(t || '').split('\n').map((x) => x.replace(/^\s*[-–•]\s*/, '').trim()).filter((x) => x.length > 12); return ls.length ? pick(ls) : ''; };
export const teaser = {
  async marqum(s, a, p) {
    const [ws, W, wq] = await Promise.all([marqumWords(p).then((x) => x?.filter((w) => w.ayah === `${s}:${a}`)), ...waqfData(s)]);
    const out = [], weak = [];
    const nums = ws?.find((w) => w.nums)?.nums;
    if (nums) {
      if (nums.every(([, v]) => v === a)) weak.push(line('العدّ', `رقمها ${ar(a)} في الأعداد الستة`));
      else { const g = new Map(); for (const [n, v] of nums) g.set(v, [...(g.get(v) || []), n]); out.push(line('العدّ', `يختلف رقمها: ${[...g].map(([v, ns]) => `${v == null ? 'غير معدودة' : ar(v)} في ${ns.map(esc).join(' و')}`).join('، و')}`)); }
    }
    if (ws?.length) {
      const d = ws.filter((w) => w.diff.length);
      if (d.length) { const w = pick(d), [r, t] = pick(w.diff); out.push(line('الرسم', `<span class="q">${esc(w.h)}</span> تُرسم في مصحف ${esc(r)} <span class="q">${esc(t)}</span>${d.length > 1 ? ` <span class="muted">و${one(d.length - 1, 'كلمة أخرى', 'كلمات أخرى', 'كلمة أخرى', 'كلمتان أخريان')}</span>` : ''}`)); }
      else weak.push(line('الرسم', 'لا يختلف رسم كلماتها في مصاحف الروايات السبع'));
    }
    out.push(line('الوقف والابتداء', waqfLamha(s, a, W, wq)));
    return LIST(out, weak);
  },
  async fasr(s, a, p) {
    const [d, gh, ir, jd, us, athar] = await Promise.all([fasrData(s), gharibOf(s), getJSON(`${ROOT}data/irab/${s}.json`), getJSON(`${ROOT}data/jadwal/${s}.json`), p ? getJSON(`${ROOT}data/uslub/${p}.json`) : null, getJSON(`${site.fasr.home}data/athar/${s}/${a}.json`)]);
    const ids = d?.ayat?.[a - 1] || [], out = [];
    const g = ids.filter((id) => gh?.w?.[id]?.length);
    if (g.length) { const id = pick(g), x = pick(gh.w[id]); out.push(line('الغريب', `<span class="q">${esc(d.words[id]?.t)}</span>: ${esc(short(x[3], 110))} <span class="muted">(${esc(x[0])})</span>`)); }
    const sh = ids.filter((id) => d.words[id]?.shawahid?.length);
    if (sh.length) { const id = pick(sh), x = pick(d.words[id].shawahid); out.push(line('شواهد الغريب', `يُستشهد على <span class="q">${esc(d.words[id].t)}</span> بقول الشاعر: «${esc(short(x.v, 90))}»`)); }
    const t = ir?.a?.[a]?.[0];
    if (t) out.push(line('الإعراب', esc(short(t, 120))));
    const grp = (jd?.g || []).find((x) => x.a?.[0] <= a && a <= x.a?.[1]);
    const by = firstLine(grp?.bayan); if (by) out.push(line('البلاغة', esc(short(by, 120))));
    const fw = firstLine(grp?.fawaid); if (fw) out.push(line('فوائد', esc(short(fw, 120))));
    const ue = (us?.e || []).filter((x) => x.r === `${s}:${a}`);
    if (ue.length) { const c = us.c?.[pick(ue).c]; if (c?.title) out.push(line('أسلوب القرآن', `تدخل في باب «${esc(short(c.title, 80))}» من دراسات عضيمة`)); }
    const n = athar ? athar.sections.reduce((m, x) => m + x.items.length, 0) : 0;
    if (n) out.push(line('التفسير بالمأثور', `${one(n, 'أثر', 'آثار', 'أثرًا', 'أثران')} عن السلف في تفسيرها`));
    return LIST(out);
  },
  async maknaz(s, a) {
    const [kh, sd] = await Promise.all([getJSON(`${site.maknaz.home}data/khilaf/${s}.json`), getJSON(`${site.maknaz.home}data/shadh/${s}.json`)]);
    const has = (keys) => keys?.some((k) => k.startsWith(`${s}:${a}:`));
    const spans = (kh?.spans || []).filter((sp) => has(sp.keys)), out = [];
    if (spans.length) out.push(line('القراءات المتواترة', `${one(spans.length, 'موضع خلاف', 'مواضع خلاف', 'موضع خلاف', 'موضعا خلاف')}، ${spans.length === 1 ? 'هو' : 'منها'}: ${pick(spans).wujuh.map((w) => `<span class="q">${esc(w.text)}</span>`).join(' / ')}`));
    const sh = (sd?.items || []).filter((x) => x.class === 'shadh' && has(x.keys));
    if (sh.length) { const x = pick(sh); out.push(line('القراءات الشاذة', `قُرئ <span class="q">${esc(x.text)}</span>${x.desc ? ` <span class="muted">${esc(short(x.desc, 80))}</span>` : ''}${sh.length > 1 ? ` <span class="muted">و${one(sh.length - 1, 'قراءة أخرى', 'قراءات أخرى', 'قراءة أخرى', 'قراءتان أخريان')}</span>` : ''}`)); }
    return LIST(out);
  },
  async afnan(s, a) {
    const d = await getJSON(`${site.afnan.home}data/a/${s}.json`);
    const by = new Map(); for (const e of d?.ayat?.[a] || []) by.set(e.k, [...(by.get(e.k) || []), e]);
    return LIST([...by].map(([k, es]) => { const e = pick(es); return line(esc(k), esc(short(e.title, 90)) + (es.length > 1 ? ` <span class="muted">و${one(es.length - 1, 'مدخل آخر', 'مداخل أخرى', 'مدخلًا آخر', 'مدخلان آخران')}</span>` : '')); }));
  },
};

fill.all = async function (s, a, p, order) {
  const ids = (order || sites.map((x) => x.id)).filter((id) => fill[id] && site[id]);
  const hs = await Promise.all(ids.map((id) => (teaser[id] || fill[id])(s, a, p).catch(() => '')));
  const more = (id) => site[id].link.replace('{s}', s).replace('{a}', a).replace('{p}', p);
  return ids.map((id, i) => `<section class="all-sec" style="--c:${site[id].color}"><h3>${site[id].name} <small>${esc(site[id].about)}</small></h3>
    <div class="body">${hs[i] || '<p class="muted">لا بيانات في هذا القسم لهذه الآية بعد.</p>'}</div><a class="more" href="${more(id)}">المزيد في ${site[id].name} ←</a></section>`).join('');
};

// ---------- الكلمة ----------
// بطاقة الكلمة (س:آ:ك) في صفحة المصحف p: صرفها وغريبها من فسر، وخلافها من مكنز، ورسمها في الروايات من مرقوم
export async function wordCard(key, p) {
  const [s, a] = key.split(':').map(Number);
  const [d, gh, kh, mq, bl] = await Promise.all([fasrData(s), gharibOf(s), getJSON(`${site.maknaz.home}data/khilaf/${s}.json`), p ? marqumWords(p).catch(() => null) : null, balaghaOf(s)]);
  const w = d?.words?.[key] || {};
  const out = [];
  const morph = [w.root && `الجذر: ${esc(w.root)}`, w.lemma && `الأصل: ${esc(w.lemma)}`, w.wazn && `الوزن: ${esc(w.wazn)}`, w.sarf && esc(w.sarf)].filter(Boolean);
  const g = gh?.w?.[key] || [];
  const nk = balaghaFor(bl, key);
  const nkH = nk.length ? `<p><b>البلاغة:</b></p><ul class="lamha">${nk.slice(0, 3).map((n) => `<li><a href="${balaghaLink(key, n)}">${qHtml(n[0])}</a>${n[1] ? ` <span class="muted">${qHtml(short(n[1], 120))}</span>` : ''}</li>`).join('')}</ul>${nk.length > 3 ? `<p class="muted">و${nkMore(nk.length - 3)} في صفحة الآية</p>` : ''}` : '';
  if (morph.length || g.length || nk.length) out.push(`<section style="--c:${site.fasr.color}"><h4>فسر</h4>${morph.length ? `<p>${morph.join(' · ')}</p>` : ''}${g.map((x) => `<p>${naql(x)}</p>`).join('')}${nkH}<a class="more" href="${site.fasr.home}كلمة/${key}/">الكلمة في فسر ←</a></section>`);
  const sp = (kh?.spans || []).filter((x) => x.keys.includes(key));
  if (sp.length) out.push(`<section style="--c:${site.maknaz.color}"><h4>مكنز</h4><p>${sp.map((x) => x.wujuh.map((v) => `<span class="q">${esc(v.text)}</span>`).join(' / ')).join('، ')}</p><a class="more" href="${site.maknaz.home}#w/${key}">الخلاف فيها في مكنز ←</a></section>`);
  const mw = mq?.find((x) => x.key === key);
  const mqH = [mw?.fas?.yes && `خلاف في العدّ: ${fasilaText(mw.fas)}.`, mw?.diff.length && `يختلف رسمها: ${mw.diff.map(([r, t]) => `${esc(r)} <span class="q">${esc(t)}</span>`).join('، ')}`].filter(Boolean);
  if (mqH.length) out.push(`<section style="--c:${site.marqum.color}"><h4>مرقوم</h4>${mqH.map((x) => `<p>${x}</p>`).join('')}</section>`);
  return { t: w.t || '', html: out.join('') || '<p class="muted">لا بيانات لهذه الكلمة في الأقسام بعد.</p>' };
}

// معلومة مختصرة عن الكلمة، تظهر عند المرور بالمؤشر (public/mushaf-tap.js).
// في مصحف مثابة (sec = 'hub') تجمع الأقسام كلها: غريب فسر وجذرها، وخلاف مكنز، واختلاف رسمها في مرقوم.
// وفي مصحف كل قسم ما يخص القسم وحده؛ وفي أفنان لا معلومة على مستوى الكلمة فلا تظهر.
export async function wordBrief(key, sec = 'hub', p = 0) {
  const s = +key.split(':')[0];
  const want = (id) => sec === 'hub' || sec === id;
  if (!['hub', 'fasr', 'maknaz', 'marqum'].includes(sec)) return '';
  const [d, gh, kh, mq, bl] = await Promise.all([
    fasrData(s), want('fasr') ? gharibOf(s) : null,
    want('maknaz') ? getJSON(`${site.maknaz.home}data/khilaf/${s}.json`) : null,
    want('marqum') && p ? marqumWords(p).catch(() => null) : null,
    want('fasr') ? balaghaOf(s) : null]);
  const w = d?.words?.[key];
  if (!w) return '';
  const rows = [];
  const tag = (id) => (sec === 'hub' ? `<span class="mt-tg" style="--c:${site[id].color}">${site[id].name}</span> ` : '');
  if (want('fasr')) {
    const g = gh?.w?.[key]?.[0];
    const t = g ? `${esc(short(g[3], 140))} <span class="muted">(${esc(g[0])})</span>` : w.sarf ? `<span class="muted">${esc(w.sarf)}</span>` : '';
    if (t || w.root) rows.push(`${tag('fasr')}${w.root ? `<span class="muted">${esc(w.root)}</span>${t ? ' · ' : ''}` : ''}${t}`);
    const nk = balaghaFor(bl, key);
    if (nk.length) rows.push(`${tag('fasr')}<span class="muted">بلاغة:</span> ${qHtml(short(nk[0][0], 90))}${nk.length > 1 ? ` <span class="muted">و${nkMore(nk.length - 1)}</span>` : ''}`);
  }
  if (want('maknaz')) {
    const sp = (kh?.spans || []).filter((x) => x.keys.includes(key));
    const wj = sp.flatMap((x) => x.wujuh.map((v) => v.text));
    if (wj.length) rows.push(`${tag('maknaz')}${wj.length > 1 ? 'فيها خلاف: ' : ''}${wj.slice(0, 4).map((t) => `<span class="q">${esc(t)}</span>`).join(' / ')}${wj.length > 4 ? ' …' : ''}`);
    else if (sec === 'maknaz') {
      // لا خلاف في فرشها، وقد يكون فيها أصول (مواضعها مضغوطة في occ وعناوينها في rules)
      const us = [...new Set((kh?.occ || []).filter((o) => o[2].includes(key) && kh.rules?.[o[1]]?.m !== 't').map((o) => kh.rules[o[1]].title))];
      rows.push(us.length ? `<span class="muted">أصول:</span> ${us.slice(0, 3).map(esc).join('، ')}${us.length > 3 ? ' …' : ''}` : '<span class="muted">لا خلاف فيها في المدخل بعد</span>');
    }
  }
  if (want('marqum')) {
    const mw = mq?.find((x) => x.key === key);
    if (mw?.fas && (mw.fas.yes || sec === 'marqum')) rows.push(`${tag('marqum')}${mw.fas.yes ? 'خلاف في العدّ: ' : ''}${fasilaText(mw.fas)}`);
    if (mw?.diff.length) rows.push(`${tag('marqum')}يختلف رسمها: ${mw.diff.slice(0, 4).map(([r, t]) => `${esc(r)} <span class="q">${esc(t)}</span>`).join('، ')}`);
    else if (sec === 'marqum' && mq) rows.push('<span class="muted">رسمها واحد في مصاحف الروايات</span>');
  }
  if (!rows.length) return '';
  return `<b class="q">${esc(w.t)}</b>${rows.map((r) => `<br>${r}`).join('')}`;
}
