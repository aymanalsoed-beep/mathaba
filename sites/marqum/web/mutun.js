/* مرقوم · المتون وشروحها
   #            فهرس المتون بطاقات مقسومة بحسب العلم
   #<id>        المتن: أبوابه بطاقات
   #<id>/s<i>   باب بأبياته وشروحها، مبتدئًا بأول بيت منه
   #<id>/v<n>   البيت n في بابه
   البيانات من data/mutun/ (يولّدها scripts/build_mutun.py)، والشروح لكل باب في data/mutun/<id>/s<i>.json.
   طريقة العرض نفسها في مكنز (sites/maknaz/web/mutun.js)، ومفاتيح الاختيار المحفوظ مشتركة بينهما. */
'use strict';
const esc = s => String(s ?? '').replace(/[&<>"]/g, c => ({'&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;'}[c]));
const ar = n => Number(n).toLocaleString('ar-EG', {useGrouping: false});
const J = u => fetch(u).then(r => { if (!r.ok) throw new Error(u); return r.json(); });
const $ = s => document.querySelector(s);
const load = k => { try { return JSON.parse(localStorage.getItem(k) || '{}') || {}; } catch { return {}; } };
const save = (k, v) => { try { localStorage.setItem(k, JSON.stringify(v)); } catch {} };
const st = {shown: load('mutun.shown'), cmp: load('mutun.cmp'), one: load('mutun.one'), view: (() => { try { return localStorage.getItem('mutun.view'); } catch { return null; } })() || 'a'};
const FANN = [['رسم', 'متون الرسم'], ['ضبط', 'متون الضبط'], ['عدّ', 'متون عدّ الآي']];
const VIEWS = [
  {k: 'a', t: 'قائمة بجانب البيت', d: 'بجانب كل بيت أسماء شروحه، واضغط اسمًا لتقرأ شرحه، وافتح أكثر من شرح لتتجاور'},
  {k: 'b', t: 'خط زمني', d: 'تحت كل بيت شروحه على خط الزمن، الأقدم وفاة فالأقدم'},
  {k: 'c', t: 'قارن بين الشروح', d: 'اختر شرحين أو ثلاثة أو الكل لتتجاور تحت كل بيت'},
  {k: 'd', t: 'اقرأ بشرح واحد', d: 'الباب متصلًا بشرح واحد تختاره'},
  ...(window.mathabaJami ? [{k: 'e', t: 'الجامع', d: 'كلام الشراح كلهم على البيت في موضع واحد، مرتبًا على مطالبه، واضغط لفظًا من البيت لتقرأ ما قالوه فيه'}] : []),
];
const who = s => `${esc(s.author)}${s.death ? ` (ت ${ar(s.death)}هـ)` : ''}`;
const para = t => esc(t).split('\n').map(p => `<p>${p.replace(/﴿([^﴾]*)﴾/g, '<span class="ay">﴿$1﴾</span>')}</p>`).join('');
const first = t => { const l = t.split('\n')[0]; return l.length > 90 ? l.slice(0, 90) + '…' : l; };
const range = (f, t, one, many) => f === t ? `${one} ${ar(f)}` : `${many} ${ar(f)}–${ar(t)}`;
const hz = id => `../تعاهد/#متون/mq-${encodeURIComponent(id)}`;
let IDX = [];
const MAT = {};

function renderIndex() {
  document.title = 'مرقوم · المتون';
  const groups = FANN.map(([f, t]) => [f, t, IDX.filter(m => m.fann === f)]).filter(g => g[2].length);
  let h = `<header class="mt-hero"><h1 class="mt-h">المتون وشروحها</h1>
    <p class="by">متون رسم المصحف وضبطه وعدّ آيه، وكل بيت مربوط بشروحه، منقولة بلفظها ومعزوّة إلى مواضعها من المطبوع.</p></header>
    <nav class="mt-jump">${groups.map(([f, t, ms]) => `<a href="#" data-j="${esc(f)}">${t} <small>${ar(ms.length)}</small></a>`).join('')}</nav>`;
  for (const [f, t, ms] of groups) {
    h += `<section class="mt-grp" id="mt-${esc(f)}"><h2 class="mt-sci">${t}<small>${ar(ms.length)} ${ms.length > 2 ? 'متون' : ms.length === 2 ? 'متنان' : 'متن'}</small></h2><div class="mt-cards">`;
    for (const m of ms) h += `<article class="mt-ent"><a class="mt-ent-a" href="#${m.id}"><b>${esc(m.title)}</b><span class="by">${esc(m.nazim)}</span></a>
      <div class="mt-stats"><span><b>${ar(m.count)}</b> بيتًا</span>${m.shuruh.length ? `<span><b>${ar(m.shuruh.length)}</b> ${m.shuruh.length > 1 ? 'شروح' : 'شرح'}</span>` : '<span>لم يُدخل له شرح بعد</span>'}</div>
      ${m.shuruh.length ? `<div class="by mt-shn">${m.shuruh.map(esc).join('، ')}</div>` : ''}
      <div class="mt-acts"><a class="hz" href="#${m.id}">اقرأ المتن</a><a class="hz o" href="${hz(m.id)}">احفظه في تعاهد</a></div></article>`;
    h += '</div></section>';
  }
  $('#mutun').innerHTML = h;
  $('#mutun').querySelectorAll('[data-j]').forEach(a => a.onclick = e => { e.preventDefault(); document.getElementById(`mt-${a.dataset.j}`)?.scrollIntoView({behavior: 'smooth', block: 'start'}); });
  scrollTo(0, 0);
}

function crumb(m, sec) {
  return `<div class="mt-crumb"><a href="#">المتون</a><span>·</span><span>${esc(FANN.find(f => f[0] === m.fann)?.[1] || '')}</span>${sec ? `<span>·</span><a href="#${m.id}">${esc(m.title)}</a>` : ''}</div>`;
}

function renderAbwab(m) {
  document.title = `مرقوم · ${m.title}`;
  const info = Object.entries(m.meta).filter(([k]) => k !== 'الناظم').map(([k, v]) => `<dt>${esc(k)}</dt><dd>${esc(v)}</dd>`).join('');
  const shs = m.shuruh.map(s => `<li><b>${esc(s.book)}</b>، ${who(s)}${s.edition ? `. <span class="by">${esc(s.edition)}</span>` : ''}</li>`).join('');
  $('#mutun').innerHTML = crumb(m) + `<h1 class="mt-h">${esc(m.title)}</h1><p class="by">${esc(m.meta['الناظم'] || '')}</p>
    <p><a class="hz" href="${hz(m.id)}">احفظ هذا المتن في تعاهد</a></p>
    ${shs ? `<details class="mt-cat"><summary>الشروح المدخلة (${ar(m.shuruh.length)})، مرتبة بوفاة أصحابها</summary><ol>${shs}</ol></details>` : ''}
    ${info ? `<details class="mt-cat"><summary>عن نص المتن</summary><dl class="info">${info}</dl></details>` : ''}
    <h2 class="mt-sci">الأبواب<small>${ar(m.secs.length)} بابًا</small></h2>
    <div class="mt-abwab">${m.secs.map((s, i) => { const f = s.v[0][0], t = s.v[s.v.length - 1][0];
      return `<a class="mt-bab" href="#${m.id}/s${i}"><span class="mt-bab-i">${ar(i + 1)}</span><b>${esc(s.t)}</b><span class="by">${range(f, t, 'البيت', 'الأبيات')}</span></a>`; }).join('')}</div>`;
  scrollTo(0, 0);
}

async function renderBab(m, si, at) {
  const sec = m.secs[si], id = m.id;
  document.title = `مرقوم · ${sec.t} · ${m.title}`;
  const src = Object.fromEntries(m.shuruh.map(s => [s.id, s]));
  const segs0 = sec.n ? await J(`data/mutun/${id}/s${si}.json`).catch(() => []) : [];
  const byDeath = m.shuruh;  // مرتبة بالوفاة من البناء
  const lo0 = sec.v[0][0], hi0 = sec.v[sec.v.length - 1][0];
  const nav = `<nav class="mt-pn">${si > 0 ? `<a class="hz" href="#${id}/s${si - 1}">→ ${esc(m.secs[si - 1].t)}</a>` : '<span></span>'}<a class="hz" href="#${id}">كل الأبواب</a>${m.secs[si + 1] ? `<a class="hz" href="#${id}/s${si + 1}">${esc(m.secs[si + 1].t)} ←</a>` : '<span></span>'}</nav>`;
  let h = crumb(m, sec) + `<h1 class="mt-h mt-h-bab">${esc(sec.t)}</h1><p class="by">${esc(m.title)} · ${range(lo0, hi0, 'البيت', 'الأبيات')}</p>`;
  const vrow = ([n, a, b]) => `<div class="mt-v${at === n && n !== lo0 ? ' on' : ''}" id="mv${n}"><a class="mt-n" href="#${id}/v${n}">${ar(n)}</a><div class="mt-b"><span>${esc(a)}</span><span>${esc(b)}</span></div></div>`;
  if (!byDeath.length) {
    $('#mutun').innerHTML = h + `<div class="mt-verses">${sec.v.map(vrow).join('')}</div>` + nav;
    return after(at, lo0);
  }
  const view = VIEWS.some(v => v.k === st.view) ? st.view : 'a';
  const shown = new Set(st.shown[id] || byDeath.map(s => s.id));
  const cmp = (st.cmp[id] || byDeath.slice(0, 2).map(s => s.id)).filter(x => src[x]);
  const one = src[st.one[id]] ? st.one[id] : byDeath[0].id;
  const vis = view === 'c' ? new Set(cmp) : view === 'd' ? new Set([one]) : shown;
  const order = byDeath.filter(s => vis.has(s.id));
  const rank = Object.fromEntries(order.map((s, i) => [s.id, i]));

  h += `<div class="mt-views" role="tablist" aria-label="طريقة عرض الشروح">${VIEWS.map(v =>
    `<button type="button" role="tab" aria-selected="${v.k === view}" data-view="${v.k}" title="${v.d}">${v.t}</button>`).join('')}</div>`;
  if ('abe'.includes(view)) h += `<div class="mt-shs"><span>الشروح الظاهرة:</span>${byDeath.map(s =>
    `<label class="chip"><input type="checkbox" data-s="${s.id}"${shown.has(s.id) ? ' checked' : ''}> ${esc(s.short)}</label>`).join('')}</div>`;
  if (view === 'c') h += `<div class="mt-bar"><span>قارن بين:</span>${byDeath.map(s =>
    `<label class="chip"><input type="checkbox" data-c="${s.id}"${cmp.includes(s.id) ? ' checked' : ''}> ${esc(s.short)} <small>${s.death ? `ت ${ar(s.death)}` : ''}</small></label>`).join('')}
    <span class="mt-cmp-q"><button type="button" class="hz" data-cq="2">أول شرحين</button><button type="button" class="hz" data-cq="3">ثلاثة</button><button type="button" class="hz" data-cq="all">الكل</button></span></div>`;
  if (view === 'd') h += `<div class="mt-bar"><label>اقرأ الباب بشرح: <select data-one>${byDeath.map(s =>
    `<option value="${s.id}"${s.id === one ? ' selected' : ''}>${esc(s.short)}${s.death ? ` (ت ${ar(s.death)}هـ)` : ''}</option>`).join('')}</select></label></div>`;

  // الأبيات كتلًا: لا تنقطع الكتلة وسط مقطع شرح يعم أكثر من بيت
  const segs = segs0.filter(g => vis.has(g.s));
  const blocks = [];
  let cur = null;
  for (const v of sec.v) {
    if (!cur) blocks.push(cur = []);
    cur.push(v);
    if (!segs.some(g => g.f <= v[0] && g.t > v[0])) cur = null;
  }
  const groupBySrc = gs => order.map(s => [s, gs.filter(g => g.s === s.id)]).filter(([, x]) => x.length);
  if (view === 'e') mathabaJami.clear();
  const body = blocks.map((b, k) => {
    const lo = b[0][0], hi = b[b.length - 1][0];
    const gs = segs.filter(g => g.t >= lo && g.t <= hi).sort((x, y) => rank[x.s] - rank[y.s] || x.f - y.f);
    const per = groupBySrc(gs), verses = b.map(vrow).join('');
    const label = g => (g.f !== lo || g.t !== hi) ? `<div class="mt-onb">${range(g.f, g.t, 'على البيت', 'على الأبيات')}</div>` : '';
    const txt = list => list.map(g => label(g) + (g.bayan ? `<div class="bayan"><b>بيان مرقوم:</b> ${esc(g.bayan)}</div>` : '') + para(g.x)
      + (g.note ? `<div class="note">${esc(g.note)}</div>` : '') + (g.pg ? `<div class="mt-pg">${esc(src[g.s].short)}، ${esc(g.pg)}</div>` : '')).join('');
    if (view === 'e') return mathabaJami.block({rasm: m.fann !== 'عدّ', open: b.some(v => v[0] === (at || lo0)),
      verses: b.map(([n, s, a]) => ({n, s, a, href: `#${id}/v${n}`, on: at === n && n !== lo0})),
      items: per.map(([s, x]) => ({id: s.id, short: s.short, who: who(s), html: () => txt(x), segs: x.map(g => ({f: g.f, t: g.t, x: g.x, pg: g.pg || ''}))}))});
    if (view === 'a') return `<div class="mt-blk mt-va"><div>${verses}</div><aside class="mt-list" aria-label="الشروح">${
        per.length ? per.map(([s]) => `<button type="button" data-blk="${k}" data-s="${s.id}"><b>${esc(s.short)}</b><small>${s.death ? `ت ${ar(s.death)}هـ` : ''}</small></button>`).join('') : '<span class="by">لا شرح هنا</span>'}</aside></div>
      <div class="mt-open" id="mo${k}">${per.map(([s, x]) => `<section class="mt-col" data-s="${s.id}" hidden><h4>${esc(s.short)} <small>${who(s)}</small></h4>${txt(x)}</section>`).join('')}</div>`;
    if (view === 'b') return `<div class="mt-blk">${verses}</div>${per.length ? `<ol class="mt-tl">${per.map(([s, x]) =>
        `<li><details${per.length === 1 ? ' open' : ''}><summary><span class="mt-yr">${s.death ? `ت ${ar(s.death)}هـ` : '—'}</span><b>${esc(s.short)}</b><span class="mt-pv">${esc(first(x[0].x))}</span></summary>${txt(x)}</details></li>`).join('')}</ol>` : ''}`;
    if (view === 'c') return `<div class="mt-blk">${verses}</div>${per.length ? `<div class="mt-cols">${per.map(([s, x]) =>
        `<section class="mt-col"><h4>${esc(s.short)} <small>${s.death ? `ت ${ar(s.death)}هـ` : ''}</small></h4>${txt(x)}</section>`).join('')}</div>` : ''}`;
    return `<div class="mt-blk">${verses}</div>${per.length ? `<div class="mt-read">${txt(per[0][1])}</div>` : ''}`;
  }).join('');
  $('#mutun').innerHTML = h + `<div class="mt-verses mt-view-${view}">${body}</div>` + nav;

  const re = () => renderBab(m, si, at), R = $('#mutun');
  if (view === 'e') mathabaJami.bind(R);
  R.querySelectorAll('[data-view]').forEach(bt => bt.onclick = () => { st.view = bt.dataset.view; try { localStorage.setItem('mutun.view', st.view); } catch {} re(); });
  R.querySelectorAll('.mt-shs input').forEach(c => c.onchange = () => { st.shown[id] = [...R.querySelectorAll('.mt-shs input:checked')].map(x => x.dataset.s); save('mutun.shown', st.shown); re(); });
  R.querySelectorAll('[data-c]').forEach(c => c.onchange = () => { st.cmp[id] = [...R.querySelectorAll('[data-c]:checked')].map(x => x.dataset.c); save('mutun.cmp', st.cmp); re(); });
  R.querySelectorAll('[data-cq]').forEach(bt => bt.onclick = () => { const q = bt.dataset.cq; st.cmp[id] = (q === 'all' ? byDeath : byDeath.slice(0, +q)).map(s => s.id); save('mutun.cmp', st.cmp); re(); });
  const sel = R.querySelector('[data-one]');
  if (sel) sel.onchange = () => { st.one[id] = sel.value; save('mutun.one', st.one); re(); };
  R.querySelectorAll('.mt-list button').forEach(bt => bt.onclick = () => {  // كل اسم يفتح شرحه أو يطويه، وما فُتح منها يتجاور
    const box = document.getElementById(`mo${bt.dataset.blk}`), col = box.querySelector(`.mt-col[data-s="${bt.dataset.s}"]`);
    col.hidden = !col.hidden; bt.classList.toggle('on', !col.hidden);
    box.style.setProperty('--n', Math.min(3, box.querySelectorAll('.mt-col:not([hidden])').length) || 1);
  });
  after(at, lo0);
}

function after(at, lo) {
  if (at && at !== lo) document.getElementById(`mv${at}`)?.scrollIntoView({block: 'start'});
  else scrollTo(0, 0);  // أول الباب: أعلى الصفحة
}

async function route() {
  const [id, p] = decodeURIComponent(location.hash.slice(1)).split('/');
  try {
    if (!id) return renderIndex();
    const m = MAT[id] ||= await J(`data/mutun/${id}.json`);
    if (!p) return renderAbwab(m);
    let si = -1, at;
    if (p[0] === 's') si = +p.slice(1);
    else if (p[0] === 'v') { at = +p.slice(1); si = m.secs.findIndex(s => s.v.some(v => v[0] === at)); }
    if (!m.secs[si]) return renderAbwab(m);
    await renderBab(m, si, at);
  } catch (e) { $('#mutun').innerHTML = '<p>تعذّر تحميل المتن.</p>'; }
}

drawLogo(); initTheme();
J('data/mutun/index.json').then(d => { IDX = d; route(); });
addEventListener('hashchange', route);
