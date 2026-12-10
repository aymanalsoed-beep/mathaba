'use strict';
// مكنز: المصحف التفاعلي. البيانات كلها ملفات JSON ثابتة يولّدها scripts/build_site.py من القاعدة.
const $ = s => document.querySelector(s);
const arS = s => String(s).replace(/\d/g, d => '٠١٢٣٤٥٦٧٨٩'[d]);
const ar = n => n == null ? '' : arS(n);
const esc = s => String(s ?? '').replace(/[&<>"]/g, c => ({'&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;'}[c]));
const REPO = 'https://github.com/aymanalsoed-beep/maknaz';
const GRADE = {mutawatir: 'متواترة', sahih: 'صحيحة', shadhdh: 'شاذة'};
const MODE = {qara: 'قرأ به', ruwiya: 'رُوي عنه', nusiba: 'نُسب إليه'};
const KIND = {farsh: ['فرش', 'f'], usul: ['أصول', 'u']};

let META;
const S = {page: 1, sel: null, view: 'mushaf'};
const cache = {};
const fonts = {}, READY = new Set();
const words = new Map();  // المعرّف -> {h, x}

const getJSON = url => cache[url] ||= fetch(url).then(r => r.ok ? r.json() : null).catch(() => null);
const pageData = n => getJSON(`data/pages/${n}.json`);
const ayatOf = s => getJSON(`data/ayat/${s}.json`);
const khilafOf = s => META.khilaf_surahs.includes(s) ? getJSON(`data/khilaf/${s}.json`) : Promise.resolve(null);
const surahName = s => META.surahs[s - 1].name;

function pageFont(n) {
  const fam = `pg-${n}`;
  fonts[fam] ||= new FontFace(fam, `url(fonts/pages/p${n}.woff2)`, {display: 'block'}).load()
    .then(f => { document.fonts.add(f); READY.add(fam); return fam; }).catch(() => fam);
  return fonts[fam];
}

// ——— المصحف ———
function lineHTML(L) {
  if (L.t === 's') return `<div class="ln hdr"><span class="fr">header</span><span class="nm">surah${String(L.s).padStart(3, '0')}</span></div>`;
  if (L.t === 'b') return `<div class="ln bsm">﷽</div>`;
  let h = '';
  for (const w of L.k) {
    if (w.m !== undefined) { h += `<span class="mk">${w.g}</span>`; continue; }
    words.set(w.k, w);
    const cls = ['w'];
    if (w.x) cls.push('x' + w.x);
    if (S.sel === w.k) cls.push('on');
    h += `<button class="${cls.join(' ')}" data-k="${w.k}" title="${esc(w.h)} (${w.k})">${w.g}</button>`;
  }
  return `<div class="ln${L.c ? ' c' : ''}">${h}</div>`;
}
function firstSurah(d) {
  for (const L of d.l) if (L.t === 'a') for (const w of L.k) if (w.k) return +w.k.split(':')[0];
  for (const L of d.l) if (L.t === 's') return L.s;
  return 1;
}
function juzOf(p) {
  let j = 1;
  if (META.juz) for (const [k, v] of Object.entries(META.juz)) if (v <= p) j = Math.max(j, +k);
  return j;
}
function pageHTML(d) {
  const s = firstSurah(d), short = d.l.length < 12;
  return `<article class="pg" data-p="${d.p}">
    <div class="pg-h"><span>سورة ${esc(surahName(s))}</span><span>الجزء ${ar(juzOf(d.p))}</span></div>
    <div class="frame${short ? ' short' : ''}" style="font-family:'pg-${d.p}'">${d.l.map(lineHTML).join('')}</div>
    <div class="pg-f">${ar(d.p)}</div></article>`;
}
function fit(pg) {
  const fr = pg.querySelector('.frame');
  const W = fr.clientWidth - 16;
  fr.style.fontSize = (W / 14) + 'px';
  let worst = 0;
  fr.querySelectorAll('.ln:not(.hdr):not(.bsm)').forEach(ln => {
    let sum = 0; for (const c of ln.children) sum += c.getBoundingClientRect().width;
    if (ln.classList.contains('c')) sum += parseFloat(getComputedStyle(ln).columnGap || 0) * (ln.children.length - 1);
    worst = Math.max(worst, sum / ln.clientWidth);
  });
  if (worst > 0) fr.style.fontSize = (W / 14 / worst * 0.985) + 'px';
}

let seq = 0;
async function renderMushaf() {
  const my = ++seq, two = innerWidth >= 1150;
  S.page = Math.min(Math.max(1, S.page), META.pages);
  const pages = two ? (S.page % 2 ? [S.page, S.page + 1] : [S.page - 1, S.page]).filter(p => p >= 1 && p <= META.pages) : [S.page];
  syncNav();
  const sp = $('#mushaf');
  if (!sp.children.length) sp.innerHTML = '<div class="loading">جارٍ التحميل…</div>';
  const [datas] = await Promise.all([
    Promise.all(pages.map(pageData)),
    Promise.all(pages.map(pageFont)),
    document.fonts.load('20px "quran-common"', 'header'), document.fonts.load('20px "surah-name-v2"', 'surah001'),
  ]);
  if (my !== seq) return;
  if (datas.some(d => !d)) { sp.innerHTML = '<div class="loading">تعذّر تحميل الصفحة. حاول مرة أخرى.</div>'; return; }
  sp.classList.toggle('two', pages.length > 1);
  sp.innerHTML = datas.map(pageHTML).join('');
  sp.querySelectorAll('.pg').forEach(fit);
  // تحميل الصفحات المجاورة مسبقًا
  for (const p of [pages[0] - 1, pages[pages.length - 1] + 1]) if (p >= 1 && p <= META.pages) { pageData(p); pageFont(p); }
}

function syncNav() {
  $('#page').value = S.page;
  let s = 1;
  for (const x of META.surahs) if (x.page <= S.page) s = x.n;
  $('#surah').value = s;
}

// ——— لوحة الكلمة ———
function surahOfKey(k) { return +k.split(':')[0]; }
async function spansFor(keys) {
  const s = surahOfKey(keys[0]), d = await khilafOf(s);
  if (!d) return {d: null, spans: []};
  const set = new Set(keys);
  return {d, spans: d.spans.filter(sp => sp.keys.some(k => set.has(k)))};
}
function srcLabel(id, vol, page) {
  const s = META.sources[id];
  if (!s) return '';
  let t = s.short || s.title;
  if (page) t += ` ${vol ? arS(vol) + '/' : ''}${arS(page)}`;
  return t;
}
function attrChip(a) {
  const sub = [];
  if (a.level === 'rawi' && a.qari && a.qari !== a.who) sub.push(`عن ${a.qari}`);
  if (a.tariq) sub.push(`من طريق ${a.tariq}`);
  if (a.khulf) sub.push('بخلف عنه');
  if (a.mode && a.mode !== 'qara') sub.push(MODE[a.mode] || a.mode);
  const tip = [a.level === 'qari' ? 'القارئ (بروايتيه)' : 'الراوي', GRADE[a.grade] || a.grade, a.notes].filter(Boolean).join(' · ');
  return `<span class="p${a.level === 'qari' ? ' q' : ''}" title="${esc(tip)}">${esc(a.who)}${sub.length ? ` <small>${esc(sub.join('، '))}</small>` : ''}</span>`;
}
function markRumuz(text, rumuz, state) {
  // يلوّن كلمات الرموز في البيت بترتيبها: أول كلمة بعد الموضع السابق تبدأ بحرف الرمز
  const strip = t => t.replace(/[ً-ْٰـ]/g, '').replace(/^[وف](?=\S{2,})/, m => m);
  const toks = text.split(/(\s+)/);
  for (; state.i < rumuz.length; state.i++) {
    const r = rumuz[state.i].ramz;
    let found = -1;
    for (let j = state.j; j < toks.length; j += 2) {
      const t = strip(toks[j]);
      if (r.length > 1 ? t.includes(r) : t.startsWith(r)) { found = j; break; }
    }
    if (found < 0) break;
    toks[found] = `\u0001${toks[found]}\u0002`;
    state.j = found + 2;
  }
  state.j = state.i < rumuz.length ? 0 : state.j;
  return esc(toks.join('')).replace(/\u0001/g, '<b>').replace(/\u0002/g, '</b>');
}
function spanHTML(sp, d) {
  let h = '<div class="lay"><h3>المتواتر</h3>';
  const srcs = new Set(), verses = new Set(), texts = new Set();
  for (const w of sp.wujuh) {
    const [kn, kc] = KIND[w.kind] || [w.kind, ''];
    const wsrc = new Set();
    for (const a of w.attrs) { wsrc.add(srcLabel(a.src, a.vol, a.page)); if (a.text) texts.add(a.text); }
    w.shawahid.forEach(v => verses.add(v));
    const notes = w.attrs.filter(a => a.notes).map(a => `<p class="note"><b>${esc(a.who)}:</b> ${esc(a.notes)}</p>`).join('');
    h += `<div class="wajh${w.hafs ? ' hafs' : ''}">
      <div class="wt"><span class="qt">${esc(w.text)}</span><span class="ds">${esc(w.desc || '')}</span></div>
      <div><span class="tag ${kc}">${esc(kn)}${w.bab ? ': ' + esc(w.bab) : ''}</span> ${w.hafs ? '<span class="tag">رواية حفص</span>' : ''} ${w.status === 'draft' ? '<span class="tag draft" title="لم يراجعه مختص بعد">مسودة</span>' : ''}</div>
      <div class="who">${w.attrs.map(attrChip).join('')}</div>${notes}
      <div class="src">المصدر: ${[...wsrc].filter(Boolean).map(esc).join('، ')}</div>
    </div>`;
  }
  h += '</div>';
  if (verses.size) {
    h += '<div class="lay"><h3>الشاهد</h3>';
    const st = {i: 0, j: 0};
    for (const v of verses) {
      const b = d.verses[v], src = META.sources[b.src];
      const s1 = {i: 0, j: 0}, sadr = markRumuz(b.sadr, b.rumuz, s1);
      const s2 = {i: s1.i, j: 0}, ajuz = markRumuz(b.ajuz, b.rumuz, s2);
      h += `<div class="bayt"><span class="sh">${sadr}</span><span class="sh">${ajuz}</span></div>
        <div class="rumuz">${b.rumuz.map(r => `<span><b>${esc(r.ramz)}</b> ← ${esc(r.persons.join(' و'))}${r.khulf ? ' (بخلف)' : ''}</span>`).join('')}</div>
        <div class="src">${esc(src ? src.title : '')}، البيت ${ar(b.no)}</div>`;
    }
    h += '</div>';
  }
  if (texts.size) {
    h += '<div class="lay"><h3>عبارة المصدر</h3>';
    for (const t of texts) {
      const x = d.texts[t], src = META.sources[x.src];
      h += `<details class="ibara"><summary>${esc(src ? src.title : '')} ${x.vol ? 'ج' + arS(x.vol) : ''} ص${arS(x.page || '')}</summary><p>${esc(x.text)}</p></details>`;
    }
    h += '</div>';
  }
  return h;
}
function citation(k, sp) {
  const [s, a] = k.split(':');
  let t = `«${words.get(k)?.h || k}» (${surahName(+s)} ${ar(a)})`;
  if (sp) {
    t += ': ' + sp.wujuh.map(w => `${w.text} ${w.desc ? '(' + w.desc + ')' : ''}: ${w.attrs.map(x => x.who + (x.khulf ? ' بخلف' : '')).join('، ')}`).join(' — ');
    const a0 = sp.wujuh[0]?.attrs[0];
    if (a0) t += `. ${srcLabel(a0.src, a0.vol, a0.page)}.`;
  }
  return t + `\nمكنز: ${location.origin}${location.pathname}#w/${k}`;
}
async function openWord(k) {
  S.sel = k;
  document.querySelectorAll('.w.on').forEach(e => e.classList.remove('on'));
  document.querySelectorAll(`.w[data-k="${k}"]`).forEach(e => e.classList.add('on'));
  const [s, a] = k.split(':').map(Number);
  if (!words.has(k)) { const ay = await ayatOf(s); const w = ay?.a.find(x => x.n === a)?.w.find(x => x[0] === k); if (w) words.set(k, {h: w[1], x: w[2]}); }
  const w = words.get(k) || {};
  const {d, spans} = await spansFor([k]);
  let h = `<div class="wh"><span class="big">${esc(w.h || '')}</span><span class="key">${k}</span></div>
    <div class="muted">سورة ${esc(surahName(s))}، الآية ${ar(a)}</div>`;
  if (spans.length) h += spans.map(sp => spanHTML(sp, d)).join('');
  else h += `<div class="lay"><h3>الخلاف</h3><div class="none">لا خلاف مسجّلًا في هذه الكلمة بعد. المدخل حتى الآن: ${META.khilaf_surahs.map(x => 'سورة ' + surahName(x)).join('، ')}.</div></div>`;
  const issue = `${REPO}/issues/new?title=${encodeURIComponent('خطأ في ' + k)}&body=${encodeURIComponent('الكلمة: ' + (w.h || '') + ' (' + k + ')\nالرابط: ' + location.href + '\n\nالخطأ:\n')}`;
  h += `<div class="acts"><a class="btn" href="#a/${s}/${a}">صفحة الآية</a><button class="btn o" id="cite">نسخ للاستشهاد</button><a class="btn o" href="${issue}" target="_blank" rel="noopener">إبلاغ عن خطأ</a></div>`;
  $('#pbody').innerHTML = h;
  $('#panel').hidden = false;
  $('#cite').onclick = () => navigator.clipboard.writeText(citation(k, spans[0])).then(() => toast('نُسخ'));
}
function closePanel() {
  $('#panel').hidden = true; S.sel = null;
  document.querySelectorAll('.w.on').forEach(e => e.classList.remove('on'));
  if (location.hash.startsWith('#w/')) history.replaceState(null, '', `#p/${S.page}`);
}
function toast(t) {
  const e = document.createElement('div'); e.className = 'toast'; e.textContent = t;
  document.body.append(e); setTimeout(() => e.remove(), 1600);
}

// ——— صفحة الآية ———
async function renderAyah(s, a) {
  const ay = await ayatOf(s), x = ay?.a.find(v => v.n === a);
  const el = $('#ayah');
  if (!x) { el.innerHTML = '<div class="loading">لا توجد هذه الآية.</div>'; return; }
  for (const w of x.w) words.set(w[0], {h: w[1], x: w[2]});
  const keys = x.w.map(w => w[0]);
  const {d, spans} = await spansFor(keys);
  const total = META.surahs[s - 1].ayat;
  const prev = a > 1 ? `#a/${s}/${a - 1}` : s > 1 ? `#a/${s - 1}/${META.surahs[s - 2].ayat}` : null;
  const next = a < total ? `#a/${s}/${a + 1}` : s < 114 ? `#a/${s + 1}/1` : null;
  let h = `<div class="crumb"><a href="#p/${x.p}">المصحف، الصفحة ${ar(x.p)}</a><span>·</span><span>الجزء ${ar(juzOf(x.p))}</span></div>
    <h1>سورة ${esc(surahName(s))}، الآية ${ar(a)}</h1>
    <div class="atext">${x.w.map(w => `<button class="w${w[2] ? ' x' + w[2] : ''}" data-k="${w[0]}">${esc(w[1])}</button>`).join(' ')} <span class="an">﴿${ar(a)}﴾</span></div>
    <section><h2>الخلاف في الآية</h2>`;
  if (spans.length) for (const sp of spans) {
    const t = sp.keys.map(k => words.get(k)?.h || k).join(' ');
    h += `<div class="mawdi"><h3>${esc(t)} <small class="muted" style="font-family:var(--ui);font-size:14px">${sp.keys.join('، ')}</small></h3>${spanHTML(sp, d)}</div>`;
  } else h += `<div class="none">لا خلاف مسجّلًا في هذه الآية بعد.</div>`;
  h += `</section>
    <section><h2>قريبًا في صفحة الآية</h2><div class="none">الآية في مصاحف الروايات، ومواضعها في المتون وشروحها، والوقف، والتلاوات، والمظانّ.</div></section>
    <div class="anav">${prev ? `<a class="btn o" href="${prev}">› الآية السابقة</a>` : '<span></span>'}${next ? `<a class="btn o" href="${next}">الآية التالية ‹</a>` : ''}</div>`;
  el.innerHTML = h;
  scrollTo(0, 0);
}

// ——— التوجيه ———
async function route() {
  const h = decodeURIComponent(location.hash.slice(1));
  let m;
  if ((m = h.match(/^a\/(\d+)\/(\d+)$/))) {
    S.view = 'ayah'; $('#mushaf').hidden = true; $('#ayah').hidden = false;
    document.title = `سورة ${surahName(+m[1])} ${ar(m[2])} — مكنز`;
    $('#panel').hidden = true;
    await renderAyah(+m[1], +m[2]);
    const ay = await ayatOf(+m[1]); const x = ay?.a.find(v => v.n === +m[2]); if (x) { S.page = x.p; syncNav(); }
    return;
  }
  $('#mushaf').hidden = false; $('#ayah').hidden = true; S.view = 'mushaf';
  document.title = 'مَكْنَز — القرآن كما تُلُقّي';
  if ((m = h.match(/^w\/(\d+):(\d+):(\d+)$/))) {
    const [s, a] = [+m[1], +m[2]];
    const ay = await ayatOf(s), x = ay?.a.find(v => v.n === a);
    if (x) S.page = x.p;
    await renderMushaf();
    openWord(`${m[1]}:${m[2]}:${m[3]}`);
    return;
  }
  if ((m = h.match(/^p\/(\d+)$/))) S.page = +m[1];
  await renderMushaf();
}
const go = p => { location.hash = `#p/${Math.min(Math.max(1, p), META.pages)}`; };

async function init() {
  META = await getJSON('data/meta.json');
  const st = document.createElement('style');
  st.textContent = `@font-face{font-family:"quran-common";src:url(fonts/quran-common.woff2) format("woff2");font-display:block}
@font-face{font-family:"surah-name-v2";src:url(fonts/surah-name-v2.woff2) format("woff2");font-display:block}`;
  document.head.append(st);
  $('#surah').innerHTML = META.surahs.map(s => `<option value="${s.n}">${ar(s.n)}. ${esc(s.name)}</option>`).join('');
  $('#surah').onchange = e => go(META.surahs[e.target.value - 1].page);
  $('#page').onchange = e => go(+e.target.value);
  $('#prev').onclick = () => go(S.page - (innerWidth >= 1150 ? 2 : 1));
  $('#next').onclick = () => go(S.page + (innerWidth >= 1150 ? 2 : 1));
  $('#closeP').onclick = closePanel;
  $('#aboutB').onclick = () => $('#about').showModal();
  $('#cover').textContent = `الخلاف المدخل: ${META.khilaf_surahs.map(x => 'سورة ' + surahName(x)).join('، ')} (${ar(META.counts.spans)} مواضع، ${ar(META.counts.wujuh)} أوجه، مسودة لم تُراجع)`;
  document.addEventListener('click', e => {
    const b = e.target.closest('.w[data-k]');
    if (b) { const k = b.dataset.k; history.replaceState(null, '', S.view === 'ayah' ? location.hash : `#w/${k}`); openWord(k); }
  });
  document.addEventListener('keydown', e => {
    if (e.target.matches('input,select')) return;
    if (e.key === 'Escape') closePanel();
    if (S.view !== 'mushaf') return;
    if (e.key === 'ArrowLeft') $('#next').click();
    if (e.key === 'ArrowRight') $('#prev').click();
  });
  let rt; addEventListener('resize', () => { clearTimeout(rt); rt = setTimeout(() => S.view === 'mushaf' && renderMushaf(), 150); });
  addEventListener('hashchange', route);
  route();
}
init();
