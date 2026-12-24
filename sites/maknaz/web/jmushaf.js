'use strict';
// مكنز: مصحف الجمع. صفحة المصحف، ومعها رتب الجمع في كل مقطع منها مرتبةً على الطريقة المختارة،
// يُنتقل بينها رتبةً رتبة، ويُعلَّم في الصفحة ما يُقرأ في كل رتبة من موضع العطف إلى الوقف.
// الترتيب كله من محرك الجمع في tahdir.js (tCompute وjamSegments وjamSteps)، وهنا العرض وحده. الرابط: #jm/<الصفحة>
const JMushaf = (() => {
  const KEY = 'maknaz.jm', REFN = {sh: 'السبع', shd: 'العشر الصغرى', ty: 'العشر الكبرى'};
  // s: المقطع المختار، i: الرتبة، off: من استُبعد من الرواة
  const J = {page: 1, ref: 'shd', m: 'shumus', sb: 'waqf', tn: 0, wf: 0, th: 1, off: [], s: 0, i: 0, seq: 0, segs: [], res: null, ...tLoad(KEY, {})};
  if (!REF[J.ref]) J.ref = 'shd';
  if (!JAM[J.m]) J.m = 'shumus';
  if (!Array.isArray(J.off)) J.off = [];
  const root = () => $('#jm');
  const save = () => tSave(KEY, Object.fromEntries(['page', 'ref', 'm', 'sb', 'tn', 'wf', 'th', 'off'].map(k => [k, J[k]])));
  // تحريرات الطيبة («عمدة العرفان») تُسقط الأوجه الممتنعة، ما دامت «القراءة بالتحريرات» مفتوحة للقارئ
  const thHas = () => J.ref === 'ty' && (!window.mathabaPreview || window.mathabaPreview('tahrirat'));
  const readers = () => { const all = tRiwayat(J.ref), on = all.filter(r => !J.off.includes(r.id)); return on.length > 1 ? on : all; };
  const cfg = (seg, m = J.m) => {
    const o = r => { const i = NASHR_ORD.indexOf(r.qari); return i >= 0 ? i : NASHR_ORD.indexOf(r.rawi); };
    const rs = readers(), l = J.wf ? [...rs].sort((x, y) => o(x) - o(y) || x.id - y.id) : rs;
    return tFix({t: 'jam', ref: J.ref, r: l.map(r => r.id), m, sb: J.sb, tn: J.tn, wf: J.wf, seg, v: 'jam', ...(thHas() && J.th ? {th: 1, thb: 'izmiri_umda'} : {})});
  };
  const listOf = c => c.m === 'harf' ? S => jamHarf(S).flatMap(b => b.groups.map(() => ({keys: b.keys, dk: new Set()})))
    : S => S.steps.map(st => ({keys: S.keys.slice(st.k ? Math.max(0, S.keys.indexOf(st.k)) : 0), dk: st.dk}));

  // الآيات التي في الصفحة كاملةً، ولو ابتدأت الآية قبلها أو انتهت بعدها
  async function pageSeg(p) {
    const ks = ((await pageData(p))?.l || []).flatMap(L => L.k || []).map(w => w.k).filter(Boolean).map(kv);
    if (!ks.length) return null;
    const a = ks[0], b = ks[ks.length - 1];
    return {k: 'ayat', a: [a[0], a[1]], b: [b[0], b[1]]};
  }

  function shell() {
    const seg = (at, o, cur) => `<div class="tseg sm">${Object.entries(o).map(([k, v]) => `<button type="button" data-${at}="${k}" class="${cur === k ? 'on' : ''}" aria-pressed="${cur === k}">${esc(v)}</button>`).join('')}</div>`;
    const flat = J.m === 'ayah' || J.m === 'harf', on = readers();
    return `<div class="jm-top noprint">
        <div class="jm-h"><h1>مصحف الجمع</h1><div class="jm-pg"><button type="button" class="nb" data-go="-1" aria-label="الصفحة السابقة" ${J.page <= 1 ? 'disabled' : ''}>›</button>
          <label class="fld">الصفحة<input type="number" id="jmP" min="1" max="${META.pages}" inputmode="numeric" value="${J.page}"></label><button type="button" class="nb" data-go="1" aria-label="الصفحة التالية" ${J.page >= META.pages ? 'disabled' : ''}>‹</button></div></div>
        <label class="fld jm-su">السورة<select id="jmS">${META.surahs.map(x => `<option value="${x.page}"${x.n === J.segs[0]?.s ? ' selected' : ''}>${ar(x.n)}. ${esc(x.name)}</option>`).join('')}</select></label>
        ${seg('ref', REFN, J.ref)}
        ${thHas() ? `<p class="jm-l">الأوجه</p>${seg('th', {1: 'بتحرير «عمدة العرفان»', 0: 'بلا تحرير'}, String(J.th))}` : ''}
        <p class="jm-l">طريقة الجمع</p>${seg('m', JAM, J.m)}
        <p class="note">${esc(JAM_NOTE[J.m])}</p>
        <details class="tpd"${J.opt ? ' open' : ''} id="jmOpt"><summary>الترتيب والرواة</summary>
          <p class="jm-l">يُبدأ بـ</p>${seg('wf', {0: 'قالون (الترتيب المعهود)', 1: 'ورش (ترتيب ابن الجزري)'}, String(J.wf))}
          ${flat ? '' : `<p class="jm-l">المقطع</p>${seg('sb', {waqf: 'إلى علامة الوقف', ayah: 'الآية كاملة'}, J.sb)}`}
          ${flat || J.m === 'waqf' ? '' : `<label class="tck"><input type="checkbox" id="jmTn" ${J.tn ? 'checked' : ''}> راعِ التناسب في الأوجه إذا تزاحموا على كلمة</label>`}
          <p class="jm-l">الرواة</p><div class="jm-rs">${tRiwayat(J.ref).map(r => `<label><input type="checkbox" data-rw="${r.id}" ${on.includes(r) ? 'checked' : ''}> ${esc(jRawi(r))}</label>`).join('')}</div>
        </details>${jamSrcHTML({m: J.m, tn: J.tn})}</div>`;
  }

  async function draw() {
    const my = ++J.seq; J.busy = 1;
    const el = root(), page = J.page;
    if (!el.querySelector('.jm-w')) el.innerHTML = '<div class="jm-w"><div class="jm-page tmushaf"><div class="loading">جارٍ التحميل…</div></div><div class="jm-side"><div class="jm-form"></div><div class="jm-list"></div></div></div><div class="jm-bar noprint" hidden></div>';
    const seg = await pageSeg(page);
    if (my !== J.seq) return;
    const c = seg && cfg(seg), res = seg && await tCompute(c), d = await pageData(page);
    if (my !== J.seq) return;
    // صفحة المصحف الكوفي بخطها، بلا تلوين للخلاف: يُعلَّم فيها مقطع الجمع ورتبته
    const sv = {picks: S.picks, tariq: S.tariq, matn: S.matn, tajweed: S.tajweed};
    const swap = () => Object.assign(S, {picks: [], tariq: null, tajweed: false});
    swap(); const pf = pageFont(page); Object.assign(S, sv);
    await Promise.all([pf, document.fonts.load('20px "quran-common"', 'header'), document.fonts.load('20px "surah-name-v2"', 'surah001')]);
    if (my !== J.seq) return;
    J.res = res; J.c = c; J.segs = res ? res.segs : [];
    const box = el.querySelector('.jm-page');
    if (box.dataset.p !== String(page)) {
      swap(); box.innerHTML = pageHTML(d, true); Object.assign(S, sv);
      box.dataset.p = page;
      box.querySelectorAll('.pg').forEach(fit);
    }
    const at = new Map(J.segs.flatMap((G, n) => G.keys.map(k => [k, n])));
    box.querySelectorAll('.w[data-k]').forEach(w => {
      const n = at.get(w.dataset.k);
      w.classList.remove('xf', 'xu', 'on');
      w.dataset.g = n ?? ''; w.classList.toggle('jm-none', n === undefined || !J.segs[n].mds.length);
    });
    el.querySelector('.jm-form').innerHTML = shell();
    drawList();
    // المقطع المختار: ما طُلب، أو أول ما فيه خلاف مما أوله في الصفحة
    if (!J.segs[J.s]?.mds.length) J.s = Math.max(0, J.segs.findIndex(G => G.mds.length));
    if (J.last) J.i = Math.max(0, stepsOf(J.s).length - 1);
    J.last = 0; J.busy = 0;
    show(false);
    const w0 = box.querySelector('.w.jm-on');
    box.scrollTop = w0 ? w0.getBoundingClientRect().top - box.getBoundingClientRect().top + box.scrollTop - 120 : 0;
    bind();
    if (page < META.pages) { pageData(page + 1); }
  }
  const stepsOf = n => J.segs[n]?.mds.length ? listOf(J.c)(J.segs[n]) : [];

  function drawList() {
    const q = T.quiz; T.quiz = false;
    const L = root().querySelector('.jm-list');
    L.innerHTML = J.segs.some(G => G.mds.length) ? J.segs.map((G, n) => {
      const t = esc(G.keys.map(k => J.res.words.get(k) || '').join(' ')), where = `<small class="muted">${esc(surahName(G.s))} ${ar(G.a)}</small>`;
      if (!G.mds.length) return `<div class="jm-seg none"><span class="qt">${t}</span> ${where} <small class="muted">لا خلاف فيه</small></div>`;
      const k = stepsOf(n).length;
      return `<details class="jm-seg" data-n="${n}"><summary><span class="qt">${t}</span> ${where} <small class="jm-c">${ar(k)}</small></summary><div class="jm-body">${shumusHTML(J.c, J.res, G)}${thDropHTML(J.c, G)}</div></details>`;
    }).join('') : '<div class="none">لا خلاف بين المختارين في هذه الصفحة.</div>';
    T.quiz = q;
    L.querySelectorAll('.jm-seg[data-n]').forEach(b => b.querySelectorAll('.tshumus li').forEach((li, i) => { li.dataset.i = i; li.tabIndex = 0; }));
  }

  // الرتبة الحاضرة: في القائمة، وفي صفحة المصحف، وفي الشريط
  function show(scroll = true) {
    const el = root(), G = J.segs[J.s], st = stepsOf(J.s), x = st[J.i], bar = el.querySelector('.jm-bar');
    el.querySelectorAll('.jm-page .w').forEach(w => {
      const k = w.dataset.k, on = !!x && x.keys.includes(k);
      w.classList.toggle('jm-in', !!x && w.dataset.g === String(J.s));
      w.classList.toggle('jm-on', on);
      w.classList.toggle('jm-ch', on && x.dk.has(k));
    });
    el.querySelectorAll('.jm-seg[data-n]').forEach(b => {
      const cur = +b.dataset.n === J.s;
      b.open = cur; b.classList.toggle('cur', cur);
      b.querySelectorAll('li[data-i]').forEach(li => { const on = cur && +li.dataset.i === J.i; li.classList.toggle('on', on); if (on) li.setAttribute('aria-current', 'step'); else li.removeAttribute('aria-current'); });
    });
    bar.hidden = !x;
    if (!x) return;
    const li = el.querySelector(`.jm-seg[data-n="${J.s}"] li[data-i="${J.i}"]`);
    bar.innerHTML = `<button type="button" class="nb" data-st="-1" aria-label="الرتبة السابقة">›</button>
      <div class="jm-cur"><small class="muted">الرتبة ${ar(J.i + 1)} من ${ar(st.length)} · ${esc(surahName(G.s))} ${ar(G.a)}</small><div class="tshumus">${li ? li.innerHTML : ''}</div></div>
      <button type="button" class="nb" data-st="1" aria-label="الرتبة التالية">‹</button>`;
    // في الحاسوب القائمة بجانب الصفحة فيُتبع السطر والكلمة معًا، وفي الجوال تبقى الصفحة أمام القارئ والرتبة في الشريط
    if (scroll && li && innerWidth > 900) li.scrollIntoView({block: 'nearest'});
    if (scroll) el.querySelector('.jm-page .w.jm-on')?.scrollIntoView({block: 'nearest'});
  }

  function step(d) {
    if (J.busy) return;  // الصفحة التالية لم تكتمل بعد
    const n = stepsOf(J.s).length;
    if (J.i + d >= 0 && J.i + d < n) { J.i += d; show(); return; }
    let s = J.s + d;
    while (J.segs[s] && !J.segs[s].mds.length) s += d;
    if (J.segs[s]) { J.s = s; J.i = d > 0 ? 0 : stepsOf(s).length - 1; show(); return; }
    turn(d);
  }
  // من آخر الصفحة إلى أول ما بعدها، ومن أولها إلى آخر ما قبلها
  function turn(d, end = d < 0) {
    const p = J.page + d;
    if (p < 1 || p > META.pages) return;
    J.s = 0; J.i = 0; J.end = end; J.busy = 1;
    location.hash = `#jm/${p}`;
  }

  function bind() {
    const f = root().querySelector('.jm-form'), set = fn => { fn(); J.s = 0; J.i = 0; J.opt = !!f.querySelector('#jmOpt')?.open; save(); draw(); };
    for (const k of ['ref', 'm', 'sb']) f.querySelectorAll(`[data-${k}]`).forEach(b => b.onclick = () => { const s = J.s; set(() => { J[k] = b.dataset[k]; if (k === 'ref') J.off = []; }); if (k === 'm') J.s = s; });
    f.querySelectorAll('[data-wf]').forEach(b => b.onclick = () => set(() => { J.wf = +b.dataset.wf; }));
    f.querySelectorAll('[data-th]').forEach(b => b.onclick = () => set(() => { J.th = +b.dataset.th; }));
    f.querySelectorAll('[data-go]').forEach(b => b.onclick = () => turn(+b.dataset.go, false));
    f.querySelector('#jmP').onchange = e => { location.hash = `#jm/${Math.min(Math.max(1, +e.target.value || 1), META.pages)}`; };
    f.querySelector('#jmS').onchange = e => { location.hash = `#jm/${e.target.value}`; };
    f.querySelectorAll('#jmTn').forEach(b => b.onchange = () => set(() => { J.tn = b.checked ? 1 : 0; }));
    f.querySelectorAll('[data-rw]').forEach(b => b.onchange = () => {
      const id = +b.dataset.rw, off = b.checked ? J.off.filter(x => x !== id) : [...J.off, id];
      if (tRiwayat(J.ref).filter(r => !off.includes(r.id)).length < 2) { b.checked = true; return; }  // الجمع لا يكون لأقل من راويين
      set(() => { J.off = off; });
    });
  }

  let ready = false;
  function once() {
    if (ready) return;
    ready = true;
    root().addEventListener('click', e => {
      const st = e.target.closest('[data-st]'), li = e.target.closest('li[data-i]'), sm = e.target.closest('.jm-seg>summary'), w = e.target.closest('.jm-page .w');
      if (st) step(+st.dataset.st);
      else if (li) { J.s = +li.closest('.jm-seg').dataset.n; J.i = +li.dataset.i; show(innerWidth > 900); }
      else if (sm) { e.preventDefault(); const n = +sm.parentNode.dataset.n; if (n === J.s && sm.parentNode.open) { sm.parentNode.open = false; return; } J.s = n; J.i = 0; show(innerWidth > 900); }
      else if (w && w.dataset.g !== '' && J.segs[+w.dataset.g]?.mds.length) { J.s = +w.dataset.g; J.i = 0; show(); }
    });
    document.addEventListener('keydown', e => {
      if (S.view !== 'jm' || e.target.matches('input,select,textarea') || e.ctrlKey || e.metaKey || e.altKey) return;
      if (e.key === 'ArrowLeft') { e.preventDefault(); step(1); } else if (e.key === 'ArrowRight') { e.preventDefault(); step(-1); }
      else if (e.key === 'Enter' && e.target.matches('li[data-i]')) e.target.click();
    });
    let t; addEventListener('resize', () => { clearTimeout(t); t = setTimeout(() => { if (S.view === 'jm') root().querySelectorAll('.pg').forEach(fit); }, 150); });
  }

  async function render(p) {
    once();
    const page = Math.min(Math.max(1, p || J.page || 1), META.pages);
    if (page !== J.page && !J.end) { J.s = 0; J.i = 0; }
    J.page = page; S.page = page; syncNav(); save();
    document.title = `مصحف الجمع، الصفحة ${ar(page)} — مكنز`;
    if (J.end) { J.end = 0; J.last = 1; const g = await pageSeg(page), r = g && await tCompute(cfg(g)); if (r) { J.s = r.segs.length - 1; while (J.s > 0 && !r.segs[J.s].mds.length) J.s--; } }
    await draw();
  }
  return {render};
})();
