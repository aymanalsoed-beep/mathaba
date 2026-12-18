// ما يُعرض عن الكلمة وعن الآية كاملة من الأقسام كلها، فوق ما في lenses.js:
// - لوح فسر في لوحة الآية: نص التفسير (يختار القارئ كتابه) وكلمات الآية بغريبها وجذرها.
// - لوح «الكل»: لمحات قصيرة من الأقسام كلها عن الآية بعضها تحت بعض، والتفصيل في لوح كل قسم.
// - بطاقة الكلمة ومعلومتها المختصرة عند المرور (public/mushaf-tap.js).
// يستورده لوح الآية في مثابة، ويُحزم مع lenses.js لمصاحف الأقسام (src/pages/mushaf-lenses.js.ts).
import { sites, site, fill, getJSON, esc, ar, plural, marqumWords } from './lenses.js';

// جذر مثابة: مسار فسر بلا «فسر/»
export const ROOT = site.fasr.home.slice(0, -'فسر/'.length);
const fasrData = (s) => getJSON(`${site.fasr.home}data/s/${s}.json`);
const gharibOf = (s) => getJSON(`${ROOT}data/gharib/${s}.json`);
const short = (t, n) => { t = String(t ?? ''); return t.length > n ? t.slice(0, n) + '…' : t; };
const naql = (g) => `${esc(g[3])} <span class="muted">(${esc(g[0])}${g[2] ? `، ${esc(g[2])}` : ''})</span>`;

// نص الآية من بيانات فسر (للنسخ والمشاركة)
export async function ayahText(s, a) {
  const d = await fasrData(s);
  return (d?.ayat[a - 1] || []).map((id) => d.words[id]?.t).filter(Boolean).join(' ');
}

