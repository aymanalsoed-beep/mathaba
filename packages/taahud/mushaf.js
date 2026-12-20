// مصحف تعاهد: ورد اليوم من خطة القرآن في المصحف نفسه (صفحات مصحف المدينة بخطوطها)، مقسومًا: الحفظ، الربط، المراجعة.
// الصفحات تُجلب من /صفحة/N/ (المكوّن المشترك packages/mushaf/components/MushafPage.astro)، وما خرج عن الورد في الوجه يخفت.
import { ar, quranPlan, runs, savedQ, hasQ, todayStr, doneKey, build, size, savedM, hasM, mSetup } from './plan.js';
import { createPlayer } from './player.js';
import { createRecorder } from './record.js';

const $ = (s, r = document) => r.querySelector(s);
const esc = (s) => String(s ?? '').replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));
const load = (k, d) => { try { return JSON.parse(localStorage.getItem(k)) ?? d; } catch { return d; } };
const save = (k, v) => localStorage.setItem(k, JSON.stringify(v));
const ymd = (d) => `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-${String(d.getDate()).padStart(2, '0')}`;
const DAYS = ['الأحد', 'الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت'];
const fmtH = new Intl.DateTimeFormat('ar-SA-u-ca-islamic-umalqura-nu-arab', { day: 'numeric', month: 'long' });
const cnt = (n, w) => (n === 1 ? w[0] : n === 2 ? w[1] : `${ar(n)} ${n % 100 >= 3 && n % 100 <= 10 ? w[2] : w[3]}`);
const PARTS = [['nw', 'الحفظ'], ['rb', 'الربط'], ['rev', 'المراجعة'], ['fin', 'التثبيت']];

// المبدّل بين القرآن والمتون: #قرآن أو #متون في الرابط
export function start(root) {
  const D = JSON.parse($('#tm-data').textContent); // {U, names, base, fonts, page}
  const sw = document.getElementById('tm-sw');
  const want = decodeURIComponent(location.hash.slice(1)).split('/')[0];
  const kind = want === 'متون' || (want !== 'قرآن' && !hasQ() && hasM()) ? 'm' : 'q';
  if (sw) {
    sw.innerHTML = [['q', 'قرآن', 'القرآن'], ['m', 'متون', 'المتون']].map(([k, h, t]) => `<a href="#${h}" role="tab" aria-selected="${k === kind}">${t}</a>`).join('');
    addEventListener('hashchange', () => location.reload());
  }
  // وقت التذكير اليومي (يُضبط في الإعدادات، components/Remind.astro)
  const rm = document.getElementById('tm-remind'), rt = localStorage.getItem('mathaba-remind');
  if (rm && rt) rm.textContent = `التذكير اليومي ${ar(rt)}`;
  return kind === 'm' ? mutun(root, D) : quran(root, D);
}

