// الضغط على المصحف في مثابة وأقسامها: يحمّله الإطار المشترك (mushaf-shell.js) على كل مصحف.
// - إعداد «الضغطة» لكل قسم: على الآية كاملة أو على الكلمة (mathaba-tap-<القسم>: a أو w).
//   الأصل: الكلمة في مرقوم ومكنز، والآية في مثابة وفسر وأفنان.
// - الضغط على الآية: في مثابة لوح الآية (AyahPanel) بما في الأقسام كلها عنها، وفي الأقسام لوحة فيها
//   صفحة الآية من القسم نفسه بكل ما فيه في فسر وأفنان، وفي غيرهما صفحتها من مثابة على لوح القسم وحده
//   (/2/255/?embed=maknaz)، ومنها رابط إلى ما في الأقسام كلها.
// - الضغط على الكلمة: في مرقوم ومكنز وفسر ما يعرضه القسم نفسه، وفي مثابة وأفنان بطاقة الكلمة من الأقسام كلها.
// - تحديد عدة آيات (تضغط الأولى ثم الأخيرة) لنسخها أو مشاركتها.
// - معلومة مختصرة عن الكلمة عند المرور بالمؤشر (mathaba-hover، تعمل ما لم تكن 0).
// - في مثابة مع «لوّن»: الضغط على كلمة ملوّنة يفتح لوح قسمها مباشرة.
/* global S, toks, META */
const C = window.MSHELL || {};
const ROOT = (C.root || '/').replace(/\/?$/, '/');
const D = document;
const dec = (x) => { try { return decodeURIComponent(x); } catch { return x; } };
const SEC = C.ext || (dec(C.base || '').includes('/فسر/') ? 'fasr' : dec(C.base || '').includes('/أفنان/') ? 'afnan' : 'hub');
const NAME = { hub: 'مثابة', fasr: 'فسر', afnan: 'أفنان', marqum: 'مرقوم', maknaz: 'مكنز' }[SEC];
const DEF = { hub: 'a', fasr: 'a', afnan: 'a', marqum: 'w', maknaz: 'w' };
const KEY = `mathaba-tap-${SEC}`;
const mode = () => (localStorage.getItem(KEY) === 'w' || localStorage.getItem(KEY) === 'a' ? localStorage.getItem(KEY) : DEF[SEC]);
const AR = (n) => String(n).replace(/\d/g, (d) => '٠١٢٣٤٥٦٧٨٩'[+d]);
let L = null; // وحدة الألواح (mushaf-lenses.js) تُحمَّل عند أول حاجة
const lenses = () => (L ??= import(`${ROOT}mushaf-lenses.js`));
let FX = null; // فهرس السور (أسماؤها وعدد آياتها)
const fihris = () => (FX ??= fetch(`${ROOT}fihris.json`).then((r) => r.json()).catch(() => null));
let FIRST = null; // أول كلمة في كل صفحة، تتبعها اللوحة العمود
const pageFirst = () => (FIRST ??= fetch(`${ROOT}data/page-first.json`).then((r) => r.json()).catch(() => []));