// ---------- التفسير ----------
const TF_KEY = 'fasr-kutub'; // مشترك مع صفحة الآية في فسر
const tfBook = () => { try { return JSON.parse(localStorage.getItem(TF_KEY) || '{}').book; } catch { return null; } };
const tfCache = {};
function tfText(meta, slug, s, a) {
  const p = `tafsir/${slug}/${s}/${a}.json`;
  return (tfCache[p] ??= (async () => {
    for (const u of [`https://cdn.jsdelivr.net/gh/${meta.repo}@${meta.version}/${p}`, `https://raw.githubusercontent.com/${meta.repo}/${meta.version}/${p}`]) {
      try { const r = await fetch(u); if (r.ok) return (await r.json()).text ?? ''; if (r.status === 404) return ''; } catch {}
    }
    delete tfCache[p]; throw new Error('تعذّر جلب النص');
  })());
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
async function tafsir(s, a) {
  const meta = await getJSON(`${ROOT}data/tafsir-books.json`);
  if (!meta?.books?.length) return '';
  const slugs = meta.books.map((b) => b[0]);
  const cur = slugs.includes(tfBook()) ? tfBook() : slugs.includes('ar-tafsir-muyassar') ? 'ar-tafsir-muyassar' : slugs[0];
  const opts = meta.cats.map(([id, label]) => `<optgroup label="${esc(label)}">${meta.books.filter((b) => b[1] === id).map((b) =>
    `<option value="${b[0]}"${b[0] === cur ? ' selected' : ''}>${esc(b[3])}${b[4] ? ` (${ar(b[4])}هـ)` : ''}: ${esc(b[2])}</option>`).join('')}</optgroup>`).join('');
  let body;
  try { body = tfHtml(await tfText(meta, cur, s, a)); } catch (e) { body = `<p class="muted">${e.message}</p>`; }
  return `<div class="tf" data-k="${s}:${a}"><h4>التفسير</h4><select class="tf-sel" aria-label="كتاب التفسير">${opts}</select><div class="tf-t">${body}</div>
    <p class="muted tf-src">النصوص من نسخ QUL ولم تُقابَل بالمطبوع بعد، وفي صفحة الآية في فسر كل الكتب والمقارنة بينها.</p></div>`;
}
if (typeof document !== 'undefined') document.addEventListener('change', async (e) => {
  const sel = e.target.closest?.('.tf-sel');
  if (!sel) return;
  const box = sel.closest('.tf'), [s, a] = box.dataset.k.split(':').map(Number), t = box.querySelector('.tf-t');
  try { const o = JSON.parse(localStorage.getItem(TF_KEY) || '{}'); o.book = sel.value; localStorage.setItem(TF_KEY, JSON.stringify(o)); } catch {}
  t.innerHTML = '<p class="muted">…</p>';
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
    <p class="muted">المعاني منقولة آليًّا من كتب الغريب ولم تُراجع بعد.</p>` : ''}` +
    (n ? `<p>${plural(n, 'أثر', 'آثار', 'أثرًا', 'أثران')} في تفسيرها، تجدها في فسر.</p>` : '');
};

// ---------- «الكل»: ما في الأقسام كلها عن الآية ----------
export const ALL = { id: 'all', name: 'الكل', about: 'ما في الأقسام كلها عن الآية', color: '#0F172A' };
// خلاصة أحكام كتب الوقف والابتداء على كلمات الآية (من بيانات جدول المقارنة في مرقوم)
const waqfData = (s) => [getJSON(`${site.marqum.home}data/waqf.json`), getJSON(`${site.marqum.home}data/waqf/${s}.json`)];
function waqfLamha(s, a, W, wq) {
  if (!wq) return '';
  const books = Object.fromEntries((W?.books || []).map((b) => [b.key, b.short]));
  const es = Object.keys(wq.k || {}).filter((k) => k.startsWith(`${s}:${a}:`)).flatMap((k) => (wq.w?.[wq.k[k]] || []).map((e) => ({ ...e, t: wq.ctx?.[wq.k[k]]?.[3] })));
  if (!es.length) return '';
  const nb = new Set(es.map((e) => e.b)).size, e = es.find((x) => /تام|كاف|حسن/.test(x.g)) || es[0];
  return `${es.length === 1 ? 'حكم واحد' : plural(es.length, 'حكم', 'أحكام', 'حكمًا', 'حكمان')} من ${nb === 1 ? 'كتاب واحد' : plural(nb, 'كتاب', 'كتب', 'كتابًا', 'كتابين')}، ${es.length === 1 ? 'هو' : 'منها'}: الوقف على <span class="q">${esc(e.t)}</span> ${esc(e.g)} عند ${esc(books[e.b] || e.b)}`;
}
// لوح مرقوم في مثابة: العدّ والرسم (lenses.js) وتحتهما لمحة الوقف والابتداء
const baseMarqum = fill.marqum;
fill.marqum = async function (s, a, p) {
  const [h, W, wq] = await Promise.all([baseMarqum(s, a, p), ...waqfData(s)]);
  const w = waqfLamha(s, a, W, wq);
  return h + (w ? `<p><b>الوقف والابتداء:</b> ${w}</p>` : '');
};

// لمحات قصيرة من كل قسم عن الآية، تشوّق إلى ما فيه: سطر لكل علم يبدأ باسمه، والتفصيل في القسم نفسه
const line = (name, h) => (h ? `<li><b>${name}:</b> ${h}</li>` : '');
const LIST = (xs) => { const h = xs.filter(Boolean).join(''); return h ? `<ul class="lamha">${h}</ul>` : ''; };
const firstOf = (xs, n, more) => xs.slice(0, n).join('، ') + (xs.length > n ? ` ${more(xs.length - n)}` : '');
export const teaser = {
  async marqum(s, a, p) {
    const [ws, W, wq] = await Promise.all([marqumWords(p).then((x) => x?.filter((w) => w.ayah === `${s}:${a}`)), ...waqfData(s)]);
    const out = [];
    const nums = ws?.find((w) => w.nums)?.nums;
    if (nums) {
      if (nums.every(([, v]) => v === a)) out.push(line('العدّ', `رقمها ${ar(a)} في الأعداد الستة`));
      else { const g = new Map(); for (const [n, v] of nums) g.set(v, [...(g.get(v) || []), n]); out.push(line('العدّ', `يختلف رقمها: ${[...g].map(([v, ns]) => `${v == null ? 'غير معدودة' : ar(v)} في ${ns.map(esc).join(' و')}`).join('، و')}`)); }
    }
    if (ws?.length) {
      const d = ws.filter((w) => w.diff.length);
      out.push(line('الرسم', d.length ? `يختلف رسم ${firstOf(d.map((w) => `<span class="q">${esc(w.h)}</span>`), 2, (n) => `و${plural(n, 'كلمة أخرى', 'كلمات أخرى', 'كلمة أخرى', 'كلمتين أخريين')}`)} في مصاحف الروايات` : 'لا يختلف رسم كلماتها في مصاحف الروايات السبع'));
    }
    out.push(line('الوقف والابتداء', waqfLamha(s, a, W, wq)));
    return LIST(out);
  },
  async fasr(s, a) {
    const [d, gh, ir, athar] = await Promise.all([fasrData(s), gharibOf(s), getJSON(`${ROOT}data/irab/${s}.json`), getJSON(`${site.fasr.home}data/athar/${s}/${a}.json`)]);
    const ids = d?.ayat?.[a - 1] || [], g = ids.filter((id) => gh?.w?.[id]?.length);
    const out = [];
    if (g.length) { const x = gh.w[g[0]][0]; out.push(line('الغريب', `<span class="q">${esc(d.words[g[0]]?.t)}</span>: ${esc(short(x[3], 110))}${g.length > 1 ? ` <span class="muted">ومعاني ${plural(g.length - 1, 'كلمة أخرى', 'كلمات أخرى', 'كلمة أخرى', 'كلمتين أخريين')}</span>` : ''}`)); }
    const t = ir?.a?.[a]?.[0];
    if (t) out.push(line('الإعراب', esc(short(t, 120))));
    const n = athar ? athar.sections.reduce((m, x) => m + x.items.length, 0) : 0;
    if (n) out.push(line('التفسير بالمأثور', `${n === 1 ? 'أثر واحد' : plural(n, 'أثر', 'آثار', 'أثرًا', 'أثران')} عن السلف في تفسيرها`));
    return LIST(out);
  },
  async maknaz(s, a) {
    const d = await getJSON(`${site.maknaz.home}data/khilaf/${s}.json`);
    const spans = (d?.spans || []).filter((sp) => sp.keys.some((k) => k.startsWith(`${s}:${a}:`)));
    if (!spans.length) return '';
    return LIST([line('القراءات', `${spans.length === 1 ? 'موضع خلاف واحد' : plural(spans.length, 'موضع خلاف', 'مواضع خلاف', 'موضع خلاف', 'موضعا خلاف')}، ${spans.length === 1 ? 'هو' : 'منها'}: ${spans[0].wujuh.map((w) => `<span class="q">${esc(w.text)}</span>`).join(' / ')}`)]);
  },
  async afnan(s, a) {
    const d = await getJSON(`${site.afnan.home}data/a/${s}.json`);
    const list = d?.ayat?.[a] || [];
    if (!list.length) return '';
    const by = new Map(); for (const e of list) by.set(e.k, [...(by.get(e.k) || []), e.title]);
    return LIST([...by].slice(0, 4).map(([k, ts]) => line(esc(k), esc(short(ts[0], 90)) + (ts.length > 1 ? ` <span class="muted">و${plural(ts.length - 1, 'مدخل آخر', 'مداخل أخرى', 'مدخلًا آخر', 'مدخلان آخران')}</span>` : ''))));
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
  const [d, gh, kh, mq] = await Promise.all([fasrData(s), gharibOf(s), getJSON(`${site.maknaz.home}data/khilaf/${s}.json`), p ? marqumWords(p).catch(() => null) : null]);
  const w = d?.words?.[key] || {};
  const out = [];
  const morph = [w.root && `الجذر: ${esc(w.root)}`, w.lemma && `الأصل: ${esc(w.lemma)}`, w.wazn && `الوزن: ${esc(w.wazn)}`, w.sarf && esc(w.sarf)].filter(Boolean);
  const g = gh?.w?.[key] || [];
  if (morph.length || g.length) out.push(`<section style="--c:${site.fasr.color}"><h4>فسر</h4>${morph.length ? `<p>${morph.join(' · ')}</p>` : ''}${g.map((x) => `<p>${naql(x)}</p>`).join('')}<a class="more" href="${site.fasr.home}كلمة/${key}/">الكلمة في فسر ←</a></section>`);
  const sp = (kh?.spans || []).filter((x) => x.keys.includes(key));
  if (sp.length) out.push(`<section style="--c:${site.maknaz.color}"><h4>مكنز</h4><p>${sp.map((x) => x.wujuh.map((v) => `<span class="q">${esc(v.text)}</span>`).join(' / ')).join('، ')}</p><a class="more" href="${site.maknaz.home}#w/${key}">الخلاف فيها في مكنز ←</a></section>`);
  const mw = mq?.find((x) => x.key === key);
  if (mw?.diff.length) out.push(`<section style="--c:${site.marqum.color}"><h4>مرقوم</h4><p>يختلف رسمها: ${mw.diff.map(([r, t]) => `${esc(r)} <span class="q">${esc(t)}</span>`).join('، ')}</p></section>`);
  return { t: w.t || '', html: out.join('') || '<p class="muted">لا بيانات لهذه الكلمة في الأقسام بعد.</p>' };
}

// معلومة مختصرة عن الكلمة، تظهر عند المرور بالمؤشر (public/mushaf-tap.js).
// في مصحف مثابة (sec = 'hub') تجمع الأقسام كلها: غريب فسر وجذرها، وخلاف مكنز، واختلاف رسمها في مرقوم.
// وفي مصحف كل قسم ما يخص القسم وحده؛ وفي أفنان لا معلومة على مستوى الكلمة فلا تظهر.
export async function wordBrief(key, sec = 'hub', p = 0) {
  const s = +key.split(':')[0];
  const want = (id) => sec === 'hub' || sec === id;
  if (!['hub', 'fasr', 'maknaz', 'marqum'].includes(sec)) return '';
  const [d, gh, kh, mq] = await Promise.all([
    fasrData(s), want('fasr') ? gharibOf(s) : null,
    want('maknaz') ? getJSON(`${site.maknaz.home}data/khilaf/${s}.json`) : null,
    want('marqum') && p ? marqumWords(p).catch(() => null) : null]);
  const w = d?.words?.[key];
  if (!w) return '';
  const rows = [];
  const tag = (id) => (sec === 'hub' ? `<span class="mt-tg" style="--c:${site[id].color}">${site[id].name}</span> ` : '');
  if (want('fasr')) {
    const g = gh?.w?.[key]?.[0];
    const t = g ? `${esc(short(g[3], 140))} <span class="muted">(${esc(g[0])})</span>` : w.sarf ? `<span class="muted">${esc(w.sarf)}</span>` : '';
    if (t || w.root) rows.push(`${tag('fasr')}${w.root ? `<span class="muted">${esc(w.root)}</span>${t ? ' · ' : ''}` : ''}${t}`);
  }
  if (want('maknaz')) {
    const sp = (kh?.spans || []).filter((x) => x.keys.includes(key));
    const wj = sp.flatMap((x) => x.wujuh.map((v) => v.text));
    if (wj.length) rows.push(`${tag('maknaz')}${wj.length > 1 ? 'فيها خلاف: ' : ''}${wj.slice(0, 4).map((t) => `<span class="q">${esc(t)}</span>`).join(' / ')}${wj.length > 4 ? ' …' : ''}`);
    else if (sec === 'maknaz') rows.push('<span class="muted">لا خلاف فيها في المدخل بعد</span>');
  }
  if (want('marqum')) {
    const mw = mq?.find((x) => x.key === key);
    if (mw?.diff.length) rows.push(`${tag('marqum')}يختلف رسمها: ${mw.diff.slice(0, 4).map(([r, t]) => `${esc(r)} <span class="q">${esc(t)}</span>`).join('، ')}`);
    else if (sec === 'marqum' && mq) rows.push('<span class="muted">رسمها واحد في مصاحف الروايات</span>');
  }
  if (!rows.length) return '';
  return `<b class="q">${esc(w.t)}</b>${rows.map((r) => `<br>${r}`).join('')}`;
}