// ——— المتشابهات (مطفأة في الأصل): قواعد «الكليات» والتوجيه من كتب أفنان، من /تعاهد/متشابه.json ———
const MUT_K = 'taahud.mut';
const MUT_NOTE = 'تنبيه: الأولى للحافظ ألّا يطّلع على المتشابه إلا فيما أشكل عليه، لئلا يُشكل عليه ما لم يكن يُشكل، فيضطرب حفظه.';
let MUT = null;
function mutData(base) {
  MUT ||= fetch(`${base}تعاهد/متشابه.json`).then((r) => (r.ok ? r.json() : null)).catch(() => null);
  return MUT;
}
// رقم الآية التي لها متشابه يُلوَّن، وكلمات التشابه فيها يُخطّ تحتها
function markMut(el, M) {
  if (!M) return;
  const focus = new Set();
  for (const a of new Set([...el.querySelectorAll('[data-a]')].map((x) => x.dataset.a))) {
    for (const [kind, i] of M.a[a] || []) {
      if (kind) continue;
      for (const x of M.k[i].an) if (`${x.s}:${x.a}` === a) for (const w of x.w) focus.add(`${a}:${w}`);
    }
  }
  el.querySelectorAll('.mk[data-a]').forEach((m) => {
    const it = M.a[m.dataset.a];
    if (!it) return;
    m.classList.add('tm-mt');
    if (it.some(([k]) => k)) m.classList.add('tm-tw'); // لها توجيه في كتب المتشابه
  });
  el.querySelectorAll('.w[data-w]').forEach((w) => { if (focus.has(w.dataset.w)) w.classList.add('tm-mf'); });
}
function showMut(M, key) {
  let dl = document.getElementById('tm-mut');
  if (!dl) {
    dl = document.createElement('dialog'); dl.id = 'tm-mut'; dl.className = 'tm-dlg'; document.body.append(dl);
    dl.addEventListener('click', (e) => { if (e.target === dl || e.target.closest('[data-close]')) dl.close(); });
  }
  const [s, a] = key.split(':').map(Number);
  const place = (s, a) => `${esc(M.names[s])} ${ar(a)}`;
  const snip = (x) => { const w = x.x.split(' '); return w.map((t, i) => (x.f.includes(i) ? `<mark>${esc(t)}</mark>` : esc(t))).join(' '); };
  const row = (x) => `<li${x.s === s && x.a === a ? ' class="me"' : ''}><b>${place(x.s, x.a)}</b>${x.s === s && x.a === a ? ' <small>(هذه الآية)</small>' : ''}<br><span class="q">${snip(x)}</span></li>`;
  const items = M.a[key] || [];
  const rules = items.filter(([k]) => !k).map(([, i]) => M.k[i]);
  const tw = items.filter(([k]) => k).map(([, i]) => M.t[i]);
  dl.innerHTML = `
    <div class="tm-dlg-h"><b>متشابه ${place(s, a)}</b><button type="button" data-close aria-label="إغلاق">×</button></div>
    <p class="tm-note">${MUT_NOTE}</p>
    ${tw.length ? `<p class="tm-has"><a href="#tm-tw">لهذه الآية توجيه في كتب المتشابه ↓</a></p>` : ''}
    ${rules.map((r) => `<section class="tm-rule">
      <h3>قاعدة ${ar(r.n)}</h3><p>${esc(r.t)}</p>
      <p class="tm-lab">الموضع المخالف</p><ul>${r.an.filter((x) => x.m).map(row).join('')}</ul>
      ${r.an.some((x) => !x.m) ? `<p class="tm-lab">المواضع الأخرى</p><ul>${r.an.filter((x) => !x.m).map(row).join('')}</ul>` : ''}
      ${r.many ? '<p class="meta">والمواضع الأخرى كثيرة في القرآن.</p>' : ''}
      ${(r.notes || []).map((n) => `<p class="meta">${esc(n)}</p>`).join('')}
    </section>`).join('')}
    ${rules.length ? `<p class="tm-src">من «${esc(M.src.title)}» لـ${esc(M.src.author)}، ${esc(M.src.publisher)}، ${esc(M.src.edition)}. ${esc(M.src.permission)}</p>` : ''}
    ${tw.length ? `<h3 class="tm-tw" id="tm-tw">التوجيه</h3>${tw.map((e) => `<section class="tm-rule">
      <h4>${esc(e.t)}</h4>
      <p class="meta">${e.an.map(([x, y]) => place(x, y)).join('، ')}</p>
      ${e.ev.map((v) => `<blockquote>«${esc(v.x).replace(/\n/g, '<br>')}»<cite>${esc(M.books[v.b]?.t || v.b)}${M.books[v.b]?.a ? `، ${esc(M.books[v.b].a)}` : ''}${v.l ? `، ${esc(v.l)}` : ''}</cite></blockquote>`).join('')}
      ${e.s ? `<p class="meta">الخلاصة: ${esc(e.s)}</p>` : ''}
    </section>`).join('')}` : ''}`;
  dl.showModal();
}