// ---------- كلمات كل مصحف: الكلمة ← {s, a, w, p} ----------
const marqumKI = () => META?.count_systems?.findIndex((c) => c.id === 6) ?? -1;
const fasrWord = (e) => dec(e.getAttribute('href') || '').match(/(\d+:\d+:\d+)\/?$/)?.[1] || null;
const A = {
  hub: {
    el: (t) => t.closest('.frame [data-a], .flow [data-a], .notes [data-a]'),
    info: (e) => { const [s, a] = e.dataset.a.split(':').map(Number); return { s, a, w: e.dataset.w || null, p: +e.dataset.p }; },
    ayah: (s, a) => D.querySelectorAll(`.frame [data-a="${s}:${a}"], .flow [data-a="${s}:${a}"], .notes [data-a="${s}:${a}"]`),
    word: (e) => e.dataset.w || null,
  },
  fasr: {
    el: (t) => t.closest('.frame :is(a.w, .mk)'),
    info: (e) => { const [s, a] = e.dataset.a.split(':').map(Number); return { s, a, w: fasrWord(e), p: +e.closest('[data-p]')?.dataset.p }; },
    ayah: (s, a) => D.querySelectorAll(`.frame [data-a="${s}:${a}"]`),
    word: fasrWord,
  },
  afnan: {
    el: (t) => t.closest('.pf .w'),
    info: (e) => { const [s, a] = e.dataset.a.split(':').map(Number); return { s, a, w: e.dataset.w || null, p: +e.closest('[data-p]')?.dataset.p }; },
    ayah: (s, a) => D.querySelectorAll(`.pf .w[data-a="${s}:${a}"]`),
    word: (e) => e.dataset.w || null,
  },
  maknaz: {
    el: (t) => (typeof S === 'undefined' || S.view === 'mushaf') && t.closest('.w[data-k]'),
    info: (e) => { const k = e.dataset.k, [s, a] = k.split(':').map(Number); return { s, a, w: k, p: +e.closest('[data-p]')?.dataset.p }; },
    ayah: (s, a) => D.querySelectorAll(`.w[data-k^="${s}:${a}:"]`),
    word: (e) => e.dataset.k,
  },
  marqum: {
    el: (t) => t.closest('#spread .w[data-i]'),
    info: (e) => {
      const w = typeof toks !== 'undefined' && toks.get(+e.dataset.i), KI = marqumKI();
      if (!w || w.bas || KI < 0 || w.a?.[KI] == null) return null;
      return { s: w.s, a: w.a[KI], w: null, p: typeof S !== 'undefined' ? S.page : 0 };
    },
    ayah: (s, a) => { const KI = marqumKI(); return [...D.querySelectorAll('#spread .w[data-i]')].filter((e) => { const w = toks.get(+e.dataset.i); return w && !w.bas && w.s === s && w.a?.[KI] === a; }); },
    word: () => null,
  },
}[SEC];
if (!A) throw new Error('mushaf-tap: قسم غير معروف');


// ---------- الأدوات ----------
const ui = D.createElement('div');
ui.innerHTML = `
<div class="mt-menu" hidden role="menu" aria-label="الضغط على المصحف">
  <p class="mt-mh">الضغط في ${NAME}</p>
  <button type="button" role="menuitemradio" data-m="a">على الآية كاملة</button>
  <button type="button" role="menuitemradio" data-m="w">على الكلمة</button>
  <hr><button type="button" data-sel>تحديد آيات للنسخ والمشاركة</button>
  <label class="mt-hv"><input type="checkbox"> معلومة الكلمة عند المرور</label>
  <a href="${ROOT}إعدادات/#المصحف">كل الإعدادات</a>
</div>
<div class="mt-selbar" hidden role="toolbar" aria-label="الآيات المحددة">
  <span class="mt-st"></span>
  <button type="button" class="ms-btn" data-do="copy">نسخ</button>
  <button type="button" class="ms-btn" data-do="cite">نسخ بالعزو</button>
  <button type="button" class="ms-btn" data-do="share">مشاركة</button>
  <button type="button" class="mt-x" data-do="end" aria-label="إنهاء التحديد">✕</button>
</div>
<div class="mt-card" hidden role="dialog" aria-label="الكلمة">
  <div class="mt-ch"><b class="mt-ct"></b>${SEC === 'hub' ? '<button type="button" class="ms-btn" data-more>المزيد</button>' : ''}<button type="button" class="ms-btn" data-ayah>الآية كاملة</button><button type="button" class="mt-x" aria-label="إغلاق">✕</button></div>
  <div class="mt-cb"></div>
</div>
<div class="mt-tip" hidden></div>
${SEC === 'hub' ? '' : `<aside class="mt-sheet" aria-hidden="true" aria-label="لوحة الآية">
  <div class="mt-sh"><b></b><a target="_top">الآية في كل الأقسام</a><button type="button" class="mt-x" aria-label="إغلاق">✕</button></div>
  <iframe title="ما في ${NAME} عن الآية" loading="lazy"></iframe>
</aside>`}
<div class="mt-toast" hidden></div>`;
D.body.append(...ui.children);
const $ = (q) => D.querySelector(q);
const menu = $('.mt-menu'), selbar = $('.mt-selbar'), card = $('.mt-card'), tip = $('.mt-tip'), sheet = $('.mt-sheet'), toast = $('.mt-toast');
const say = (t) => { toast.textContent = t; toast.hidden = false; clearTimeout(say.t); say.t = setTimeout(() => (toast.hidden = true), 2200); };

