// تعاهد: الواجهة. خطة القرآن، وخطة المتون، وعدّاد التكرار. كل شيء محفوظ في المتصفح (localStorage)،
// ويُرسل رابطًا يحمل الخطة. يُنقل إلى الحساب حين تُفعَّل الحسابات (المرحلة الثانية).
import { build, ranges, size, ar, quranPlan, runs, defQ, hash, doneKey } from './plan.js';
import { audioEngine, playCfg } from './player.js';

const $ = (s, r = document) => r.querySelector(s);
const esc = (s) => String(s ?? '').replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));
const load = (k, d) => { try { return JSON.parse(localStorage.getItem(k)) ?? d; } catch { return d; } };
const save = (k, v) => localStorage.setItem(k, JSON.stringify(v));
const enc = (s) => { let x = ''; for (const c of new TextEncoder().encode(s)) x += String.fromCharCode(c); return btoa(x).replace(/\+/g, '-').replace(/\//g, '_').replace(/=+$/, ''); };
const dec = (s) => new TextDecoder().decode(Uint8Array.from(atob(s.replace(/-/g, '+').replace(/_/g, '/')), (c) => c.charCodeAt(0)));
const clamp = (x, a, b) => Math.min(Math.max(a, Math.round(+x || 0)), b);
const today = () => { const d = new Date(); return `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-${String(d.getDate()).padStart(2, '0')}`; };
const ymd = (d) => `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-${String(d.getDate()).padStart(2, '0')}`;

const DAYS = ['الأحد', 'الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت'];
const fmtH = new Intl.DateTimeFormat('ar-SA-u-ca-islamic-umalqura-nu-arab', { day: 'numeric', month: 'long' });
const fmtHY = new Intl.DateTimeFormat('ar-SA-u-ca-islamic-umalqura-nu-arab', { day: 'numeric', month: 'long', year: 'numeric' });
const fmtG = new Intl.DateTimeFormat('ar-u-nu-arab', { day: 'numeric', month: 'numeric' });
const cn = (n, w) => (n === 1 ? w[0] : n === 2 ? w[1] : `${ar(n)} ${n % 100 >= 3 && n % 100 <= 10 ? w[2] : w[3]}`);
const YAWM = ['يوم واحد', 'يومان', 'أيام', 'يومًا'];

export function start(root) {
  const D = JSON.parse($('#td-data').textContent); // {U, names, juz, base}
  const U = D.U, NAMES = D.names, BASE = D.base;
  const T = { mutun: null, text: {}, page: {} };

  // ——— الإعدادات ———
  const defM = () => ({ m: '', from: 1, to: 0, n: 3, rk: 3, ru: 'd', rv: 10, rs: '', pv: '', days: [1, 1, 1, 1, 1, 0, 1], off: 'rest', start: today(), fin: 0, who: '' });
  const S = { tab: 'q', q: { ...defQ(), ...load('taahud.q', {}) }, m: { ...defM(), ...load('taahud.m', {}) } };
  if (!localStorage.getItem('taahud.q')) save('taahud.q', S.q); // يثبت تاريخ البدء من أول زيارة

  // ——— القرآن: الوحدات ونصوصها ———
  const half = (u) => (u[1] === 1 ? ' أعلاه' : u[1] === 2 ? ' أسفله' : '');
  const place = (s, a) => `${NAMES[s]} ${ar(a)}`;
  const qRuns = runs;
  function qLabel(rs, order) {
    const runs = qRuns(rs, order);
    if (!runs.length) return null;
    return runs.map(([i, j]) => {
      const u = U[i], v = U[j];
      const pg = i === j ? `الوجه ${ar(u[0])}${half(u)}` : u[0] === v[0] ? `الوجه ${ar(u[0])}` : `${ar(u[0])}${u[1] === 2 ? ' أسفله' : ''} – ${ar(v[0])}${v[1] === 1 ? ' أعلاه' : ''}`;
      const ay = u[2] === v[4] ? `${NAMES[u[2]]} ${ar(u[3])}${u[3] === v[5] ? '' : '–' + ar(v[5])}` : `${place(u[2], u[3])} – ${place(v[4], v[5])}`;
      return { pg: i === j || u[0] === v[0] ? pg : `الأوجه ${pg}`, ay };
    });
  }
  const qPages = (rs, order) => { let n = 0; for (const [i, j] of qRuns(rs, order)) for (let k = i; k <= j; k++) n += U[k][1] ? 0.5 : 1; return n; };
  const pagesTxt = (n) => (n === 0.5 ? 'نصف وجه' : n === 1 ? 'وجه' : n === 2 ? 'وجهان' : Number.isInteger(n) ? `${ar(n)} ${n <= 10 ? 'أوجه' : 'وجهًا'}` : `${ar(n)} وجه`);

  // ——— المتون ———
  async function mutunIdx() {
    if (T.mutun) return T.mutun;
    try { const r = await fetch(`${BASE}تعاهد/mutun/index.json`); T.mutun = r.ok ? await r.json() : []; } catch { T.mutun = []; }
    return T.mutun;
  }
  async function matnText(k) {
    if (!(k in T.text)) { try { const r = await fetch(`${BASE}تعاهد/mutun/${k}.json`); T.text[k] = r.ok ? await r.json() : null; } catch { T.text[k] = null; } }
    return T.text[k];
  }
  const curMatn = () => (T.mutun || []).find((x) => x.k === S.m.m);
  // أرقام الأبيات إلى ترتيبها في المتن (وقد تقفز الأرقام في بعض النسخ)
  const vOrd = (V, n) => { const k = V.findIndex((x) => x[0] >= n); return k < 0 ? V.length + 1 : k + 1; };
  // [أول بيت رقمه >= x، آخر بيت رقمه <= y] بترتيبهما في المتن
  const vRange = (V, x, y) => { const a = vOrd(V, x); let b = a - 1; while (b < V.length && V[b][0] <= y) b++; return [a, b]; };
  function mSetup(c, V) {
    const N = V.length;
    const [a, b0] = vRange(V, c.from || V[0][0], c.to || V[N - 1][0]);
    const pv = ranges(c.pv, V[N - 1][0]).map(([x, y]) => vRange(V, x, y)).filter(([x, y]) => x <= y);
    return { a: Math.min(a, N), b: Math.max(Math.min(a, N), b0), pv, rs: c.rs ? Math.min(vOrd(V, +c.rs), N) : 0 };
  }
  const mLabel = (rs, V, sec) => (rs || []).map(([x, y]) => {
    const s = (sec || []).find((q) => V[x - 1][0] >= q[1] && V[x - 1][0] <= q[2]);
    return { pg: x === y ? `البيت ${ar(V[x - 1][0])}` : `الأبيات ${ar(V[x - 1][0])}–${ar(V[y - 1][0])}`, ay: s ? s[0] : '' };
  });

  // ——— النموذج ———
  const seg = (f, opts, cur) => `<div class="td-seg" data-f="${f}">${opts.map(([v, t]) => `<button type="button" data-v="${v}" aria-pressed="${String(cur) === String(v)}">${t}</button>`).join('')}</div>`;
  const num = (f, v, min, max, ph = '') => `<input class="td-n" type="number" inputmode="numeric" data-f="${f}" value="${esc(v)}" min="${min}" max="${max}" placeholder="${ph}">`;
  const days = (c) => `<div class="td-days" data-f="days">${DAYS.map((d, i) => `<button type="button" data-i="${i}" aria-pressed="${!!c.days[i]}">${d}</button>`).join('')}</div>`;
  const common = (c, unit, rvOpts, rvTxt, only) => `
    ${only ? '' : `<div class="td-row"><label>الربط</label><div>${num('rk', c.rk, 0, 500)} ${seg('ru', [['d', 'أيام سابقة'], ['u', unit]], c.ru)}
      <p class="meta">ما يُقرأ من المحفوظ قبل الجديد مباشرة كل يوم، ليتصل القديم بالجديد. ٠ = بلا ربط.</p></div></div>`}
    <div class="td-row"><label>المراجعة</label><div>${seg('rv', rvOpts, c.rv)}
      <p class="meta">${rvTxt} تدور على المحفوظ كله دورًا بعد دور${only ? '' : '، عدا الربط وجديد اليوم'}.</p>
      <span class="td-inl">تبدأ من ${num('rs', c.rs, 1, 9999, 'أول المحفوظ')}</span></div></div>
    <div class="td-row"><label>أيام الحفظ</label><div>${days(c)}
      <span class="td-inl">وفي غيرها ${seg('off', [['rest', 'راحة'], ['review', 'مراجعة فقط']], c.off)}</span></div></div>
    <div class="td-row"><label>البدء</label><div><input type="date" data-f="start" value="${esc(c.start)}"></div></div>
    ${only ? '' : `<div class="td-row"><label>بعد الإتمام</label><div>${seg('fin', [[0, 'لا شيء'], ...rvOpts.filter(([v]) => +v)], c.fin)}<p class="meta">ختمة تثبيت للمحفوظ كله بهذا المقدار اليومي.</p></div></div>`}
    <div class="td-row"><label>اسم الطالب</label><div><input type="text" data-f="who" value="${esc(c.who)}" placeholder="اختياري، يظهر في الطباعة"></div></div>`;

  function qForm(c) {
    const juz = D.juz.map((p, i) => `<option value="${i + 1}">الجزء ${ar(i + 1)}</option>`).join('');
    const only = c.mode === 'rev';
    const rvOpts = [[0, 'بلا'], [1, 'نصف وجه'], [2, 'وجه'], [4, 'وجهان'], [6, '٣'], [10, '٥'], [20, '١٠'], [40, 'جزء'], ...(only ? [[80, 'جزءان'], [120, '٣ أجزاء']] : [])].filter(([v]) => !only || +v);
    return `<div class="td-form">
      <div class="td-row"><label>الخطة</label><div>${seg('mode', [['hifz', 'حفظ وربط ومراجعة'], ['rev', 'مراجعة فقط (للحافظ)']], c.mode || 'hifz')}</div></div>
      <div class="td-row"><label>الاتجاه</label><div>${seg('dir', [['down', 'من الفاتحة نزولًا'], ['up', 'من الناس صعودًا']], c.dir)}</div></div>
      ${only ? `<div class="td-row"><label>المحفوظ</label><div><input type="text" data-f="pv" value="${esc(c.pv)}" placeholder="القرآن كله، أو أرقام الأوجه مثل: ١-٢٠٠، ٥٨٢-٦٠٤">
        <p class="meta">ما تحفظه وتريد مراجعته. اتركه فارغًا للقرآن كله.</p></div></div>` : `
      <div class="td-row"><label>النطاق</label><div>من الوجه ${num('from', c.from, 1, 604)} إلى ${num('to', c.to, 1, 604)}
        <select data-x="juz"><option value="">أو اختر جزءًا…</option>${juz}<option value="all">القرآن كله</option></select></div></div>
      <div class="td-row"><label>الحفظ اليومي</label><div>${seg('n', [[1, 'نصف وجه'], [2, 'وجه'], [4, 'وجهان'], [6, 'ثلاثة'], [8, 'أربعة'], [10, 'خمسة']], c.n)}</div></div>`}
      ${common(c, 'أنصاف أوجه', rvOpts, 'مقدارها اليومي بالأوجه.', only)}
      ${only ? '' : `<div class="td-row"><label>المحفوظ سابقًا</label><div><input type="text" data-f="pv" value="${esc(c.pv)}" placeholder="أرقام الأوجه، مثل: ٥٨٢-٦٠٤، ١-٢١">
        <p class="meta">يُتخطّى في الحفظ ويدخل في المراجعة.</p></div></div>`}
    </div>`;
  }
  function mForm(c, list, V) {
    const opts = list.map((m) => `<option value="${m.k}"${m.k === c.m ? ' selected' : ''}>${esc(m.t)} (${esc(m.sci)}، ${ar(m.n)} بيتًا)</option>`).join('');
    const last = V ? V[V.length - 1][0] : '';
    return `<div class="td-form">
      <div class="td-row"><label>المتن</label><div><select data-f="m">${opts}</select></div></div>
      <div class="td-row"><label>النطاق</label><div>من البيت ${num('from', c.from, 1, last)} إلى ${num('to', c.to || last, 1, last)}</div></div>
      <div class="td-row"><label>الحفظ اليومي</label><div>${seg('n', [[2, '٢'], [3, '٣'], [5, '٥'], [7, '٧'], [10, '١٠'], [15, '١٥']], c.n)} <span class="td-inl">أو ${num('n', c.n, 1, 200)} بيتًا</span></div></div>
      ${common(c, 'أبيات', [[0, 'بلا'], [5, '٥'], [10, '١٠'], [20, '٢٠'], [30, '٣٠'], [50, '٥٠'], [100, '١٠٠']], 'مقدارها اليومي بالأبيات.')}
      <div class="td-row"><label>المحفوظ سابقًا</label><div><input type="text" data-f="pv" value="${esc(c.pv)}" placeholder="أرقام الأبيات، مثل: ١-٤٠">
        <p class="meta">يُتخطّى في الحفظ ويدخل في المراجعة.</p></div></div>
    </div>`;
  }

  // ——— الخطة والجدول ———
  async function plan(kind) {
    const c = S[kind];
    if (kind === 'q') {
      const { st, p } = quranPlan(U, c, today());
      return { c, p, lab: (r) => qLabel(r, st.order), amount: (r) => pagesTxt(qPages(r, st.order)), st, title: 'خطة حفظ القرآن' };
    }
    const list = await mutunIdx();
    if (!list.length) return null;
    if (!list.some((m) => m.k === c.m)) c.m = list[0].k;
    const M = await matnText(c.m);
    if (!M) return null;
    const st = mSetup(c, M.v);
    const p = build({ ...c, ...st });
    return { c, p, M, lab: (r) => mLabel(r, M.v, M.sec), amount: (r) => `${ar(size(r))} ${size(r) <= 10 && size(r) > 2 ? 'أبيات' : 'بيتًا'}`, st, title: `خطة حفظ ${M.t}` };
  }
  const planKey = (kind) => doneKey(kind, S[kind]);
  const cell = (L) => (L && L.length ? L.map((x) => `<div><b>${esc(x.pg)}</b>${x.ay ? `<small>${esc(x.ay)}</small>` : ''}</div>`).join('') : '<span class="muted">—</span>');

  function sheet(kind, P) {
    const { p, lab } = P, done = load(planKey(kind), {}), t = today();
    if (!p.rows.length) return '<p class="meta">لا شيء في الخطة: تحقّق من النطاق والمحفوظ السابق.</p>';
    const rows = p.rows.map((r, i) => {
      const k = ymd(r.date), isT = k === t;
      const type = r.fin ? 'تثبيت' : r.rest ? 'مراجعة' : ar(r.lesson || i + 1);
      return `<tr class="${isT ? 'today' : ''}${done[k] ? ' done' : ''}" data-i="${i}">
        <td>${type}</td>
        <td>${DAYS[r.date.getDay()]}<small>${fmtH.format(r.date)} · ${fmtG.format(r.date)}</small></td>
        <td>${r.fin ? cell(lab(r.fin)) : cell(r.nw ? lab([r.nw]) : null)}</td>
        <td>${cell(r.rb ? lab([r.rb]) : null)}</td>
        <td>${cell(r.rev ? lab(r.rev) : null)}</td>
        <td class="td-ck"><input type="checkbox" data-done="${k}" ${done[k] ? 'checked' : ''} aria-label="تم"> ${r.nw ? `<button type="button" class="td-rep" data-rep="${i}" title="كرّر هذا المقدار">كرّر</button>` : ''}</td>
      </tr>`;
    }).join('');
    return `<table class="td-t"><thead><tr><th>#</th><th>اليوم</th><th>الحفظ</th><th>الربط</th><th>المراجعة</th><th>تم</th></tr></thead><tbody>${rows}</tbody></table>`;
  }
  function summary(kind, P) {
    const { p, c, amount } = P;
    if (!p.rows.length) return '';
    const first = p.rows.find((r) => r.nw), all = p.rows.filter((r) => r.nw).map((r) => r.nw);
    const done = load(planKey(kind), {}), nd = p.rows.filter((r) => done[ymd(r.date)]).length;
    if (p.perRound) return `<p>مراجعة ${esc(amount(p.rows[0].rev))} كل يوم، فتتم الختمة في <b>${cn(p.perRound, YAWM)}</b>.${nd ? ` أنجزتَ ${cn(nd, YAWM)}.` : ''}</p>${c.who ? `<p class="meta">الطالب: ${esc(c.who)}</p>` : ''}`;
    return `<p><b>${cn(p.study, YAWM)}</b> حفظ${first ? `، الورد ${esc(amount([first.nw]))}` : ''}، ومجموع الجديد ${esc(amount(all))}.
      ينتهي الحفظ ${p.end ? `يوم ${DAYS[p.end.getDay()]} ${fmtHY.format(p.end)}` : ''}.${nd ? ` أنجزتَ ${cn(nd, YAWM)}.` : ''}${p.cap ? ' (الخطة أطول من أن تُعرض كلها.)' : ''}</p>${c.who ? `<p class="meta">الطالب: ${esc(c.who)}</p>` : ''}`;
  }

  // ——— الرسم ———
  const tabs = [['q', 'خطة القرآن'], ['m', 'خطة المتون'], ['r', 'عدّاد التكرار']];
  const TAB_HASH = { q: 'قرآن', m: 'متون', r: 'تكرار' };
  const HASH_TAB = Object.fromEntries(Object.entries(TAB_HASH).map(([k, v]) => [v, k]));
  root.innerHTML = `<div class="td-tabs" role="tablist">${tabs.map(([k, t]) => `<button type="button" role="tab" data-tab="${k}">${t}</button>`).join('')}
    <a class="td-mlink" href="${BASE}تعاهد/مصحف/">مصحف تعاهد ←</a></div>
    <div id="td-body"></div>`;
  const body = $('#td-body', root);

  async function draw() {
    if (S.tab !== 'r') audioOff();
    root.querySelectorAll('[data-tab]').forEach((b) => b.setAttribute('aria-selected', String(b.dataset.tab === S.tab)));
    if (S.tab === 'r') return drawRep();
    const kind = S.tab;
    let formH;
    if (kind === 'q') formH = qForm(S.q);
    else {
      const list = await mutunIdx();
      if (!list.length) { body.innerHTML = '<p class="meta">المتون تُبنى مع أقسام مثابة عند النشر، ولم تُبنَ في هذه النسخة.</p>'; return; }
      if (!list.some((m) => m.k === S.m.m)) S.m.m = list[0].k;
      const M = await matnText(S.m.m);
      formH = mForm(S.m, list, M && M.v);
    }
    body.innerHTML = `<div class="td-grid"><section class="td-side">${formH}</section>
      <section class="td-main"><div class="td-tools">
        <button type="button" data-act="print">طباعة / PDF</button>
        <button type="button" data-act="png">صورة</button>
        <button type="button" data-act="csv">جدول Excel</button>
        <button type="button" data-act="link">نسخ الرابط</button>
        <button type="button" data-act="reset" class="ghost">إعادة الضبط</button>
      </div><div id="td-sum"></div><div id="td-sheet"></div></section></div>`;
    await drawSheet();
  }
  async function drawSheet() {
    const P = await plan(S.tab);
    if (!P) return;
    $('#td-sum', body).innerHTML = `<h2 class="td-print-h">${esc(P.title)}</h2>${summary(S.tab, P)}`;
    $('#td-sheet', body).innerHTML = sheet(S.tab, P);
    const t = $('#td-sheet tr.today', body);
    if (t && !drawSheet.scrolled) { drawSheet.scrolled = true; t.scrollIntoView({ block: 'center' }); }
  }
  const persist = () => save(S.tab === 'q' ? 'taahud.q' : 'taahud.m', S[S.tab]);

  body.addEventListener('click', async (e) => {
    if (S.tab === 'r') return;
    const t = e.target;
    const sb = t.closest('.td-seg button');
    if (sb) {
      const f = sb.parentElement.dataset.f, c = S[S.tab];
      c[f] = isNaN(+sb.dataset.v) ? sb.dataset.v : +sb.dataset.v;
      if (f === 'dir') { c.rs = ''; }
      persist(); return draw();
    }
    const db = t.closest('.td-days button');
    if (db) { const c = S[S.tab]; c.days[+db.dataset.i] = c.days[+db.dataset.i] ? 0 : 1; if (!c.days.some(Boolean)) c.days[+db.dataset.i] = 1; persist(); return draw(); }
    const rep = t.closest('[data-rep]');
    if (rep) {
      const P = await plan(S.tab), r = P.p.rows[+rep.dataset.rep];
      R.src = S.tab === 'q' ? { k: 'q', units: qRuns([r.nw], P.st.order) } : { k: 'm', m: S.m.m, a: r.nw[0], b: r.nw[1] };
      resetCounter(); location.hash = TAB_HASH.r; return;
    }
    const act = t.closest('[data-act]')?.dataset.act;
    if (act === 'print') window.print();
    if (act === 'link') {
      const u = `${location.origin}${location.pathname}#${TAB_HASH[S.tab]}/c${enc(JSON.stringify(S[S.tab]))}`;
      try { await navigator.clipboard.writeText(u); t.textContent = 'نُسخ الرابط'; } catch { prompt('الرابط:', u); }
      setTimeout(() => (t.textContent = 'نسخ الرابط'), 2000);
    }
    if (act === 'reset') { S[S.tab] = S.tab === 'q' ? defQ() : { ...defM(), m: S.m.m }; persist(); draw(); }
    if (act === 'csv') exportCSV(await plan(S.tab));
    if (act === 'png') exportPNG(await plan(S.tab));
  });
  body.addEventListener('change', async (e) => {
    if (S.tab === 'r') return;
    const t = e.target, c = S[S.tab];
    if (t.dataset.done) { const k = planKey(S.tab), d = load(k, {}); if (t.checked) d[t.dataset.done] = 1; else delete d[t.dataset.done]; save(k, d); return drawSheet(); }
    if (t.dataset.x === 'juz') {
      if (t.value === 'all') { c.from = 1; c.to = 604; }
      else if (t.value) { const j = +t.value; c.from = D.juz[j - 1]; c.to = j < 30 ? D.juz[j] - 1 : 604; }
      persist(); return draw();
    }
    const f = t.dataset.f;
    if (!f) return;
    if (f === 'm') { c.m = t.value; c.from = 1; c.to = 0; c.pv = ''; c.rs = ''; persist(); return draw(); }
    c[f] = t.type === 'number' ? (t.value === '' ? '' : +t.value) : t.value;
    if (S.tab === 'q') { c.from = clamp(c.from, 1, 604); c.to = clamp(c.to, c.from, 604); }
    if (f === 'n') c.n = clamp(c.n, 1, 200);
    if (f === 'rk') c.rk = clamp(c.rk, 0, 500);
    persist();
    if (t.type === 'number' || f === 'pv') { t.value = c[f]; return drawSheet(); }
    drawSheet();
  });

  // ——— التصدير ———
  const plain = (L) => (L && L.length ? L.map((x) => x.pg + (x.ay ? ` (${x.ay})` : '')).join('، ') : '');
  function rowsOut(P) {
    return P.p.rows.map((r, i) => [r.fin ? 'تثبيت' : r.rest ? 'مراجعة' : ar(r.lesson || i + 1), DAYS[r.date.getDay()], fmtH.format(r.date), ymd(r.date),
      plain(r.fin ? P.lab(r.fin) : r.nw ? P.lab([r.nw]) : null), plain(r.rb ? P.lab([r.rb]) : null), plain(r.rev ? P.lab(r.rev) : null)]);
  }
  function exportCSV(P) {
    if (!P) return;
    const q = (s) => `"${String(s).replace(/"/g, '""')}"`;
    const csv = [['#', 'اليوم', 'هجري', 'ميلادي', 'الحفظ', 'الربط', 'المراجعة'], ...rowsOut(P)].map((r) => r.map(q).join(',')).join('\r\n');
    dl(new Blob(['﻿' + csv], { type: 'text/csv;charset=utf-8' }), `${P.title}.csv`);
  }
  function dl(blob, name) { const a = document.createElement('a'); a.href = URL.createObjectURL(blob); a.download = name; document.body.append(a); a.click(); a.remove(); setTimeout(() => URL.revokeObjectURL(a.href), 4000); }
  // صورة بمقاس A4 (١٢٤٠×١٧٥٤) لكل ٢٢ يومًا، بخط زين
  async function exportPNG(P) {
    if (!P) return;
    const F = (w, px) => `${w} ${px}px "IBM Plex Sans Arabic", Zain`; // الأرقام الهندية من خط بلكس كما في الصفحة
    await Promise.all([document.fonts.load('28px Zain'), document.fonts.load('bold 28px Zain'), document.fonts.load('28px "IBM Plex Sans Arabic"', '٠١٢٣٤٥٦٧٨٩')]);
    const rows = rowsOut(P), per = 22, W = 1240, H = 1754, pages = Math.ceil(rows.length / per);
    const col = [70, 200, 330, 230, 330]; // # · اليوم · الحفظ · الربط · المراجعة (من اليمين)
    for (let pg = 0; pg < pages; pg++) {
      const cv = document.createElement('canvas'); cv.width = W; cv.height = H;
      const g = cv.getContext('2d'); g.direction = 'rtl'; g.textAlign = 'right'; g.textBaseline = 'middle';
      g.fillStyle = '#fff'; g.fillRect(0, 0, W, H);
      g.fillStyle = '#0F172A'; g.font = F('bold', 44); g.fillText('تعاهد', W - 40, 60);
      g.font = F('bold', 30); g.fillText(P.title + (P.c.who ? ` · ${P.c.who}` : ''), W - 40, 115);
      g.font = F('', 22); g.fillStyle = '#475569'; g.textAlign = 'left'; g.fillText(`مثابة · ${ar(pg + 1)}/${ar(pages)}`, 40, 60); g.textAlign = 'right';
      let y = 170; const rh = (H - 240) / per;
      g.fillStyle = '#0F172A'; g.fillRect(40, y - 24, W - 80, 48); g.fillStyle = '#fff'; g.font = F('bold', 22);
      let x = W - 50; ['#', 'اليوم', 'الحفظ', 'الربط', 'المراجعة'].forEach((h, i) => { g.fillText(h, x, y); x -= col[i]; });
      y += 24;
      rows.slice(pg * per, pg * per + per).forEach((r, k) => {
        if (k % 2) { g.fillStyle = '#F8F7F4'; g.fillRect(40, y, W - 80, rh); }
        g.fillStyle = '#0F172A'; let x2 = W - 50; const cy = y + rh / 2;
        const cells = [r[0], `${r[1]} ${r[2]}`, r[4], r[5], r[6]];
        cells.forEach((t, i) => { g.font = F(i === 2 ? 'bold' : '', 19); clip(g, t || '—', x2, cy, col[i] - 14); x2 -= col[i]; });
        y += rh;
      });
      const blob = await new Promise((res) => cv.toBlob(res, 'image/png'));
      dl(blob, `${P.title}${pages > 1 ? '-' + (pg + 1) : ''}.png`);
    }
  }
  function clip(g, t, x, y, w) {
    // سطران على الأكثر
    const words = String(t).split(' '); const lines = ['']; for (const wd of words) { const tt = (lines[lines.length - 1] + ' ' + wd).trim(); if (g.measureText(tt).width > w && lines[lines.length - 1]) lines.push(wd); else lines[lines.length - 1] = tt; }
    const L = lines.slice(0, 2); if (lines.length > 2) L[1] += '…';
    L.forEach((l, i) => g.fillText(l, x, y + (i - (L.length - 1) / 2) * 24));
  }

  // ——— عدّاد التكرار ———
  const R = { src: load('taahud.rep.src', null), cfg: { mode: 'each', n: 10, inf: false, hide: false, ...load('taahud.rep.cfg', {}) }, st: load('taahud.rep.st', { i: 0, c: 0, all: false, fin: false }), items: [] };
  R.audio = { on: false, msg: '', eng: null };
  // التكرار بصوت القارئ: يقرأ الآية (أو المقدار كله) ثم يعدّ مرة، حتى يتم العدد
  async function audioLoop() {
    const E = (R.audio.eng ||= audioEngine(BASE, NAMES)), pc = playCfg();
    R.audio.msg = '';
    while (R.audio.on && !R.st.fin && R.items.length) {
      const phaseAll = R.cfg.mode === 'all' || R.st.all;
      const idx = phaseAll ? R.items.map((_, i) => i) : [R.st.i];
      let ms = 0;
      for (const i of idx) {
        body.querySelectorAll('.td-it').forEach((el, k) => el.classList.toggle('play', k === i));
        const [s, a] = R.items[i].sa;
        const r = await E.play(pc.rec, s, a, { rate: pc.speed });
        if (r.err) { R.audio.on = false; R.audio.msg = r.err; return drawRep(); }
        if (!r.ok || !R.audio.on) return;
        ms += r.ms;
      }
      if (R.cfg.agap && !(await E.sleep(ms + 400))) return;
      if (!R.audio.on) return;
      step(1);
      await new Promise((res) => setTimeout(res, 60));
    }
    R.audio.on = false; drawRep();
  }
  const audioOff = () => { if (R.audio.on) { R.audio.on = false; R.audio.eng?.stop(); } };
  const saveR = () => { save('taahud.rep.src', R.src); save('taahud.rep.cfg', R.cfg); save('taahud.rep.st', R.st); };
  function resetCounter() { R.st = { i: 0, c: 0, all: false, fin: false }; saveR(); }

  // ورد اليوم: الحفظ الجديد، وفي خطة المراجعة فقط مراجعة اليوم
  async function todaySrc(kind) {
    const P = await plan(kind); if (!P) return null;
    const t = today(), r = P.p.rows.find((x) => ymd(x.date) >= t && (x.nw || (P.p.perRound && x.rev)));
    if (!r) return null;
    if (kind === 'q') return { k: 'q', units: qRuns(r.nw ? [r.nw] : r.rev, P.st.order) };
    return { k: 'm', m: S.m.m, a: r.nw[0], b: r.nw[1] };
  }
  async function loadItems(src) {
    if (!src) return [];
    if (src.k === 'q') {
      const want = []; for (const [i, j] of src.units) for (let k = i; k <= j; k++) want.push(U[k]);
      const out = [];
      for (const u of want) {
        if (!T.page[u[0]]) {
          let j = 1; D.juz.forEach((s, i) => { if (s <= u[0]) j = i + 1; });
          try { Object.assign(T.page, await (await fetch(`${BASE}تعاهد/ج/${j}.json`)).json()); } catch { /* بلا اتصال */ }
          T.page[u[0]] ||= [];
        }
        const key = (s, a) => s * 1000 + a, lo = key(u[2], u[3]), hi = key(u[4], u[5]);
        for (const [s, a, txt] of T.page[u[0]]) if (key(s, a) >= lo && key(s, a) <= hi) out.push({ sa: [s, a], ref: `${NAMES[s]} ${ar(a)}`, html: `${esc(txt)} <span class="td-an">۝${ar(a)}</span>` });
      }
      return out;
    }
    const M = await matnText(src.m); if (!M) return [];
    return M.v.slice(src.a - 1, src.b).map((v) => ({ ref: `البيت ${ar(v[0])}`, html: `<span>${esc(v[1])}</span><span>${esc(v[2])}</span>`, bayt: true }));
  }
  const srcTitle = async (src) => {
    if (!src) return '';
    if (src.k === 'q') return (src.units || []).map(([i, j]) => { const u = U[i], v = U[j]; return u[2] === v[4] ? `${NAMES[u[2]]} ${ar(u[3])}–${ar(v[5])}` : `${place(u[2], u[3])} – ${place(v[4], v[5])}`; }).join('، ');
    const list = await mutunIdx(), m = list.find((x) => x.k === src.m), M = await matnText(src.m);
    return `${m ? m.t : ''}: الأبيات ${ar(M.v[src.a - 1][0])}–${ar(M.v[src.b - 1][0])}`;
  };

  async function drawRep() {
    const list = await mutunIdx();
    R.items = await loadItems(R.src);
    const word = R.items[0]?.bayt ? ['بيت', 'البيت', 'الأبيات'] : ['آية', 'الآية', 'الآيات'];
    const pick = `<div class="td-pick">
      <button type="button" data-src="q">ورد اليوم من خطة القرآن</button>
      ${list.length ? '<button type="button" data-src="m">ورد اليوم من خطة المتون</button>' : ''}
      <details><summary>اختيار آخر</summary>
        <div class="td-inl">القرآن: من الوجه ${num('pf', '', 1, 604)} إلى ${num('pt', '', 1, 604)} <button type="button" data-src="qp">اختر</button></div>
        ${list.length ? `<div class="td-inl">المتن: <select data-x="pm">${list.map((m) => `<option value="${m.k}">${esc(m.t)}</option>`).join('')}</select> من البيت ${num('mf', '', 1, 9999)} إلى ${num('mt', '', 1, 9999)} <button type="button" data-src="mp">اختر</button></div>` : ''}
      </details></div>`;
    const cfg = `<div class="td-cfg">
      <div class="td-row"><label>طريقة التكرار</label><div>${seg('mode', [['each', `كل ${word[0]} وحدها`], ['all', 'المقدار كله'], ['both', `كل ${word[0]} ثم الكل`]], R.cfg.mode)}</div></div>
      <div class="td-row"><label>عدد المرات</label><div>${seg('n', [5, 10, 20, 40, 100, 200].map((x) => [x, ar(x)]), R.cfg.inf ? '' : R.cfg.n)}
        <span class="td-inl">أو ${num('n', R.cfg.inf ? '' : R.cfg.n, 1, 100000)}</span>
        <button type="button" class="td-inf" aria-pressed="${R.cfg.inf}" data-inf>بلا حد</button></div></div>
      <div class="td-row"><label>العرض</label><div><button type="button" class="td-inf" aria-pressed="${R.cfg.hide}" data-hide>إخفاء النص (للتسميع)</button></div></div>
    </div>`;
    if (!R.src || !R.items.length) {
      body.innerHTML = `${pick}<p class="meta">اختر المقدار الذي تكرّره: ورد اليوم من خطتك، أو أي مقدار من القرآن أو المتون.</p>`;
      return;
    }
    const st = R.st, N = R.items.length, target = R.cfg.inf ? Infinity : R.cfg.n;
    const phaseAll = R.cfg.mode === 'all' || st.all;
    const items = R.items.map((it, i) => `<div class="td-it${!phaseAll && i === st.i ? ' cur' : ''}${phaseAll ? ' cur' : ''}${!phaseAll && i < st.i ? ' past' : ''}${it.bayt ? ' bayt' : ''}"><small>${it.ref}</small><div class="td-tx">${it.html}</div></div>`).join('');
    const where = st.fin ? 'أتممتَ التكرار، بارك الله فيك.' : phaseAll ? `${R.cfg.mode === 'both' ? 'الآن ' : ''}المقدار كله` : `${word[1]} ${ar(st.i + 1)} من ${ar(N)}`;
    body.innerHTML = `${pick}<h2 class="td-src">${esc(await srcTitle(R.src))}</h2>${cfg}
      <div class="td-counter${st.fin ? ' fin' : ''}">
        <button type="button" class="td-tap" data-tap aria-label="مرة">${st.fin ? '✓' : `<b>${ar(st.c)}</b><small>${R.cfg.inf ? 'بلا حد' : 'من ' + ar(target)}</small>`}</button>
        <div><p class="td-where">${where}</p>
          <div class="td-tools"><button type="button" data-cnt="-1">رجوع مرة</button><button type="button" data-cnt="next">التالي</button><button type="button" data-cnt="reset" class="ghost">من البداية</button></div>
          ${R.items[0]?.sa ? `<div class="td-tools td-aud"><button type="button" data-aud class="${R.audio.on ? 'on' : ''}">${R.audio.on ? '⏸ إيقاف القارئ' : '▶ بصوت القارئ'}</button>
            <button type="button" class="td-inf" aria-pressed="${!!R.cfg.agap}" data-agap>سكتة للترديد</button></div>` : ''}
          ${R.audio.msg ? `<p class="td-alert">${esc(R.audio.msg)}</p>` : ''}
          <p class="meta">اضغط الدائرة (أو المسافة) بعد كل قراءة${R.items[0]?.sa ? '، أو شغّل القارئ فيعدّ معه وحده (والقارئ وسرعته من إعدادات مصحف تعاهد)' : ''}.</p></div>
      </div>
      <div class="td-items${R.cfg.hide ? ' hide' : ''}">${items}</div>`;
    const cur = $('.td-it.cur', body); if (cur && !phaseAll) cur.scrollIntoView({ block: 'nearest' });
  }
  function step(d) {
    const st = R.st, N = R.items.length, target = R.cfg.inf ? Infinity : R.cfg.n;
    if (st.fin && d !== 'reset') return;
    if (d === 'reset') { resetCounter(); return drawRep(); }
    if (d === -1) { st.c = Math.max(0, st.c - 1); saveR(); return drawRep(); }
    const advance = () => {
      st.c = 0;
      if (R.cfg.mode === 'all' || st.all) { st.fin = true; return; }
      if (st.i < N - 1) st.i++;
      else if (R.cfg.mode === 'both') st.all = true;
      else st.fin = true;
    };
    if (d === 'next') advance();
    else { st.c++; if (st.c >= target) advance(); }
    saveR(); drawRep();
    if (navigator.vibrate) navigator.vibrate(15);
  }
  body.addEventListener('click', async (e) => {
    if (S.tab !== 'r') return;
    const t = e.target;
    if (t.closest('[data-tap]')) return step(1);
    const c = t.closest('[data-cnt]'); if (c) return step(c.dataset.cnt === 'next' ? 'next' : c.dataset.cnt === 'reset' ? 'reset' : -1);
    const sb = t.closest('.td-cfg .td-seg button');
    if (sb) { const f = sb.parentElement.dataset.f; R.cfg[f] = f === 'n' ? +sb.dataset.v : sb.dataset.v; if (f === 'n') R.cfg.inf = false; resetCounter(); saveR(); return drawRep(); }
    if (t.closest('[data-inf]')) { R.cfg.inf = !R.cfg.inf; saveR(); return drawRep(); }
    if (t.closest('[data-hide]')) { R.cfg.hide = !R.cfg.hide; saveR(); return drawRep(); }
    if (t.closest('[data-aud]')) { if (R.audio.on) { audioOff(); return drawRep(); } if (R.st.fin) resetCounter(); R.audio.on = true; await drawRep(); return audioLoop(); }
    if (t.closest('[data-agap]')) { R.cfg.agap = R.cfg.agap ? 0 : 1; saveR(); return drawRep(); }
    const s = t.closest('[data-src]')?.dataset.src;
    if (!s) return;
    let src = null;
    if (s === 'q' || s === 'm') { src = await todaySrc(s); if (!src) { alertMsg('لا ورد لليوم في هذه الخطة. أنشئ الخطة أولًا من تبويبها.'); return; } }
    if (s === 'qp') {
      const f = clamp($('[data-f="pf"]', body).value, 1, 604), to = clamp($('[data-f="pt"]', body).value || f, f, 604);
      const ids = U.map((u, i) => [u, i]).filter(([u]) => u[0] >= f && u[0] <= to).map(([, i]) => i);
      src = { k: 'q', units: [[ids[0], ids[ids.length - 1]]] };
    }
    if (s === 'mp') {
      const k = $('[data-x="pm"]', body).value, M = await matnText(k); if (!M) return;
      const f = +$('[data-f="mf"]', body).value || M.v[0][0], to = +$('[data-f="mt"]', body).value || f;
      const [a, b] = vRange(M.v, f, Math.max(f, to));
      if (a > b) return;
      src = { k: 'm', m: k, a, b };
    }
    audioOff(); R.src = src; resetCounter(); drawRep();
  });
  body.addEventListener('change', (e) => {
    if (S.tab !== 'r') return;
    const t = e.target;
    if (t.closest('.td-cfg') && t.dataset.f === 'n') { if (t.value) { R.cfg.n = clamp(t.value, 1, 100000); R.cfg.inf = false; } resetCounter(); saveR(); drawRep(); }
  });
  document.addEventListener('keydown', (e) => {
    if (S.tab !== 'r' || e.target.closest?.('input,select,textarea,button')) return;
    if (e.code === 'Space' || e.key === 'Enter') { e.preventDefault(); step(1); }
  });
  function alertMsg(t) { const p = document.createElement('p'); p.className = 'td-alert'; p.textContent = t; body.prepend(p); setTimeout(() => p.remove(), 5000); }

  // ——— التبويب من الرابط: #قرآن #متون #تكرار، والخطة المرسلة: #قرآن/c<مرمّز> ———
  function route() {
    const h = decodeURIComponent(location.hash.slice(1));
    const [tab, cfg] = h.split('/');
    S.tab = HASH_TAB[tab] || S.tab;
    if (cfg && cfg[0] === 'c' && S.tab !== 'r') {
      try { S[S.tab] = { ...(S.tab === 'q' ? defQ() : defM()), ...JSON.parse(dec(cfg.slice(1))) }; persist(); } catch { /* رابط تالف */ }
      history.replaceState(null, '', `#${TAB_HASH[S.tab]}`);
    }
    draw();
  }
  root.addEventListener('click', (e) => { const b = e.target.closest('[data-tab]'); if (b) location.hash = TAB_HASH[b.dataset.tab]; });
  addEventListener('hashchange', route);
  route();
}