function quran(root, D) {
  const U = D.U, NAMES = D.names;
  if (!hasQ()) {
    root.innerHTML = `<p>لم تُنشئ خطة حفظ بعد. <a href="${D.base}تعاهد/#قرآن">أنشئ خطتك</a> ثم ارجع إلى المصحف، فيظهر لك فيه ورد كل يوم.</p>`;
    return;
  }
  const c = savedQ(), today = todayStr();
  const { st, p } = quranPlan(U, c, today);
  const KEY = doneKey('q', c);
  const rows = p.rows;
  // اليوم المعروض: ورد اليوم، أو أقرب ورد بعده
  let ri = rows.findIndex((r) => ymd(r.date) >= today);
  if (ri < 0) ri = rows.length - 1;
  const V = { part: '', hide: false, mark: false, mut: localStorage.getItem(MUT_K) === '1', pages: new Map(), fonts: new Map() };
  // مواضع الخطأ: {سورة:آية:كلمة: {t: 'e' خطأ أو 'h' تردد، p الوجه، at}}، تُعلَّم في كل ورد، ولها تبويب تعود منه
  const ERR_K = 'taahud.err';
  const errs = () => load(ERR_K, {});
  const ERR_T = { e: 'خطأ', h: 'تردد' };
  const errPages = () => { const E = errs(), P = new Map(); for (const k of Object.keys(E)) { const p = E[k].p; if (p) P.set(p, (P.get(p) || 0) + 1); } return [...P].sort((a, b) => a[0] - b[0]); };
  // الاستماع والمصحف المعلم (player.js): الآية المقروءة تُظلَّل في الصفحات
  const player = createPlayer(document.getElementById('tm-play'), {
    base: D.base, names: NAMES,
    onAyah(x) {
      root.querySelectorAll('.tm-pages .tm-now').forEach((w) => w.classList.remove('tm-now'));
      if (!x) return;
      const ws = root.querySelectorAll(`.tm-pages [data-a="${x[0]}:${x[1]}"]`);
      ws.forEach((w) => w.classList.add('tm-now'));
      if (ws[0]) { const r = ws[0].getBoundingClientRect(); if (r.top < 80 || r.bottom > innerHeight - 160) ws[0].scrollIntoView({ block: 'center', behavior: 'smooth' }); }
    },
  });
  // آيات القطعة بالترتيب: [[سورة، آية]]
  function ayatOf(rr) {
    const out = [];
    for (const [i, j] of rr) {
      let [s, a] = [U[i][2], U[i][3]]; const [s2, a2] = [U[j][4], U[j][5]];
      while (s < s2 || (s === s2 && a <= a2)) { out.push([s, a]); if (a < D.ayat[s]) a++; else { s++; a = 1; } }
    }
    return out;
  }

  const partsOf = (r) => PARTS.filter(([k]) => (k === 'nw' || k === 'rb' ? r[k] : r[k]?.length)).map(([k, t]) => {
    const rs = k === 'nw' || k === 'rb' ? [r[k]] : r[k];
    return { k, t, runs: runs(rs, st.order) };
  });
  // قطعة متصلة من وحدات المصحف إلى أوجهها، ولكل وجه أول آية وآخرها
  function pagesOf(rr) {
    const out = [];
    for (const [i, j] of rr) for (let x = i; x <= j; x++) {
      const u = U[x], l = out[out.length - 1];
      if (l && l.p === u[0]) { l.to = [u[4], u[5]]; l.whole = false; }
      else out.push({ p: u[0], from: [u[2], u[3]], to: [u[4], u[5]], half: u[1] });
    }
    return out;
  }
  const place = (s, a) => `${NAMES[s]} ${ar(a)}`;
  const span = (rr) => rr.map(([i, j]) => { const u = U[i], v = U[j]; return u[2] === v[4] ? `${NAMES[u[2]]} ${ar(u[3])}–${ar(v[5])}` : `${place(u[2], u[3])} – ${place(v[4], v[5])}`; }).join('، ');
  const pagesTxt = (rr) => { let n = 0; for (const [i, j] of rr) for (let x = i; x <= j; x++) n += U[x][1] ? 0.5 : 1; return n === 0.5 ? 'نصف وجه' : n === 1 ? 'وجه' : n === 2 ? 'وجهان' : `${ar(n)} ${n <= 10 ? 'أوجه' : 'وجهًا'}`; };

  // ——— الصفحات ———
  function font(n) {
    if (!V.fonts.has(n)) { const f = new FontFace(`pg${n}`, `url(${D.fonts}p${n}.ttf)`); document.fonts.add(f); V.fonts.set(n, f.load().catch(() => {})); }
    return V.fonts.get(n);
  }
  function page(n) {
    if (!V.pages.has(n)) V.pages.set(n, fetch(`${D.page}${n}/`).then((x) => x.text())
      .then((t) => new DOMParser().parseFromString(t, 'text/html').querySelector(`.pg[data-p="${n}"]`)).catch(() => null));
    return V.pages.get(n);
  }
  // ملاءمة حجم الخط لعرض الصفحة، كما في الإطار المشترك (public/mushaf-shell.js)
  function fit(pg) {
    const fr = pg.querySelector('.frame'); if (!fr || !fr.clientWidth) return;
    const W = fr.clientWidth - 12;
    fr.style.fontSize = (W / 14) + 'px';
    let worst = 0;
    fr.querySelectorAll('.ln:not(.hdr):not(.bsm)').forEach((ln) => {
      let sum = 0, k = 0;
      for (const ch of ln.children) { if (ch.classList.contains('ms-dm')) continue; sum += ch.getBoundingClientRect().width; k++; }
      if (ln.classList.contains('c')) sum += parseFloat(getComputedStyle(ln).columnGap || 0) * (k - 1);
      worst = Math.max(worst, sum / ln.clientWidth);
    });
    if (worst > 0) fr.style.fontSize = (W / 14 / worst * 0.965) + 'px';
  }
  addEventListener('resize', () => root.querySelectorAll('.tm-pages .pg').forEach(fit));
  const key = (s, a) => s * 1000 + a;

  async function drawPages(part) {
    const box = $('.tm-pages', root);
    box.innerHTML = '';
    const list = part.err ? part.err.map(([p]) => ({ p, from: [0, 0], to: [999, 999], all: true })) : part.runs.flatMap((r) => pagesOf([r]));
    for (const it of list) {
      const holder = document.createElement('div'); holder.className = 'tm-pg'; box.append(holder);
      holder.innerHTML = `<p class="meta">الوجه ${ar(it.p)}${it.all ? '' : ` · ${esc(place(...it.from))}${key(...it.from) === key(...it.to) ? '' : ' – ' + esc(place(...it.to))}`}</p><p class="meta">…</p>`;
      const [pg] = await Promise.all([page(it.p), font(it.p)]);
      if (!pg) { holder.lastElementChild.textContent = 'تعذّر جلب الوجه.'; continue; }
      const el = document.importNode(pg, true);
      el.classList.add('cur');
      const lo = key(...it.from), hi = key(...it.to);
      el.querySelectorAll('[data-a]').forEach((w) => { const [s, a] = w.dataset.a.split(':').map(Number); const k = key(s, a); w.classList.toggle('tm-out', k < lo || k > hi); });
      const E = errs();
      el.querySelectorAll('.w[data-w]').forEach((w) => { const e = E[w.dataset.w]; if (e) w.classList.add(`tm-${e.t}`); });
      if (V.mut && !V.hide) markMut(el, await mutData(D.base));
      holder.lastElementChild.replaceWith(el);
      fit(el);
    }
  }

  // ——— الواجهة ———
  function draw() {
    const r = rows[ri];
    if (!r) { root.innerHTML = '<p class="meta">لا ورد في الخطة.</p>'; return; }
    const k = ymd(r.date), done = load(KEY, {}), parts = partsOf(r);
    const ep = errPages();
    if (ep.length) parts.push({ k: 'err', t: 'مواضع الخطأ', err: ep });
    if (!parts.some((x) => x.k === V.part)) V.part = parts[0]?.k;
    const isT = k === today;
    root.innerHTML = `
      <div class="tm-day">
        <button type="button" class="tm-nav" data-go="-1" ${ri ? '' : 'disabled'} aria-label="اليوم السابق">›</button>
        <div><b>${isT ? 'ورد اليوم' : k < today ? 'ورد سابق' : 'ورد قادم'}</b> · ${DAYS[r.date.getDay()]} ${fmtH.format(r.date)}${r.rest ? ' · يوم مراجعة' : ''}${r.round ? ` · الختمة ${ar(r.round)}` : ''}
          ${isT ? '' : ` <button type="button" class="tm-link" data-go="0">إلى اليوم</button>`}</div>
        <button type="button" class="tm-nav" data-go="1" ${ri < rows.length - 1 ? '' : 'disabled'} aria-label="اليوم التالي">‹</button>
      </div>
      <div class="tm-parts" role="tablist">${parts.map((x) => `
        <button type="button" role="tab" data-part="${x.k}" aria-selected="${x.k === V.part}" class="${done[`${k}:${x.k}`] || done[k] ? 'ok' : ''}">
          <b>${x.t}</b>${x.err ? `<small>${cnt(x.err.reduce((t, e) => t + e[1], 0), ['كلمة واحدة', 'كلمتان', 'كلمات', 'كلمة'])} في ${cnt(x.err.length, ['وجه واحد', 'وجهين', 'أوجه', 'وجهًا'])}</small><small>تعود إليها حتى تتقنها</small>` : `<small>${pagesTxt(x.runs)}</small><small>${esc(span(x.runs))}</small>`}</button>`).join('')}</div>
      <div class="tm-bar">
        ${V.part === 'err' ? '' : `<label class="tm-ck"><input type="checkbox" data-done ${done[`${k}:${V.part}`] || done[k] ? 'checked' : ''}> أتممتُ ${PARTS.find((x) => x[0] === V.part)?.[1] || ''}</label>`}
        <button type="button" class="tm-hide" aria-pressed="${V.hide}" data-hide>إخفاء للاختبار</button>
        <button type="button" class="tm-hide" aria-pressed="${V.mark}" data-mark>تعليم الأخطاء</button>
        <button type="button" class="tm-hide" aria-pressed="${V.mut}" data-mut>المتشابهات</button>
        <span class="meta">${V.mut && !V.mark && !V.hide ? `${MUT_NOTE} الآيات الملوّنة أرقامُها لها متشابه، وما حولها دائرة فلها توجيه في كتب المتشابه، فاضغطها.` : V.mark ? 'اضغط الكلمة: مرة «خطأ» (أحمر)، ومرتين «تردد» (برتقالي)، وثالثة تمحوها.' : V.hide ? 'اضغط الكلمة لتظهر، أو رقم الآية لتظهر الآية كلها.' : ''}</span>
      </div>
      <div class="tm-rec"></div>
      <div class="tm-pages${V.hide ? ' tm-hid' : ''}"></div>`;
    // تسجيل تلاوة الطالب لهذا الجزء من ورد اليوم (record.js)
    V.rec?.stop();
    V.rec = createRecorder($('.tm-rec', root), { getKey: () => `${k}:${V.part}`, onCompare: () => player.restart() });
    V.rec.draw();
    const part = parts.find((x) => x.k === V.part);
    if (part?.err) {
      const E = errs(), ay = [...new Set(Object.keys(E).map((k) => k.split(':').slice(0, 2).join(':')))].map((x) => x.split(':').map(Number)).sort((a, b) => a[0] - b[0] || a[1] - b[1]);
      drawPages(part); player.set(ay, 'آيات مواضع الخطأ');
    } else if (part) { drawPages(part); player.set(ayatOf(part.runs), `${part.t}: ${span(part.runs)}`); }
  }
  root.addEventListener('click', (e) => {
    const t = e.target;
    const go = t.closest('[data-go]');
    if (go) { const g = +go.dataset.go; if (g === 0) { const i = rows.findIndex((r) => ymd(r.date) >= today); ri = i < 0 ? ri : i; } else ri = Math.min(Math.max(0, ri + g), rows.length - 1); V.part = ''; return draw(); }
    const pt = t.closest('[data-part]'); if (pt) { V.part = pt.dataset.part; return draw(); }
    if (t.closest('[data-hide]')) { V.hide = !V.hide; if (V.hide) V.mark = false; return draw(); }
    if (t.closest('[data-mark]')) { V.mark = !V.mark; if (V.mark) V.hide = false; return draw(); }
    if (t.closest('[data-mut]')) { V.mut = !V.mut; localStorage.setItem(MUT_K, V.mut ? '1' : '0'); return draw(); }
    if (V.mut && !V.hide && !V.mark) {
      const w = t.closest('.tm-pages [data-a].tm-mt, .tm-pages [data-a].tm-mf');
      if (w) { mutData(D.base).then((M) => M && showMut(M, w.dataset.a)); return; }
    }
    if (V.mark) {
      const w = t.closest('.tm-pages .w[data-w]');
      if (w) {
        const E = errs(), k = w.dataset.w, cur = E[k]?.t;
        const pg = +w.dataset.p;
        if (!cur) E[k] = { t: 'e', p: pg, at: Date.now() }; else if (cur === 'e') E[k] = { t: 'h', p: pg, at: Date.now() }; else delete E[k];
        save(ERR_K, E);
        w.classList.remove('tm-e', 'tm-h'); if (E[k]) w.classList.add(`tm-${E[k].t}`);
      }
      return;
    }
    if (!V.hide) {
      const w = t.closest('.tm-pages [data-a]:not(.tm-out)');
      if (w) { const [s, a] = w.dataset.a.split(':').map(Number); player.from(s, a); return; }
    }
    if (V.hide) {
      const w = t.closest('.tm-pages .w'); if (w) { w.classList.add('tm-show'); return; }
      const mk = t.closest('.tm-pages .mk'); if (mk) { mk.closest('.frame').querySelectorAll(`[data-a="${mk.dataset.a}"]`).forEach((x) => x.classList.add('tm-show')); }
    }
  });
  root.addEventListener('change', (e) => {
    if (!e.target.matches('[data-done]')) return;
    const r = rows[ri], k = ymd(r.date), d = load(KEY, {}), parts = partsOf(r);
    if (e.target.checked) d[`${k}:${V.part}`] = 1;
    else { delete d[`${k}:${V.part}`]; delete d[k]; }
    // يُعدّ اليوم منجزًا (في جدول الخطة) إذا تمّت أجزاؤه كلها
    if (parts.every((x) => d[`${k}:${x.k}`])) d[k] = 1;
    save(KEY, d);
    const next = parts.find((x) => !d[`${k}:${x.k}`] && !d[k]);
    if (e.target.checked && next) V.part = next.k;
    draw();
  });
  draw();
}