// زر الضغطة في الشريط السفلي
const bar = $('.ms-bar');
const tbtn = D.createElement('button');
tbtn.type = 'button'; tbtn.className = 'ms-b mt-b'; tbtn.setAttribute('aria-haspopup', 'menu');
bar?.append(tbtn);
function label() {
  const m = sel ? 'تحديد' : mode() === 'w' ? 'كلمة' : 'آية';
  tbtn.textContent = m; tbtn.title = `الضغط على المصحف: ${m}`; tbtn.setAttribute('aria-label', tbtn.title);
  tbtn.setAttribute('aria-pressed', String(!!sel));
  menu.querySelectorAll('[data-m]').forEach((b) => b.setAttribute('aria-checked', String(b.dataset.m === mode())));
  menu.querySelector('.mt-hv input').checked = hoverOn();
}
tbtn.addEventListener('click', (e) => { e.stopPropagation(); if (sel) return endSel(); menu.hidden = !menu.hidden; if (!menu.hidden) { const r = mthBox(tbtn); menu.style.bottom = `${r.H - r.top + 8}px`; menu.style.left = `${Math.max(8, Math.min(r.left + r.width / 2 - 120, r.W - 248))}px`; } });
menu.addEventListener('click', (e) => {
  const m = e.target.closest('[data-m]');
  if (m) { localStorage.setItem(KEY, m.dataset.m); say(m.dataset.m === 'w' ? 'الضغط الآن على الكلمة' : 'الضغط الآن على الآية كاملة'); }
  if (e.target.closest('[data-sel]')) startSel();
  if (e.target.closest('[data-m], [data-sel], a')) menu.hidden = true;
  label();
});
menu.querySelector('.mt-hv input').addEventListener('change', (e) => { localStorage.setItem('mathaba-hover', e.target.checked ? '1' : '0'); });
D.addEventListener('click', (e) => {
  if (!menu.hidden && !e.target.closest('.mt-menu, .mt-b')) menu.hidden = true;
  if (!card.hidden && !e.target.closest('.mt-card')) closeCard();
});
addEventListener('keydown', (e) => { if (e.key !== 'Escape') return; menu.hidden = true; closeCard(); closeSheet(); if (sel) endSel(); });

// ---------- إبراز الآية ----------
const lit = (cls, s, a) => A.ayah(s, a).forEach((e) => e.classList.add(cls));
const unlit = (cls) => D.querySelectorAll(`.${cls}`).forEach((e) => e.classList.remove(cls));