// ——— مصحف المتون: ورد اليوم من خطة المتون أبياتًا (صدرًا وعجزًا)، بأجزائه، مع الإخفاء للاختبار والتسجيل ومواضع الخطأ ———
async function mutun(root, D) {
  if (!hasM()) {
    root.innerHTML = `<p>لم تُنشئ خطة لحفظ متن بعد. <a href="${D.base}تعاهد/#متون">أنشئ خطتك</a> ثم ارجع إلى هنا، فيظهر لك ورد كل يوم من المتن.</p>`;
    return;
  }
  const c = savedM(), today = todayStr();
  root.innerHTML = '<p class="meta">…</p>';
  const M = await fetch(`${D.base}تعاهد/mutun/${c.m}.json`).then((r) => (r.ok ? r.json() : null)).catch(() => null);
  if (!M || !M.v?.length) { root.innerHTML = `<p class="meta">تعذّر جلب المتن. <a href="${D.base}تعاهد/#متون">خطتي</a></p>`; return; }
  const Vs = M.v, rows = build({ ...c, ...mSetup(c, Vs) }).rows;
  const KEY = doneKey('m', c);
  let ri = rows.findIndex((r) => ymd(r.date) >= today);
  if (ri < 0) ri = rows.length - 1;
  const V = { part: '', hide: false, mark: false };
  // مواضع الخطأ في المتون: {متن:رقم البيت:0 للصدر أو 1 للعجز: {t, at}}
  const ERR_K = 'taahud.errm';
  const errs = () => load(ERR_K, {});
  const errOrd = () => { const E = errs(), out = new Set(); for (const k of Object.keys(E)) { const [m, n] = k.split(':'); if (m === c.m) { const i = Vs.findIndex((v) => String(v[0]) === n); if (i >= 0) out.add(i + 1); } } return [...out].sort((a, b) => a - b); };
  const lab = (rs) => rs.map(([x, y]) => (x === y ? `البيت ${ar(Vs[x - 1][0])}` : `الأبيات ${ar(Vs[x - 1][0])}–${ar(Vs[y - 1][0])}`)).join('، ');
  const amount = (rs) => { const n = size(rs); return cnt(n, ['بيت واحد', 'بيتان', 'أبيات', 'بيتًا']); };
  const secOf = (num) => (M.sec || []).find((q) => num >= q[1] && num <= q[2]);
  const partsOf = (r) => PARTS.filter(([k]) => (k === 'nw' || k === 'rb' ? r[k] : r[k]?.length)).map(([k, t]) => ({ k, t, rs: k === 'nw' || k === 'rb' ? [r[k]] : r[k] }));

  function verses(rs) {
    const E = errs();
    let last = null;
    return rs.map(([x, y]) => {
      let h = '';
      for (let i = x; i <= y; i++) {
        const [n, a, b] = Vs[i - 1], sc = secOf(n);
        if (sc && sc !== last) { h += `<h3 class="tmm-sec">${esc(sc[0])}</h3>`; last = sc; }
        const cl = (j) => { const e = E[`${c.m}:${n}:${j}`]; return e ? ` tm-${e.t}` : ''; };
        h += `<div class="tmm-b" data-n="${n}"><span class="tmm-n">${ar(n)}</span><span class="tmm-h${cl(0)}" data-j="0">${esc(a)}</span><span class="tmm-h${cl(1)}" data-j="1">${esc(b)}</span></div>`;
      }
      return `<div class="tmm-run">${h}</div>`;
    }).join('');
  }

  function draw() {
    const r = rows[ri];
    if (!r) { root.innerHTML = '<p class="meta">لا ورد في الخطة.</p>'; return; }
    const k = ymd(r.date), done = load(KEY, {}), parts = partsOf(r);
    const eo = errOrd();
    if (eo.length) parts.push({ k: 'err', t: 'مواضع الخطأ', rs: eo.map((i) => [i, i]), err: true });
    if (!parts.some((x) => x.k === V.part)) V.part = parts[0]?.k;
    const part = parts.find((x) => x.k === V.part), isT = k === today;
    root.innerHTML = `
      <h2 class="tmm-t">${esc(M.t)}${M.a ? ` <small>${esc(M.a)}</small>` : ''}</h2>
      <div class="tm-day">
        <button type="button" class="tm-nav" data-go="-1" ${ri ? '' : 'disabled'} aria-label="اليوم السابق">›</button>
        <div><b>${isT ? 'ورد اليوم' : k < today ? 'ورد سابق' : 'ورد قادم'}</b> · ${DAYS[r.date.getDay()]} ${fmtH.format(r.date)}${r.rest ? ' · يوم مراجعة' : ''}${r.round ? ` · الختمة ${ar(r.round)}` : ''}
          ${isT ? '' : ` <button type="button" class="tm-link" data-go="0">إلى اليوم</button>`}</div>
        <button type="button" class="tm-nav" data-go="1" ${ri < rows.length - 1 ? '' : 'disabled'} aria-label="اليوم التالي">‹</button>
      </div>
      <div class="tm-parts" role="tablist">${parts.map((x) => `
        <button type="button" role="tab" data-part="${x.k}" aria-selected="${x.k === V.part}" class="${!x.err && (done[`${k}:${x.k}`] || done[k]) ? 'ok' : ''}">
          <b>${x.t}</b><small>${amount(x.rs)}</small><small>${x.err ? 'تعود إليها حتى تتقنها' : esc(lab(x.rs))}</small></button>`).join('')}</div>
      <div class="tm-bar">
        ${part?.err ? '' : `<label class="tm-ck"><input type="checkbox" data-done ${done[`${k}:${V.part}`] || done[k] ? 'checked' : ''}> أتممتُ ${part?.t || ''}</label>`}
        <button type="button" class="tm-hide" aria-pressed="${V.hide}" data-hide>إخفاء للاختبار</button>
        <button type="button" class="tm-hide" aria-pressed="${V.mark}" data-mark>تعليم الأخطاء</button>
        <a class="tm-link" href="${D.base}تعاهد/#تكرار">عدّاد التكرار</a>
        <span class="meta">${V.mark ? 'اضغط الشطر: مرة «خطأ» (أحمر)، ومرتين «تردد» (برتقالي)، وثالثة تمحوه.' : V.hide ? 'اضغط الشطر ليظهر، أو رقم البيت ليظهر البيت كله.' : ''}</span>
      </div>
      <div class="tm-rec"></div>
      <div class="tmm${V.hide ? ' tm-hid' : ''}">${part ? verses(part.rs) : ''}</div>`;
    V.rec?.stop();
    V.rec = createRecorder($('.tm-rec', root), { getKey: () => `m:${c.m}:${k}:${V.part}` });
    V.rec.draw();
  }
  root.addEventListener('click', (e) => {
    const t = e.target;
    const go = t.closest('[data-go]');
    if (go) { const g = +go.dataset.go; if (g === 0) { const i = rows.findIndex((r) => ymd(r.date) >= today); ri = i < 0 ? ri : i; } else ri = Math.min(Math.max(0, ri + g), rows.length - 1); V.part = ''; return draw(); }
    const pt = t.closest('[data-part]'); if (pt) { V.part = pt.dataset.part; return draw(); }
    if (t.closest('[data-hide]')) { V.hide = !V.hide; if (V.hide) V.mark = false; return draw(); }
    if (t.closest('[data-mark]')) { V.mark = !V.mark; if (V.mark) V.hide = false; return draw(); }
    const h = t.closest('.tmm-h'), b = t.closest('.tmm-b');
    if (V.mark && h) {
      const E = errs(), id = `${c.m}:${b.dataset.n}:${h.dataset.j}`, cur = E[id]?.t;
      if (!cur) E[id] = { t: 'e', at: Date.now() }; else if (cur === 'e') E[id] = { t: 'h', at: Date.now() }; else delete E[id];
      save(ERR_K, E);
      h.classList.remove('tm-e', 'tm-h'); if (E[id]) h.classList.add(`tm-${E[id].t}`);
      return;
    }
    if (V.hide && h) { h.classList.add('tm-show'); return; }
    if (V.hide && t.closest('.tmm-n')) b.querySelectorAll('.tmm-h').forEach((x) => x.classList.add('tm-show'));
  });
  root.addEventListener('change', (e) => {
    if (!e.target.matches('[data-done]')) return;
    const r = rows[ri], k = ymd(r.date), d = load(KEY, {}), parts = partsOf(r);
    if (e.target.checked) d[`${k}:${V.part}`] = 1;
    else { delete d[`${k}:${V.part}`]; delete d[k]; }
    if (parts.every((x) => d[`${k}:${x.k}`])) d[k] = 1;
    save(KEY, d);
    const next = parts.find((x) => !d[`${k}:${x.k}`] && !d[k]);
    if (e.target.checked && next) V.part = next.k;
    draw();
  });
  draw();
}