// ---------- لوحة الآية في الأقسام ----------
let shown = null;
const OWN = {
  fasr: (s, a) => `${ROOT}فسر/آية/${s}/${a}/?embed=1`,
  afnan: (s, a) => `${ROOT}أفنان/سورة/${s}/?embed=1#a${a}`,
};
// صفحة القسم داخل اللوحة: بلا شريطَي يُمن ولا رأس القسم وتذييله، وروابطها تفتح في الصفحة الأم
function bare(f) {
  let d; try { d = f.contentDocument; } catch { return; }
  if (!d?.head || d.getElementById('mt-embed') || !/[?&]embed=1/.test(d.location.search)) return;
  const st = d.createElement('style'); st.id = 'mt-embed';
  st.textContent = '.ymn-top,.ymn-foot,body>.hdr,body>.ftr,.mth-bar,.crumbs,.sura>.mus,.sura~*{display:none!important}.sura{display:block!important}.pane-wrap{position:static!important;max-height:none!important}body{padding-top:0!important}main{padding-top:8px!important}';
  const bs = d.createElement('base'); bs.target = '_top';
  d.head.append(st, bs);
  // من أول المادة: صفحة أفنان تنزل إلى الآية في نصها، ونصها مخفي هنا
  const top = () => setTimeout(() => f.contentWindow?.scrollTo({ top: 0, behavior: 'instant' }), 60);
  if (SEC === 'afnan') top();
  // روابط الصفحة نفسها (#a5 و#s في أفنان) تبقى في اللوحة، ويتبعها عنوانها والآية المُبرزة
  d.addEventListener('click', (e) => { const a = e.target.closest?.('a[href^="#"]'); if (a) a.target = '_self'; }, true);
  if (SEC === 'afnan') f.contentWindow.addEventListener('hashchange', () => {
    const l = f.contentWindow.location, s = +(dec(l.pathname).match(/\/سورة\/(\d+)\//) || [])[1], a = +(l.hash.match(/^#a(\d+)$/) || [])[1];
    f.dataset.src = `${ROOT}أفنان/سورة/${s}/?embed=1${l.hash}`;
    top();
    if (s) a ? titleAyah({ s, a, p: shown?.p }) : titleSurah(s);
  });
}
// عنوان اللوحة ورابطها والآية المُبرزة في المصحف
async function titleAyah(h) {
  const sn = (await fihris())?.s?.[h.s - 1]?.[1] || '';
  unlit('mt-on'); lit('mt-on', h.s, h.a); shown = h;
  sheet.querySelector('b').textContent = `${sn ? `${sn} · ` : ''}الآية ${AR(h.a)}`;
  const l = sheet.querySelector('a'); l.href = `${ROOT}${h.s}/${h.a}/`; l.textContent = 'الآية في كل الأقسام';
}
async function titleSurah(s) {
  const sn = (await fihris())?.s?.[s - 1]?.[1] || AR(s);
  unlit('mt-on'); shown = null;
  sheet.querySelector('b').textContent = `سورة ${sn}`;
  const l = sheet.querySelector('a'); l.href = `${ROOT}${s}/1/`; l.textContent = 'السورة في كل الأقسام';
}
async function openAyah(h, lens) {
  if (SEC === 'hub') return window.mathabaPanel?.open(h.s, h.a, h.p, lens, h.w);
  await titleAyah(h);
  // في فسر وأفنان: صفحة الآية من القسم نفسه بكل ما فيه (فسر: /فسر/آية/s/a/، أفنان: سورة الآية عندها)،
  // وفي غيرهما أو عند طلب لوح قسم آخر: صفحة الآية من مثابة على ذلك اللوح وحده
  const mine = OWN[SEC] && (!lens || lens === SEC);
  const f = sheet.querySelector('iframe'), src = mine ? OWN[SEC](h.s, h.a) : `${ROOT}${h.s}/${h.a}/?embed=${lens || SEC}`;
  if (f.dataset.src !== src) { if (mine && (f.dataset.src || '').split('#')[0] !== src.split('#')[0]) f.style.visibility = 'hidden'; f.dataset.src = src; f.src = src; }
  sheet.classList.add('open'); sheet.setAttribute('aria-hidden', 'false'); D.body.classList.add('mt-sheet-open');
}
function closeSheet() {
  if (!sheet?.classList.contains('open')) return;
  sheet.classList.remove('open'); sheet.setAttribute('aria-hidden', 'true'); D.body.classList.remove('mt-sheet-open'); unlit('mt-on'); shown = null;
}
sheet?.querySelector('.mt-x').addEventListener('click', closeSheet);
sheet?.querySelector('iframe').addEventListener('load', (e) => { bare(e.target); e.target.style.visibility = ''; });

// ---------- بطاقة الكلمة (مثابة وأفنان) ----------
let cardFor = null;
function place(box, el) {
  if (matchMedia('(max-width: 640px)').matches) { box.classList.add('mt-bottom'); box.style.cssText = ''; return; }
  box.classList.remove('mt-bottom');
  const r = mthBox(el), w = Math.min(380, r.W - 16);
  box.style.width = `${w}px`;
  box.style.left = `${Math.max(8, Math.min(r.left + r.width / 2 - w / 2, r.W - w - 8))}px`;
  const below = r.bottom + 8, h = Math.min(box.offsetHeight || 260, r.H * 0.6);
  box.style.top = `${below + h < r.H - 70 ? below : Math.max(8, r.top - h - 8)}px`;
}
async function openCard(h, key) {
  cardFor = { ...h, key };
  unlit('mt-w'); h.el.classList.add('mt-w');
  card.querySelector('.mt-ct').textContent = '…';
  card.querySelector('.mt-cb').innerHTML = '<p class="ms-muted">…</p>';
  card.hidden = false; place(card, h.el);
  const { wordCard } = await lenses();
  const r = await wordCard(key, h.p);
  if (cardFor?.key !== key) return;
  card.querySelector('.mt-ct').textContent = r.t || key;
  card.querySelector('.mt-cb').innerHTML = r.html;
  place(card, h.el);
}
function closeCard() { if (card.hidden) return; card.hidden = true; cardFor = null; unlit('mt-w'); }
card.querySelector('.mt-x').addEventListener('click', closeCard);
card.querySelector('[data-ayah]').addEventListener('click', () => { const h = cardFor; closeCard(); if (h) openAyah(h); });
// في مثابة: «المزيد» يفتح لوحة المصحف على مستوى الكلمة بتبويباتها كلها
card.querySelector('[data-more]')?.addEventListener('click', () => { const h = cardFor; closeCard(); if (h) window.mathabaPanel?.open(h.s, h.a, h.p, null, h.key, 'word'); });

// ---------- تحديد الآيات ----------
let sel = null; // {from, to}: [s, a]
const cmp = (x, y) => x[0] - y[0] || x[1] - y[1];
function startSel() { closeCard(); closeSheet(); sel = { from: null, to: null }; selbar.hidden = false; paintSel(); label(); }
function endSel() { sel = null; selbar.hidden = true; unlit('mt-sel'); label(); }
async function range() {
  if (!sel?.from) return [];
  const fx = await fihris(), to = sel.to || sel.from, out = [];
  for (let [s, a] = sel.from; cmp([s, a], to) <= 0 && out.length < 300;) {
    out.push([s, a]);
    if (a < (fx?.s?.[s - 1]?.[2] || 0)) a++; else { s++; a = 1; if (s > 114) break; }
  }
  return out;
}
async function paintSel() {
  unlit('mt-sel');
  const list = await range(), fx = await fihris();
  list.forEach(([s, a]) => lit('mt-sel', s, a));
  const st = selbar.querySelector('.mt-st');
  selbar.querySelectorAll('[data-do]:not([data-do="end"])').forEach((b) => (b.disabled = !list.length));
  if (!list.length) { st.textContent = 'اضغط أول آية'; return; }
  const [s0, a0] = list[0], [s1, a1] = list[list.length - 1], n = (s) => fx?.s?.[s - 1]?.[1] || s;
  st.textContent = `${s0 === s1 ? `${n(s0)} ${AR(a0)}${a1 !== a0 ? `–${AR(a1)}` : ''}` : `${n(s0)} ${AR(a0)} – ${n(s1)} ${AR(a1)}`}${sel.to ? '' : '، ثم اضغط آخر آية'}`;
}
function pick(h) {
  const k = [h.s, h.a];
  if (!sel.from || sel.to) sel = { from: k, to: null };
  else sel.to = k;
  if (sel.to && cmp(sel.to, sel.from) < 0) sel = { from: sel.to, to: sel.from };
  paintSel();
}
async function selText(cite) {
  const list = await range(), fx = await fihris(), { ayahText } = await lenses();
  const texts = await Promise.all(list.map(([s, a]) => ayahText(s, a).then((t) => `${t} ﴿${AR(a)}﴾`)));
  let t = texts.join(' ');
  if (cite) {
    const [s0, a0] = list[0], [s1, a1] = list[list.length - 1], n = (s) => fx?.s?.[s - 1]?.[1] || s;
    const ref = s0 === s1 ? `${n(s0)}: ${AR(a0)}${a1 !== a0 ? `–${AR(a1)}` : ''}` : `${n(s0)}: ${AR(a0)} – ${n(s1)}: ${AR(a1)}`;
    t = `﴿${texts.join(' ')}﴾ [${ref}]`;
  }
  return { t, url: new URL(`${ROOT}${list[0][0]}/${list[0][1]}/`, location.href).href };
}
selbar.addEventListener('click', async (e) => {
  const b = e.target.closest('[data-do]'); if (!b) return;
  if (b.dataset.do === 'end') return endSel();
  const { t, url } = await selText(b.dataset.do !== 'copy');
  if (b.dataset.do === 'share' && navigator.share) { navigator.share({ text: t, url }).catch(() => {}); return; }
  try { await navigator.clipboard.writeText(b.dataset.do === 'share' ? `${t}\n${url}` : t); say('نُسخ'); } catch { say('تعذّر النسخ'); }
});

// ---------- الرجوع بالشعار إلى الآية (public/return.js) ----------
// تُحفظ آخر آية ضغطها القارئ ورابط صفحتها في هذا المصحف. متزامن: قد يكون الضغط رابطًا يغادر الصفحة (فسر)
let NAMES = null;
fihris().then((x) => { NAMES = x?.s; });
function keepReturn(h) {
  const u = location.pathname + (C.ext ? location.hash : '');
  try { localStorage.setItem('mth-return', JSON.stringify({ s: h.s, a: h.a, sn: NAMES?.[h.s - 1]?.[1] || '', p: h.p || 0, u: homeUrl(u, h.p), sec: SEC, t: Date.now() })); } catch {}
}
// واجهة المصحف (بلا رقم صفحة في رابطها) تفتح آخر موضع، فيُحفظ رابط صفحة الآية نفسها
const homeUrl = (u, p) => (p && window.mathabaShell && !/\d/.test(dec(u)) ? window.mathabaShell.pageUrl(p) : u);
// القادم بالشعار: تُبرز آيته حين تُرسم صفحتها
{
  const k = sessionStorage.getItem('mth-return-go');
  sessionStorage.removeItem('mth-return-go');
  if (k) {
    const [s, a] = k.split(':').map(Number), end = Date.now() + 10000;
    const t = setInterval(() => {
      const ws = [...A.ayah(s, a)].filter((e) => e.offsetParent);
      if (ws.length) {
        ws.forEach((w) => w.classList.add('mt-ret'));
        ws[0].scrollIntoView({ block: 'center' });
        setTimeout(() => unlit('mt-ret'), 4000);
      }
      if (ws.length || Date.now() > end) clearInterval(t);
    }, 200);
  }
}

// ---------- الضغط ----------
// روابط أفنان إلى المصحف: #2:255 يفتح علوم الآية، و#s2 علوم السورة (على الجوال الآية وحدها، فلا تحجب اللوحة المصحف بلا طلب)
if (SEC === 'afnan') setTimeout(() => {
  const h = dec(location.hash.slice(1)), p = window.mathabaShell?.page?.() || 0;
  if (/^\d+:\d+$/.test(h)) { const [s, a] = h.split(':').map(Number); openAyah({ s, a, w: null, p }); }
  else if (/^s\d+$/.test(h) && matchMedia('(min-width: 641px)').matches) openSurah(+h.slice(1), p);
}, 0);
const stop = (e) => { e.preventDefault(); e.stopPropagation(); e.stopImmediatePropagation(); };
// ضغط إطار السورة (اسمها في رأسها) في المصحف: علوم تلك السورة. في مثابة مستوى «علوم السورة» في لوح الآية،
// وفي الأقسام لوحة فيها صفحة السورة من مثابة على ذلك المستوى (?embed=surah)، إلا أفنان فصفحة السورة منه لأنها أوفى.
async function openSurah(s, p) {
  if (SEC === 'hub') return window.mathabaPanel?.open(s, 1, p, null, null, 'surah');
  await titleSurah(s);
  const f = sheet.querySelector('iframe'), src = SEC === 'afnan' ? `${ROOT}أفنان/سورة/${s}/?embed=1#s` : `${ROOT}${s}/1/?embed=surah`;
  if (f.dataset.src !== src) { f.dataset.src = src; f.src = src; }
  sheet.classList.add('open'); sheet.setAttribute('aria-hidden', 'false'); D.body.classList.add('mt-sheet-open');
}
addEventListener('click', async (e) => {
  if (e.button || e.metaKey || e.ctrlKey || e.target.closest('.mt-card, .mt-menu, .mt-selbar, .mt-sheet')) return;
  const ban = !sel && e.target.closest?.('.ln.hdr, .ln.sh');
  if (ban) {
    const s = +(ban.querySelector('.nm')?.textContent.match(/\d+/) || [])[0];
    if (s >= 1 && s <= 114) { stop(e); closeCard(); openSurah(s, +ban.closest('[data-p]')?.dataset.p || 0); return; }
  }
  const el = A.el(e.target);
  if (!el) return;
  const h = A.info(el);
  if (!h) return;
  h.el = el;
  if (sel) { stop(e); pick(h); return; }
  keepReturn(h);
  // مثابة مع «لوّن»: الكلمة الملوّنة تفتح لوح قسمها
  const color = SEC === 'hub' && el.classList.contains('hl') && localStorage.getItem('mathaba-color');
  if (color) { stop(e); closeCard(); openAyah(h, color); return; }
  if (mode() === 'a') {
    if (SEC === 'hub') { closeCard(); return; } // لوح الآية في مثابة يتولاها
    stop(e); closeCard(); openAyah(h); return;
  }
  // على الكلمة: ما يعرضه القسم نفسه في مرقوم ومكنز وفسر
  if (SEC !== 'hub' && SEC !== 'afnan' && (h.w || SEC !== 'fasr')) { closeSheet(); return; }
  stop(e);
  if (h.w) openCard(h, h.w); else openAyah(h);
}, true);

// ---------- معلومة الكلمة عند المرور ----------
const hoverOn = () => localStorage.getItem('mathaba-hover') !== '0';
const FINE = matchMedia('(hover: hover) and (pointer: fine)');
let hvEl = null, hvT = 0;
D.addEventListener('mouseover', (e) => {
  if (!FINE.matches || !hoverOn() || sel) return;
  const el = A.el(e.target);
  if (el === hvEl) return;
  hvEl = el; clearTimeout(hvT); tip.hidden = true;
  if (!el || !card.hidden) return;
  hvT = setTimeout(async () => {
    const h = A.info(el); if (!h) return; h.el = el;
    const key = h.w; if (!key || hvEl !== el) return;
    const html = await (await lenses()).wordBrief(key, SEC, h.p); // في مثابة الأقسام كلها، وفي القسم ما يخصه
    if (!html || hvEl !== el) return;
    tip.innerHTML = html; tip.hidden = false;
    const r = mthBox(el), w = Math.min(320, r.W - 16);
    tip.style.width = `${w}px`;
    tip.style.left = `${Math.max(8, Math.min(r.left + r.width / 2 - w / 2, r.W - w - 8))}px`;
    tip.style.top = `${r.top - tip.offsetHeight - 8 > 8 ? r.top - tip.offsetHeight - 8 : r.bottom + 8}px`;
  }, 450);
});
addEventListener('scroll', () => { tip.hidden = true; }, { passive: true, capture: true });

// ---------- طريقة عرض لوحة الآية (mathaba-panel) ----------
// tap (الأصل): تُفتح اللوحة بالضغط على آية، درجًا. dock: على طريقة أفنان، الوجه على اليمين ولوحة الآية عمودًا ثابتًا
// على اليسار، تتبع الصفحة (أول آية فيها) حتى يضغط القارئ آية أخرى. على الشاشات العريضة وحدها (1100px فأكثر).
const DOCKQ = matchMedia('(min-width: 1100px)');
const dockOn = () => localStorage.getItem('mathaba-panel') === 'dock' && DOCKQ.matches && !D.documentElement.classList.contains('ms-off');
let dockP = 0;
async function follow() {
  const n = window.mathabaShell?.page?.(); if (!n || n === dockP) return;
  dockP = n;
  const k = (await pageFirst())[n - 1]; if (!k || !dockOn()) return;
  const [s, a, w] = k.split(':').map(Number);
  await openAyah({ s, a, p: n, w: `${s}:${a}:${w}` });
  if (first) { first = false; setTimeout(() => window.mathabaShell?.fit?.(), 80); }
}
let first = true;
function dockSync() {
  const on = dockOn();
  D.documentElement.classList.toggle('mt-dock', on);
  setTimeout(() => window.mathabaShell?.fit?.(), 80); // الوجه يُقاس على ما بقي له من العرض
  if (on) { dockP = 0; follow(); }
  else if (SEC !== 'hub') closeSheet();
}
addEventListener('mathaba:spread', () => { if (dockOn()) follow(); });
addEventListener('mathaba:panel-mode', dockSync);
addEventListener('storage', (e) => { if (e.key === 'mathaba-panel') dockSync(); });
DOCKQ.addEventListener('change', dockSync);
// الانتقال من المصحف إلى تبويب آخر في القسم أو العكس (مكنز): اللوحة للمصحف وحده
addEventListener('mathaba:view', () => { closeSheet(); dockSync(); });
setTimeout(dockSync, 0); // بعد أن يُعرِّف المصحف لوحته (window.mathabaPanel) وإطاره (window.mathabaShell)

// صفحة جديدة (تقليب فوري): يعاد الإبراز
const again = () => { if (sel) paintSel(); if (shown) lit('mt-on', shown.s, shown.a); };
addEventListener('mathaba:spread', again);
if (SEC === 'marqum' || SEC === 'maknaz') new MutationObserver(() => { clearTimeout(again.t); again.t = setTimeout(again, 60); }).observe($(SEC === 'marqum' ? '#spread' : '#mushaf') || D.body, { childList: true, subtree: true });
label();
