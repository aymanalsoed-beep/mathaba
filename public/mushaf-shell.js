// إطار عرض المصحف المشترك في مثابة وأقسامها: يُركَّب على صفحة مصحف أي قسم دون أن يغيّر بياناتها.
// يضيف: الشريط السفلي صفًا واحدًا (الاستماع، ومزلاج الصفحات تحته السورة والجزء والصفحة، والفهرس، ومعها على الحاسوب التقليب والعلامة والتركيز والإعدادات)،
// وفهرس المصحف (السور، الأجزاء، الأحزاب بأرباعها، العلامات، واذهب إلى صفحة أو آية): على اليسار، وعلى الجوال لوح تحت اسم السورة،
// و«أكمل من حيث توقفت»، والعلامات، ووضع التركيز، وعلامات الأرباع (۞) والسجدة في الهامش،
// والتقليب الفوري (mode: 'swap')، والتمرير العمودي، ووجهين متقابلين على الجوال بالعرض، وزر التثبيت.
// الإعداد في window.MSHELL قبل تحميله:
//   base: بادئة رابط الصفحة (/فسر/صفحة/)، ورابط الصفحة base + n + '/'
//   mode: 'swap' تُبدَّل الصفحات في مكانها، أو 'nav' انتقال عادي مع تحميل مسبق
//   pair: وجهان متقابلان (true) أو صفحة واحدة (false)
//   extra: عناصر أخرى تُبدَّل مع الصفحات (مثابة: ['.flow', '.notes'])
//   home: الصفحة الواجهة (تظهر فيها «أكمل من حيث توقفت»)
//   chrome: ما يُخفى في وضع التركيز
//   install: زر التثبيت في الفهرس
//   ext: 'marqum' أو 'maknaz': عارض صفحات القسم نفسه (تطبيق صفحة واحدة) يقلّب به الإطار ويتبعه (EXT أدناه)
//   hide: عناصر تنقل القسم القديمة التي يحلّ الإطار محلها؛ above: شريط ثابت للقسم في الأسفل يعلوه شريط الإطار
//   marks: علامات الأرباع والسجدة (false إن كان القسم يرسمها)
// المفاتيح المحفوظة مشتركة بين الأقسام: mathaba-last، mathaba-marks، mathaba-scroll، mathaba-fihris.
// تزامن المصاحف (mathaba-sync): الافتراضي أن يفتح كل قسم على آخر صفحة قُرئت في أي قسم (mathaba-last)،
// و'own' أن يبقى كل قسم على آخر صفحة قُرئت فيه هو (mathaba-last-<القسم>).
(() => {
  const C = Object.assign({
    mode: 'swap', pair: true, extra: [], home: false, max: 604, install: true, vertical: true,
    root: '/', chrome: '.mth-bar, .yaman, .hdr, .ftr, .vbar, .vnote, .rmeta, .meta, .mbar',
  }, window.MSHELL || {});
  const ROOT = C.root.replace(/\/?$/, '/');
  C.fihris ||= `${ROOT}fihris.json`; C.font ||= `${ROOT}fonts/pages/`;
  const D = document, H = D.documentElement;
  // عارضو الصفحات في مرقوم ومكنز: S وgo وrender من سكربت القسم نفسه (سكربتات عادية، فأسماؤها عامة)
  /* global S, go, goAyah, ayatOf, MUSHAF, ONE */
  const twoExt = () => innerWidth >= 1150 || matchMedia('(orientation: landscape) and (min-width: 640px)').matches;
  const EXT = {
    marqum: {
      page: () => S.page, active: () => true,
      step: (d) => go(S.page + d * (twoExt() ? 2 : 1)),
      go: (n, k) => (k ? goAyah(...k.split(':').map(Number)) : go(n)),
      hook: (cb) => { const o = window.render; window.render = async function (...a) { const r = await o.apply(this, a); cb(); return r; }; },
    },
    maknaz: {
      // قبل أن يبدأ سكربت القسم (S.view فارغة أو على أصلها) يُعرف العرض من الرابط: #p و#w وبلا # مصحف، وما عداها (المتون والأسانيد…) ليس مصحفًا
      page: () => S.page, active: () => /^#?(p\/|w\/|$)/.test(location.hash), marks: () => MUSHAF().glyph,
      step: (d) => go(S.page + d * (twoExt() && !ONE() ? 2 : 1)),  // القراءات في الهامش وجه واحد
      go: (n, k) => {
        if (!k) return go(n);
        const [s, a] = k.split(':').map(Number);
        ayatOf(s).then((ay) => { const x = ay?.a.find((v) => v.n === a); go(x ? x.p : n); }).catch(() => go(n));
      },
      hook: (cb) => {
        const o = window.renderMushaf; window.renderMushaf = async function (...a) { const r = await o.apply(this, a); cb(); return r; };
        addEventListener('hashchange', () => setTimeout(cb, 50));
      },
    },
  };
  const X = C.ext && EXT[C.ext];
  if (C.ext && !X) return;
  H.classList.add('ms-on');
  if (C.hide) { const st = D.createElement('style'); st.textContent = `.ms-on :is(${C.hide}){display:none!important}`; D.head.append(st); }
  const spread = D.querySelector('.spread') || D.querySelector('.pg')?.parentElement;
  if (!spread) return;
  const max = C.max, base = C.base;
  // ملء الشاشة أصلًا على الجوال واللوحي (mushaf-full.js): يُعلَّم الطريق إلى الوجه، ويُخفى ما حوله قبل أول رسم ما أمكن
  spread.classList.add('mf-spread');
  for (let e = spread.parentElement; e && e !== D.body; e = e.parentElement) e.classList.add('mf-path');
  if (matchMedia('(max-width: 900px)').matches && localStorage.getItem('mathaba-full') !== '0' && (!X || X.active()) && getComputedStyle(spread).display !== 'none') H.classList.add('mf');
  const AR = '٠١٢٣٤٥٦٧٨٩';
  const ar = (n) => String(n).replace(/\d/g, (d) => AR[+d]);
  const en = (t) => String(t).replace(/[٠-٩]/g, (d) => AR.indexOf(d)).replace(/[۰-۹]/g, (d) => '۰۱۲۳۴۵۶۷۸۹'.indexOf(d));
  const TWO = '(min-width: 1100px), (orientation: landscape) and (min-width: 640px)';
  const two = () => C.pair && matchMedia(TWO).matches;
  const pairOf = (n) => { if (!C.pair) return [n]; const r = n % 2 ? n : n - 1; return [r, r + 1].filter((x) => x >= 1 && x <= max); };
  const pageUrl = (n) => (C.url ? C.url.replace('{n}', n) : `${base}${n}/`); // url: قالب برابط ذي # في مرقوم ومكنز
  const SEC = { 'مرقوم': 'marqum', 'فسر': 'fasr', 'مكنز': 'maknaz', 'أفنان': 'afnan' }[decodeURIComponent(location.pathname).slice(ROOT.length).split('/')[0]] || 'hub';
  const store = { get: (k, d) => { try { return JSON.parse(localStorage.getItem(k)) ?? d; } catch { return d; } }, set: (k, v) => localStorage.setItem(k, JSON.stringify(v)) };
  const SAJDA = ['7:206', '13:15', '16:50', '17:109', '19:58', '22:18', '22:77', '25:60', '27:26', '32:15', '38:24', '41:38', '53:62', '84:21', '96:19'];
  const urlPage = () => { const m = decodeURIComponent(location.pathname).match(/\/(\d+)\/?$/); return m ? +m[1] : 1; };
  if (X) C.home = !location.hash;
  let p = X ? X.page() : C.page || (C.home ? 1 : urlPage());
  const swap = !X && C.mode === 'swap';
  let vertical = swap && C.vertical && localStorage.getItem('mathaba-scroll') === 'v';
  let moved = !C.home; // في الواجهة لا تُحفظ «آخر قراءة» حتى يتحرك القارئ
  const svg = (d) => `<svg viewBox="0 0 24 24" aria-hidden="true"><path d="${d}"/></svg>`;

  // ---------- الواجهة ----------
  D.body.classList.add('ms-has-bar');
  const ui = D.createElement('div');
  ui.innerHTML = `
  <div class="ms-resume" hidden><span>أكمل من حيث توقفت: <b></b></span><a class="ms-btn" href="#">انتقل</a><button type="button" class="ms-x" aria-label="إخفاء">✕</button></div>
  <nav class="ms-bar" aria-label="التنقل في المصحف">
    <button type="button" class="ms-b ms-lb" data-t="listen" hidden></button>
    <button type="button" class="ms-b" data-go="prev" aria-label="الصفحة السابقة">${svg('M9 5l7 7-7 7')}</button>
    <div class="ms-st-sl"><input type="range" min="1" max="${C.max}" step="1" aria-label="اسحب للانتقال بين الصفحات"><output></output></div>
    <button type="button" class="ms-b" data-go="next" aria-label="الصفحة التالية">${svg('M15 5l-7 7 7 7')}</button>
    <button type="button" class="ms-label" aria-expanded="false" title="فهرس المصحف">${svg('M4 6h16M4 12h16M4 18h10')}<small>الفهرس</small><span hidden></span></button>
    <span class="ms-sep"></span>
    <button type="button" class="ms-b" data-t="mark" aria-pressed="false" title="علامة على هذه الصفحة" aria-label="علامة على هذه الصفحة">${svg('M6 3h12v18l-6-4-6 4z')}</button>
    ${swap && C.vertical ? `<button type="button" class="ms-b" data-t="scroll" style="display:none" aria-pressed="false" title="تمرير الصفحات عموديًا" aria-label="تمرير الصفحات عموديًا">${svg('M12 3v18M7 8l5-5 5 5M7 16l5 5 5-5')}</button>` : ''}
    <button type="button" class="ms-b" data-t="focus" aria-pressed="false" title="وضع التركيز" aria-label="وضع التركيز">${svg('M4 9V4h5M15 4h5v5M20 15v5h-5M9 20H4v-5')}</button>
    <button type="button" class="ms-b" data-t="read" title="إعدادات القراءة" aria-label="إعدادات القراءة">${svg('M4 7h10M18 7h2M4 17h4M12 17h8M14 5v4M8 15v4')}</button>
  </nav>
  <div class="ms-back" hidden></div>
  <aside class="ms-fx" aria-label="فهرس المصحف" aria-hidden="true">
    <div class="ms-fx-h"><h2>فهرس المصحف</h2>
      ${C.install ? `<button type="button" class="ms-inst" hidden>${svg('M12 3v12M7 10l5 5 5-5M5 21h14')}ثبّت التطبيق</button>` : ''}
      <button type="button" class="ms-close" aria-label="إغلاق الفهرس">✕</button></div>
    <form class="ms-go"><input type="search" autocomplete="off" enterkeyhint="go" placeholder="سورة، أو نص آية، أو ٢:٢٥٥، أو رقم صفحة" aria-label="ابحث في نص الآيات أو اذهب إلى صفحة أو آية"><button class="ms-btn" type="submit">اذهب</button></form>
    <div class="ms-tabs" role="tablist">
      <button type="button" role="tab" data-tab="s" aria-selected="true">السور</button><button type="button" role="tab" data-tab="j">الأجزاء</button><button type="button" role="tab" data-tab="q">الأحزاب</button><button type="button" role="tab" data-tab="m">العلامات</button>
    </div>
    <div class="ms-list"><p class="ms-muted">…</p></div>
  </aside>
  ${C.install ? `<dialog class="ms-inst-d" aria-label="ثبّت مثابة على جهازك">
    <h2>ثبّت مثابة على جهازك</h2>
    <p class="ms-muted">تفتح مثابة من أيقونتها كأي تطبيق، بملء الشاشة، وتبقى الصفحات التي قرأتها متاحة بلا إنترنت.</p>
    <div data-os="ios"><h3>على آيفون وآيباد (سفاري)</h3><ol><li>اضغط زر المشاركة <span class="ms-kbd">${svg('M12 3v12M8 7l4-4 4 4M5 11v9h14v-9')}</span> أسفل الشاشة (أو أعلاها في الآيباد).</li><li>اختر «إضافة إلى الشاشة الرئيسية» <span class="ms-kbd">＋</span>، وقد تحتاج أن تمرّر القائمة للأسفل.</li><li>اضغط «إضافة».</li></ol><p class="ms-muted">في متصفح آخر على آيفون، افتح الموقع في سفاري أولًا.</p></div>
    <div data-os="android"><h3>على أندرويد</h3><ol><li>افتح قائمة المتصفح <span class="ms-kbd">⋮</span> أعلى الشاشة.</li><li>اختر «تثبيت التطبيق» أو «إضافة إلى الشاشة الرئيسية».</li></ol></div>
    <div data-os="desktop"><h3>على الحاسوب (كروم أو إيدج)</h3><ol><li>اضغط أيقونة التثبيت في آخر شريط العنوان، أو من قائمة المتصفح اختر «تثبيت مثابة».</li></ol></div>
    <form method="dialog" class="ms-row"><button class="ms-btn">حسنًا</button></form>
  </dialog>` : ''}`;
  D.body.append(...ui.children);
  const $ = (q) => D.querySelector(q);
  const bar = $('.ms-bar'), fx = $('.ms-fx'), back = $('.ms-back'), lbl = $('.ms-label'), list = $('.ms-list'), q = $('.ms-go input');

  // ---------- بيانات الفهرس (السور والأجزاء والأرباع) ----------
  let data = null, tab = 's';
  let tz = null, tzL = null, qv = localStorage.getItem('mathaba-tahzib') === 't' ? 't' : 'r'; // تبويب الأحزاب: الأرباع أو الأثمان أو الخلاف
  const tzP = () => (tzL ||= fetch(`${ROOT}tahzib.json`).then((x) => { if (!x.ok) throw new Error(x.status); return x.json(); }).then((d) => (tz = d)).catch((e) => { tzL = null; throw e; }));
  const SMALL = matchMedia('(max-width: 899px)');
  let seek = false; // الانتقال في القائمة إلى موضع القارئ: عند فتح الفهرس أو تغيير تبويبه، لا مع الكتابة
  const dataP = fetch(C.fihris).then((x) => x.json()).then((d) => (data = d));
  const surahOfPage = (n) => { let s = 1; for (const x of data.s) if (x[3] <= n) s = x[0]; return s; };
  const juzOfPage = (n) => { let j = 1; for (const x of data.j) if (x[1] <= n) j = x[0]; return j; };
  const firstOf = (n) => { let s = surahOfPage(n); while (s > 1 && data.ap[s - 1][0][1] > n) s--; let a = 1; for (const [fa, fp] of data.ap[s - 1]) if (fp <= n) a = fa; return [s, a]; };
  const pageOf = (s, a) => { let pg = data.s[s - 1][3]; for (const [fa, fp] of data.ap[s - 1]) if (fa <= a) pg = fp; return pg; };
  const art = (n) => spread.querySelector(`.pg[data-p="${n}"]`);
  const hdr = (n) => art(n)?.querySelector('.pg-h span')?.textContent || '';
  const hdr2 = (n) => art(n)?.querySelector('.pg-h')?.textContent || '';
  const nameOf = (n) => art(n)?.dataset.sn || hdr(n).replace(/^\s*سورة\s*/, '').trim() || (data ? data.s[surahOfPage(n) - 1][1] : '');
  const juzLabel = (n) => (art(n)?.dataset.j ? ar(art(n).dataset.j) : hdr2(n).match(/الجزء\s*([٠-٩\d]+)/)?.[1] || (data && !X ? ar(juzOfPage(n)) : ''));

  // ---------- الخطوط والصفحات ----------
  const docs = new Map();
  function doc(n) {
    const r = pairOf(n)[0];
    if (!docs.has(r)) docs.set(r, fetch(pageUrl(r)).then((x) => { if (!x.ok) throw new Error(x.status); return x.text(); })
      .then((t) => new DOMParser().parseFromString(t, 'text/html')).catch((e) => { docs.delete(r); throw e; }));
    return docs.get(r);
  }
  const fonts = new Map();
  spread.querySelectorAll('.pg').forEach((x) => fonts.set(+x.dataset.p, D.fonts.load(`20px pg${x.dataset.p}`, 'ﱁ').catch(() => {})));
  function font(n) {
    if (!fonts.has(n)) {
      const f = new FontFace(`pg${n}`, `url('${C.font}p${n}.ttf')`, { display: 'block' });
      D.fonts.add(f); fonts.set(n, f.load().catch(() => {}));
    }
    return fonts.get(n);
  }
  const wait = (ms) => new Promise((r) => setTimeout(r, ms));

  // ملاءمة حجم الخط لعرض الصفحة (علامات الهامش خارج الحساب)
  function fit(pg) {
    const fr = pg.querySelector('.frame, .pf'); if (!fr) return;
    const W = fr.clientWidth - 12;
    fr.style.fontSize = (W / 14) + 'px';
    let worst = 0;
    fr.querySelectorAll('.ln:not(.hdr):not(.bsm):not(.sh):not(.bs)').forEach((ln) => {
      let sum = 0, k = 0;
      for (const c of ln.children) { if (c.classList.contains('ms-dm')) continue; sum += c.getBoundingClientRect().width; k++; }
      if (ln.classList.contains('c')) sum += parseFloat(getComputedStyle(ln).columnGap || 0) * (k - 1);
      worst = Math.max(worst, sum / ln.clientWidth);
    });
    if (worst > 0) fr.style.fontSize = (W / 14 / worst * 0.965) + 'px';
  }
  const fitAll = () => { if (!X) spread.querySelectorAll('.pg').forEach((pg) => { if (pg.offsetParent) fit(pg); }); };
  addEventListener('resize', fitAll);
  // تغيّر عرض المصحف بلا تغيّر النافذة (لوحة الآية عمودًا تُفتح أو تُغلق): يعاد قياس الخط قبل الرسم، فلا تتداخل سطور الوجهين.
  // ومرقوم يقيس صفحاته بدالته fit (app.js)، ومكنز عنده مثل هذا المراقب
  // (العرض بلا الحاشية، لأن مرقوم يُضيَّق مصحفه بحاشيته padding)
  if (spread) { let sw = 0; new ResizeObserver(([e]) => {
    const w = Math.round(e.contentRect.width); if (!w || w === sw) return; sw = w;
    if (!X) fitAll(); else if (typeof window.fit === 'function') spread.querySelectorAll('.pg').forEach((pg) => { if (pg.querySelector('.frame')) window.fit(pg); });
  }).observe(spread); }

  // علامات الهامش: الربع (۞) عند أول كل ربع حزب، و«سجدة» في سطر آية السجدة
  function marks(pg) {
    if (!data || pg.dataset.msm || C.marks === false || (X?.marks && !X.marks())) return;
    pg.dataset.msm = '1';
    const own = pg.querySelector('.ms-dm'); // مرسومة في الصفحة نفسها (مثابة)
    const n = +pg.dataset.p, add = (ln, html) => {
      if (!ln) return;
      let m = ln.querySelector(':scope > .ms-dm');
      if (!m) { m = D.createElement('span'); m.className = `ms-dm${n % 2 ? ' ms-r' : ''}`; m.setAttribute('aria-hidden', 'true'); ln.append(m); }
      m.insertAdjacentHTML('beforeend', html);
    };
    // الكلمة الأولى بمفتاحها (s:a:1) إن حملته الصفحة، وإلا أول كلمة من الآية في صفحتها من الفهرس
    for (const [k, name, qp, s, a] of data.q) {
      const w = pg.querySelector(`.w[data-k="${s}:${a}:1"], .w[data-w="${s}:${a}:1"]`) || (qp === n ? pg.querySelector(`:is(.frame, .pf) .w[data-a="${s}:${a}"]`) : null);
      if (!w) continue;
      if (w.textContent.trim().length > 1) w.classList.add('ms-qw'); // النجمة ملتصقة بالكلمة في خط الصفحة: تُفصل عنها
      if (own) continue;
      // الهامش ضيق: النجمة وحدها للأرباع، ويُكتب أول الحزب وأول الجزء في سطرين (مثل MushafPage.astro)
      const lab = (k - 1) % 4 ? '' : `<small>${(k - 1) % 8 ? `الحزب<br>${ar((k - 1) / 4 + 1)}` : `الجزء<br>${ar((k - 1) / 8 + 1)}`}</small>`;
      add(w.closest('.ln'), `<span title="${name}"><b>۞</b>${lab}</span>`);
    }
    if (own) return;
    for (const k of SAJDA) {
      const ws = pg.querySelectorAll(`:is(.frame, .pf) .w[data-a="${k}"], .frame .w[data-k^="${k}:"]`);
      if (ws.length && (ws[0].dataset.k || pageOf(...k.split(':').map(Number)) <= n)) add(ws[ws.length - 1].closest('.ln'), '<span title="موضع سجدة"><b>۩</b><small>سجدة</small></span>');
    }
  }
  const marksAll = () => dataP.then(() => { spread.querySelectorAll('.pg').forEach(marks); fitAll(); }).catch(() => {});

  // ---------- الشريط والحفظ ----------
  let ringPaint = null; // حلقة الأحزاب في الفهرس (ring) تتبع الصفحة
  const marksList = () => store.get('mathaba-marks', []);
  function label() {
    const sn = nameOf(p), j = juzLabel(p);
    bar.querySelector('.ms-label span').textContent = `${sn ? sn + ' · ' : ''}${j ? `ج${j} · ` : ''}ص${ar(p)}`;
    bar.querySelector('[data-go="prev"]').disabled = p <= 1;
    bar.querySelector('[data-go="next"]').disabled = p >= max;
    bar.querySelector('[data-t="mark"]').setAttribute('aria-pressed', String(marksList().some((m) => m.p === p)));
    ringPaint?.();
  }
  function remember() {
    if (!moved) return; const v = { p, sn: nameOf(p), t: Date.now() }; store.set('mathaba-last', v); store.set(`mathaba-last-${SEC}`, v);
    // «آخر قراءاتي»: موضع واحد لكل سورة، الأحدث أولًا (20 سورة)
    if (v.sn) store.set('mathaba-hist', [{ ...v, sec: SEC }, ...store.get('mathaba-hist', []).filter((x) => x.sn !== v.sn)].slice(0, 20));
  }
  function changed() { dispatchEvent(new CustomEvent('mathaba:spread', { detail: { p } })); }
  function prefetch() {
    const ns = vertical ? [p - 1, p + 1, p + 2] : two() ? [pairOf(p)[0] - 1, pairOf(p)[0] + 2] : [p - 1, p + 1];
    for (const n of ns) if (n >= 1 && n <= max) {
      if (swap) doc(n).catch(() => {});
      else if (!D.querySelector(`link[rel=prefetch][href="${pageUrl(n)}"]`)) { const l = D.createElement('link'); l.rel = 'prefetch'; l.href = pageUrl(n); D.head.append(l); }
      pairOf(n).forEach(font);
    }
  }
  async function syncExtra(n) {
    if (!C.extra.length) return;
    const d = await doc(n);
    for (const sel of C.extra) { const t = D.querySelector(sel), s = d.querySelector(sel); if (t && s) t.innerHTML = s.innerHTML; }
  }

  // ---------- التقليب ----------
  async function show(n, { push = true, ayah = null } = {}) {
    n = Math.min(max, Math.max(1, n));
    if (X) { moved = true; X.go(n, ayah); return; }
    if (!swap) { location.href = pageUrl(n) + (ayah ? `#${ayah}` : ''); return; }
    const pr = pairOf(n);
    const have = pr.every((x) => art(x)) && spread.querySelectorAll('.pg').length === pr.length;
    if (!have) {
      let d;
      try { d = await doc(n); } catch { location.href = pageUrl(n) + (ayah ? `#${ayah}` : ''); return; }
      await Promise.race([Promise.all(pr.map(font)), wait(2500)]);
      spread.replaceChildren(...pr.map((x) => D.importNode(d.querySelector(`.pg[data-p="${x}"]`), true)));
      for (const sel of C.extra) { const t = D.querySelector(sel), s = d.querySelector(sel); if (t && s) t.innerHTML = s.innerHTML; }
      D.title = d.title;
    }
    spread.querySelectorAll('.pg').forEach((x) => x.classList.toggle('cur', +x.dataset.p === n));
    p = n; moved = true;
    if (push) history.pushState({ p: n }, '', pageUrl(n) + (ayah ? `#${ayah}` : ''));
    fitAll(); marksAll(); label(); remember(); changed(); prefetch();
    const top = spread.getBoundingClientRect().top;
    if (top < 0 || top > innerHeight) spread.scrollIntoView({ block: 'start' });
    if (ayah) focusAyah(ayah);
  }
  let hook = null; // عرض «المصحف مع التفسير» (mushaf-read.js) يتولى التنقل ما دام ظاهرًا
  function step(dir) {
    if (hook?.step?.(dir)) return;
    if (X) { moved = true; return X.step(dir); }
    if (vertical) return goV(p + dir);
    if (two()) { const r = pairOf(p)[0]; return show(dir > 0 ? r + 2 : r - 1); }
    show(p + dir);
  }
  function goTo(n, ayah) { q.value = ''; renderFx(); closeFx(); if (hook?.go?.(n, ayah)) return; if (vertical) return goV(n, ayah); show(n, { ayah }); }
  // الانتقال إلى صفحة أو آية من خارج الإطار (الاستماع في المصحف: components/Listen.astro)
  if (!X) window.mathabaGo = (n, k) => (pagesHere().includes(n) ? (k && focusAyah(k)) : goTo(n, k));
  function focusAyah(k) {
    const ws = spread.querySelectorAll(`:is(.frame, .pf) .w[data-a="${k}"]`);
    ws.forEach((w) => { w.classList.remove('ms-flash'); void w.offsetWidth; w.classList.add('ms-flash'); });
    ws[0]?.scrollIntoView({ block: 'center', behavior: 'smooth' });
  }

  // ---------- التمرير العمودي ----------
  let io = null, onScroll = null, loading = false;
  const pagesHere = () => [...spread.querySelectorAll('.pg')].map((x) => +x.dataset.p);
  async function insertPage(n, before) {
    if (n < 1 || n > max || art(n)) return;
    const d = await doc(n);
    await Promise.race([font(n), wait(2500)]);
    if (art(n)) return;
    const a = D.importNode(d.querySelector(`.pg[data-p="${n}"]`), true);
    a.classList.remove('cur');
    if (before) { const h0 = H.scrollHeight; spread.prepend(a); fit(a); scrollBy(0, H.scrollHeight - h0); }
    else { spread.append(a); fit(a); }
    marks(a); io?.observe(a);
  }
  async function edges() {
    if (loading || !vertical) return;
    loading = true;
    try {
      const ps = pagesHere(), r = spread.getBoundingClientRect();
      if (r.bottom < innerHeight * 3) await insertPage(Math.max(...ps) + 1, false);
      if (r.top > -innerHeight * 2) await insertPage(Math.min(...ps) - 1, true);
    } catch {}
    loading = false;
  }
  function enterV() {
    spread.classList.add('ms-vert');
    spread.querySelectorAll('.pg').forEach((x) => x.classList.remove('cur'));
    io = new IntersectionObserver((es) => {
      for (const e of es) if (e.isIntersecting) {
        const n = +e.target.dataset.p;
        if (n !== p) { p = n; moved = true; history.replaceState({ p: n }, '', pageUrl(n)); label(); remember(); }
      }
      edges();
    }, { rootMargin: '-50% 0px -50% 0px' });
    spread.querySelectorAll('.pg').forEach((x) => io.observe(x));
    onScroll = () => edges(); addEventListener('scroll', onScroll, { passive: true });
    fitAll(); edges(); changed();
    art(p)?.scrollIntoView({ block: 'start' });
  }
  function leaveV() {
    io?.disconnect(); io = null; removeEventListener('scroll', onScroll);
    spread.classList.remove('ms-vert');
    const keep = pairOf(p);
    spread.querySelectorAll('.pg').forEach((x) => { if (!keep.includes(+x.dataset.p)) x.remove(); });
    show(p, { push: false }); syncExtra(p).catch(() => {});
  }
  async function goV(n, ayah) {
    n = Math.min(max, Math.max(1, n));
    if (!art(n)) {
      const ps = pagesHere();
      if (n === Math.max(...ps) + 1) await insertPage(n, false);
      else if (n === Math.min(...ps) - 1) await insertPage(n, true);
      else {
        const d = await doc(n); await Promise.race([font(n), wait(2500)]);
        const x = D.importNode(d.querySelector(`.pg[data-p="${n}"]`), true); x.classList.remove('cur');
        io?.disconnect(); spread.replaceChildren(x); fit(x); marks(x); io?.observe(x);
      }
    }
    p = n; moved = true; history.replaceState({ p: n }, '', pageUrl(n)); label(); remember();
    art(n)?.scrollIntoView({ block: 'start', behavior: 'smooth' });
    syncExtra(n).catch(() => {});
    if (ayah) setTimeout(() => focusAyah(ayah), 400);
    edges();
  }
  const sbtn = bar.querySelector('[data-t="scroll"]');
  sbtn?.addEventListener('click', () => {
    vertical = !vertical; localStorage.setItem('mathaba-scroll', vertical ? 'v' : 'h');
    sbtn.setAttribute('aria-pressed', String(vertical));
    vertical ? enterV() : leaveV();
  });

  // ---------- العلامات و«أكمل من حيث توقفت» ----------
  bar.querySelector('[data-t="mark"]').addEventListener('click', () => {
    let m = marksList();
    if (m.some((x) => x.p === p)) m = m.filter((x) => x.p !== p);
    else { m.unshift({ p, sn: nameOf(p), t: Date.now() }); m = m.slice(0, 60); }
    store.set('mathaba-marks', m); label();
    if (tab === 'm') renderFx();
  });
  const own = localStorage.getItem('mathaba-sync') === 'own';
  const last = store.get(own ? `mathaba-last-${SEC}` : 'mathaba-last', null);
  // فتح المصحف بلا صفحة محددة: ينتقل إلى آخر موضع مباشرة (من أي قسم، أو من هذا القسم إن اختار القارئ ذلك)
  if (C.home && (!X || X.active()) && last && last.p > 1 && last.p <= max && last.p !== p) setTimeout(() => goTo(last.p), 0);
  else if (C.home && last && last.p > 2 && last.p <= max) {
    const box = $('.ms-resume');
    box.querySelector('b').textContent = `${last.sn ? `سورة ${last.sn}، ` : ''}الصفحة ${ar(last.p)}`;
    const a = box.querySelector('a'); a.href = pageUrl(last.p);
    a.onclick = (e) => { e.preventDefault(); box.hidden = true; goTo(last.p); };
    box.querySelector('.ms-x').onclick = () => { box.hidden = true; };
    box.hidden = false;
  }

  // ---------- وضع التركيز ----------
  const fbtn = bar.querySelector('[data-t="focus"]');
  const chrome = D.createElement('style'); chrome.textContent = `.ms-focus :is(${C.chrome}){display:none!important}`; D.head.append(chrome);
  // على الكمبيوتر: الوجهان وحدهما بارتفاع الشاشة، وعلامة الخروج ظاهرة، والشريطان يظهران إذا قرب المؤشر من طرف الشاشة
  const fx0 = D.createElement('button'); fx0.type = 'button'; fx0.className = 'ms-fexit'; fx0.textContent = '✕';
  fx0.title = 'الخروج من وضع التركيز'; fx0.setAttribute('aria-label', fx0.title); fx0.onclick = () => setFocus(false); D.body.append(fx0);
  const focused = () => H.classList.contains('ms-focus');
  const visible = (e) => e.offsetParent !== null;
  // عرض الوجه الذي يجعل خمسة عشر سطرًا بارتفاع الشاشة، فلا يتغير الحجم بين صفحة قصيرة وتامة
  let sizing = 0;
  function focusSize() {
    if (!focused() || !spread || !visible(spread) || H.classList.contains('ms-zoom')) return;
    const refit = () => { if (!X) fitAll(); else if (typeof window.fit === 'function') spread.querySelectorAll('.pg').forEach((g) => { if (g.querySelector('.frame')) window.fit(g); }); };
    const pg = [...spread.querySelectorAll('.pg')].find((g) => visible(g) && g.querySelector('.ln')); if (!pg) return;
    const fr = pg.querySelector('.frame, .pf'), hm = spread.classList.contains('hm-on');
    const n = spread.classList.contains('ms-vert') || hm ? 1 : [...spread.querySelectorAll(':scope > .pg')].filter(visible).length;
    const cs = getComputedStyle(spread), room = (spread.clientWidth - parseFloat(cs.paddingLeft) - parseFloat(cs.paddingRight) - (hm ? 340 : 0)) / n;
    H.classList.add('ms-fm'); // القياس بلا مدّ الوجه إلى طول الشاشة
    let w = Math.min(room, 600);
    const rows = +pg.dataset.p <= 2 ? 11 : 15; // الفاتحة وأول البقرة ثمانية أسطر، فتُكبَّر
    for (let i = 0; i < 4; i++) {
      H.style.setProperty('--ms-fw', `${Math.floor(w)}px`); refit();
      const k = pg.offsetHeight / (mthBox(pg).height || 1), line = Math.max(0, ...[...fr.querySelectorAll('.ln:not(.hdr):not(.bsm):not(.sh):not(.bs)')].map((l) => mthBox(l).height)) * k;
      const rest = pg.offsetHeight - fr.clientHeight + 16, high = innerHeight / (pg.getBoundingClientRect().height / pg.offsetHeight || 1);
      if (!line) break;
      w = Math.max(Math.min(300, room), Math.min(room, w * (high - rest - 6) / (rows * line)));
    }
    H.style.setProperty('--ms-fw', `${Math.floor(w)}px`); refit();
    H.classList.remove('ms-fm');
  }
  const focusSoon = () => { if (!focused()) return; cancelAnimationFrame(sizing); sizing = requestAnimationFrame(focusSize); };
  addEventListener('resize', focusSoon);
  if (spread) { new ResizeObserver(focusSoon).observe(spread); new MutationObserver(focusSoon).observe(spread, { childList: true }); }
  let barT = 0;
  const showBars = (ms) => { H.classList.add('ms-fui'); clearTimeout(barT); barT = setTimeout(function hide() {
    if (D.querySelector('.ms-bar:hover, .mf-tools:hover, .ms-bar :focus-visible, .ms-fx.open')) { barT = setTimeout(hide, 800); return; }
    H.classList.remove('ms-fui');
  }, ms); };
  addEventListener('mousemove', (e) => { if (focused() && (e.clientY > innerHeight - 90 || e.clientY < 60)) showBars(1200); }, { passive: true });
  function setFocus(on) {
    H.classList.toggle('ms-focus', on); fbtn.setAttribute('aria-pressed', String(on));
    if (on && H.requestFullscreen && D.fullscreenEnabled && !D.fullscreenElement) H.requestFullscreen().catch(() => {});
    if (!on && D.fullscreenElement) D.exitFullscreen().catch(() => {});
    if (on) { closeFx(true); scrollTo(0, 0); showBars(3000); }
    else { clearTimeout(barT); H.classList.remove('ms-fui'); H.style.removeProperty('--ms-fw'); if (docked()) openFx(); }
    setTimeout(() => { fitAll(); focusSize(); }, 60);
  }
  fbtn.addEventListener('click', () => setFocus(!H.classList.contains('ms-focus')));
  D.addEventListener('fullscreenchange', () => { if (!D.fullscreenElement && H.classList.contains('ms-focus')) setFocus(false); });

  // ---------- الفهرس ----------
  const DOCK = matchMedia('(min-width: 1400px)');
  // مع لوحة الآية عمودًا ثابتًا (mathaba-panel = dock) لا يُثبَّت الفهرس عمودًا ثانيًا
  const docked = () => DOCK.matches && !H.classList.contains('ms-focus') && localStorage.getItem('mathaba-fihris') !== '0' && localStorage.getItem('mathaba-panel') !== 'dock';
  // الفهرس المثبّت يبدأ تحت رأس الموقع ما دام ظاهرًا (والرأس الملتصق يبقى فوقه)،
  // وتحت شريط القسم الملتصق إن كان للقسم شريط (data-ms-top، كشريط مكنز)
  let raf = 0;
  // header.hdr لا .hdr وحدها: سطر رأس الصفحة في المصحف (div.ln.hdr) يحمل الصنف نفسه، فكان الفهرس يبدأ تحته
  // في أول الصفحة (فيظهر قصيرًا قرب الأسفل) وتحت رأس الموقع بعد التمرير.
  const hdrH = () => { raf = 0; const b = [...D.querySelectorAll('header.hdr, [data-ms-top]')].map(h => mthBox(h).bottom); H.style.setProperty('--ms-top', `${Math.max(0, ...b)}px`); };
  hdrH(); addEventListener('resize', hdrH); addEventListener('scroll', () => { if (!raf) raf = requestAnimationFrame(hdrH); }, { passive: true });
  function openFx() {
    fx.classList.add('open'); fx.setAttribute('aria-hidden', 'false'); lbl.setAttribute('aria-expanded', 'true');
    D.body.classList.toggle('ms-docked', docked()); back.hidden = docked(); H.classList.add('ms-fxon'); seek = true;
    dataP.then(renderFx).catch(() => { list.innerHTML = '<p class="ms-muted">تعذّر تحميل الفهرس.</p>'; });
    setTimeout(fitAll, 60);
  }
  function closeFx(force) {
    if (!force && docked()) return; // المثبّت بجانب المصحف يبقى
    fx.classList.remove('open'); fx.setAttribute('aria-hidden', 'true'); lbl.setAttribute('aria-expanded', 'false');
    D.body.classList.remove('ms-docked'); H.classList.remove('ms-fxon'); back.hidden = true;
    setTimeout(fitAll, 60);
  }
  const userToggle = (open) => { if (DOCK.matches && !focused()) localStorage.setItem('mathaba-fihris', open ? '1' : '0'); open ? openFx() : closeFx(true); };
  lbl.addEventListener('click', () => userToggle(!fx.classList.contains('open')));
  $('.ms-close').onclick = () => userToggle(false);
  back.onclick = () => closeFx(true);
  DOCK.addEventListener('change', () => (docked() ? openFx() : closeFx(true)));
  // على الجوال الفهرس لوحة سفلية (mushaf-shell.css): سحبها من رأسها إلى الأسفل يغلقها
  let fy = null;
  $('.ms-fx-h').addEventListener('touchstart', (e) => { fy = e.touches[0].clientY; }, { passive: true });
  $('.ms-fx-h').addEventListener('touchend', (e) => { if (fy != null && e.changedTouches[0].clientY - fy > 60 && !DOCK.matches) closeFx(true); fy = null; });
  if (docked()) openFx();

  // «قبل ٤٦ ثانية»، «قبل ٣ أيام»…
  function ago(t) {
    const d = Math.max(0, (Date.now() - t) / 1000);
    const u = d < 60 ? [d, 'ثانية', 'ثانيتين', 'ثوانٍ'] : d < 3600 ? [d / 60, 'دقيقة', 'دقيقتين', 'دقائق'] : d < 86400 ? [d / 3600, 'ساعة', 'ساعتين', 'ساعات']
      : d < 2592000 ? [d / 86400, 'يوم', 'يومين', 'أيام'] : [d / 2592000, 'شهر', 'شهرين', 'أشهر'];
    const n = Math.max(1, Math.floor(u[0]));
    return `قبل ${n === 1 ? u[1] : n === 2 ? u[2] : n <= 10 ? `${ar(n)} ${u[3]}` : `${ar(n)} ${u[1]}`}`;
  }
  const strip = (t) => en(t).replace(/[ً-ٰٟـ]/g, '').replace(/[أإآٱ]/g, 'ا').replace(/ى/g, 'ي').replace(/ة/g, 'ه').trim();
  function renderFx() {
    if (!data) return;
    fx.querySelectorAll('[data-tab]').forEach((b) => b.setAttribute('aria-selected', String(b.dataset.tab === tab)));
    const v = strip(q.value), nm = (s) => data.s[s - 1][1];
    const row = (pg, main, sub, k) => `<a class="ms-r" href="${pageUrl(pg)}${k ? `#${k}` : ''}" data-p="${pg}"${k ? ` data-k="${k}"` : ''}><span class="ms-m">${main}</span><span class="ms-s">${sub}</span><span class="ms-p">${ar(pg)}</span></a>`;
    let h = '';
    if (v.length > 1 && !/^\d/.test(v)) return renderAyat(v, row);
    const cur = (on) => (on ? ' aria-current="true"' : ''), [cs] = firstOf(p), cq = data.q.reduce((n, x) => (x[2] <= p ? x[0] : n), 1);
    const cell = (pg, k, n, main, sub, on) => `<a class="ms-r ms-c" href="${pageUrl(pg)}${k ? `#${k}` : ''}" data-p="${pg}"${k ? ` data-k="${k}"` : ''}${cur(on)}><i class="ms-n">${ar(n)}</i><span class="ms-m">${main}</span><span class="ms-s">${sub}</span><span class="ms-p">${ar(pg)}</span></a>`;
    if (tab === 's') {
      // رقم صفحة، أو سورة:آية: موضعه أول النتائج
      const am = v.match(/^(\d+)\s*[:：/،,.\s]\s*(\d+)$/), pn = /^\d+$/.test(v) && +v >= 1 && +v <= max ? +v : 0;
      if (am && data.s[am[1] - 1] && am[2] >= 1 && am[2] <= data.s[am[1] - 1][2]) h = row(pageOf(+am[1], +am[2]), `${nm(am[1])} ${ar(am[2])}`, 'اذهب إلى الآية', `${+am[1]}:${+am[2]}`);
      else if (pn) h = row(pn, `الصفحة ${ar(pn)}`, `${nm(surahOfPage(pn))} · الجزء ${ar(juzOfPage(pn))}`);
      const ss = data.s.filter((x) => !v || strip(x[1]).includes(v) || String(x[0]) === v);
      if (ss.length) h += `<div class="ms-g2">${ss.map(([n, name, ayat, pg, m]) => cell(pg, X ? `${n}:1` : '', n, name, `${m ? 'مدنية' : 'مكية'} · ${ar(ayat)} آية`, n === cs)).join('')}</div>`;
    } else if (tab === 'j') h = data.j.map(([j, pg, s, a, t]) => cell(pg, `${s}:${a}`, j, `<q>${t}</q>`, `${nm(s)} ${ar(a)}${tz && tz.d.includes(j * 8 - 7) ? ' · يختلف في بعض المصاحف' : ''}`, j === juzOfPage(p))).join('');
    else if (tab === 'q' && tz && qv !== 'r') h = qv === 't' ? athman(nm, cell, cur) : khilaf(nm);
    else if (tab === 'q') for (let i = 0; i < 60; i++) {
      const [z, ...qs] = data.q.slice(i * 4, i * 4 + 4), [n, , pg, s, a, t] = z;
      h += `${i % 2 ? '' : `<h3 class="ms-g">الجزء ${ar(i / 2 + 1)}</h3>`}<div class="ms-hb"${cur(cq >= n && cq < n + 4)}>${cell(pg, `${s}:${a}`, i + 1, `<q>${t}</q>`, `${nm(s)} ${ar(a)}`)}<div class="ms-qs">${qs.map((x, k) =>
        `<a class="ms-r ms-qt" href="${pageUrl(x[2])}#${x[3]}:${x[4]}" data-p="${x[2]}" data-k="${x[3]}:${x[4]}"${cur(cq === x[0])} title="${nm(x[3])} ${ar(x[4])}: ${x[5]}">${['¼ الربع', '½ النصف', '¾ ثلاثة أرباع'][k]}<span class="ms-p">${ar(x[2])}</span></a>`).join('')}</div></div>`;
    }
    else {
      const m = marksList(), l = store.get('mathaba-last', null);
      const hs = store.get('mathaba-hist', []);
      h = (hs.length ? `<h3 class="ms-g">آخر قراءاتي</h3>${hs.slice(0, 10).map((x) => row(x.p, `سورة ${x.sn}`, ago(x.t))).join('')}`
        : l ? `<h3 class="ms-g">آخر قراءة</h3>${row(l.p, l.sn ? `سورة ${l.sn}` : 'الصفحة', 'آخر صفحة قرأتها')}` : '') + '<h3 class="ms-g">علاماتك</h3>' +
        (m.length ? m.map((x) => row(x.p, x.sn ? `سورة ${x.sn}` : 'الصفحة', new Date(x.t).toLocaleDateString('ar-SA-u-ca-islamic-umalqura', { day: 'numeric', month: 'long' }))).join('')
          : '<p class="ms-muted">لا علامات بعد. اضغط زر العلامة لتضع علامة على الصفحة.</p>');
    }
    if (tab === 'q') h = `<div class="ms-qv" role="group" aria-label="طريقة التحزيب">${[['r', 'الأرباع'], ['t', 'الأثمان'], ['k', 'اختلاف الأحزاب']].map(([k, n]) => `<button type="button" data-qv="${k}" aria-pressed="${qv === k}">${n}</button>`).join('')}</div>${h}`;
    list.innerHTML = h || '<p class="ms-muted">لا نتائج.</p>';
    if ((tab === 'q' || tab === 'j') && !tz) tzP().then(() => { seek = qv === 't'; renderFx(); }).catch(() => { if (tab === 'q' && qv !== 'r') { qv = 'r'; renderFx(); } });
    if (tab === 'q' && qv === 'r' && !SMALL.matches) ring(); // على الجوال القائمة وحدها
    // يفتح الفهرس عند موضع القارئ
    if (seek && !v) { const c = tab === 'q' && qv === 'r' && !SMALL.matches ? null : list.querySelector('[aria-current]'); list.scrollTop = c ? c.offsetTop - list.clientHeight / 3 : 0; }
    seek = false;
  }
  // الأثمان واختلاف المصاحف في التحزيب (public/tahzib.json، يولّده scripts/core/tahzib.py):
  // m المصاحف، t أوائل أثمان كل مصحف، c المكمَّل منها، x أوائل كلماتها، d الأرباع المختلف فيها، g كلام غيث النفع عليها
  // تُعرض بنوع المصحف (مشرقي أو مغربي) لا بالرواية: الأثمان على مصحف ورش (m[0])، وهو الموافق للمغربي المطبوع
  const sa = (k) => k.split(':').slice(0, 2).map(Number);
  const STAR = '* أول سورة، كُمِّل موضعه من مصحف مغربي مطبوع ومن تساوي الأثمان.';
  // [[الموضع، المصاحف التي عليه]]: المشرقي في أوائل الأرباع، ثم المغربية: كلها أو أكثرها أو بعضها
  function places(i) {
    const at = new Map(), put = (k, m, c) => { const o = at.get(k) || { e: 0, m: 0, c: 0 }; o[m]++; if (c) o.c = 1; at.set(k, o); };
    if (i % 2 === 0) { const x = data.q[i / 2]; put(`${x[3]}:${x[4]}`, 'e'); }
    tz.t.forEach((T, j) => put(T[i], 'm', tz.c[j].includes(i + 1)));
    return [...at].map(([k, o]) => [k, [o.e && 'المصحف المشرقي', o.m && ['بعض المصاحف المغربية', 'أكثر المصاحف المغربية', 'المصاحف المغربية'][o.m - 1]].filter(Boolean).join('، و') + (o.c ? '*' : '')]);
  }
  function athman(nm, cell, cur) {
    const T = tz.t[0], C = new Set(tz.c[0]);
    const ct = T.reduce((n, k, i) => (pageOf(...sa(k)) <= p ? i : n), 0);
    const name = (k, i) => `${nm(sa(k)[0])} ${ar(sa(k)[1])}${C.has(i + 1) ? '*' : ''}`;
    let h = `<p class="ms-qn">أثمان المصحف المغربي. والنقطة ثمن يختلف موضعه في بعض المصاحف المغربية، وتجد اختلافه في «اختلاف الأحزاب».<br>${STAR}</p>`;
    for (let i = 0; i < 60; i++) {
      const b = i * 8, k = T[b], [s, a] = sa(k);
      h += `${i % 2 ? '' : `<h3 class="ms-g">الجزء ${ar(i / 2 + 1)}</h3>`}<div class="ms-hb"${cur(ct >= b && ct < b + 8)}>${cell(pageOf(s, a), `${s}:${a}`, i + 1, `<q>${tz.x[k]}</q>`, name(k, b))}<div class="ms-qs ms-qs8">${T.slice(b + 1, b + 8).map((y, j) => {
        const n = b + 1 + j, [ys, ya] = sa(y), pg = pageOf(ys, ya);
        return `<a class="ms-r ms-qt${tz.t.some((o) => o[n] !== y) ? ' ms-dif' : ''}" href="${pageUrl(pg)}#${ys}:${ya}" data-p="${pg}" data-k="${ys}:${ya}"${cur(ct === n)} title="${tz.x[y]}، صفحة ${ar(pg)}">الثمن ${ar(j + 2)}<small>${name(y, n)}</small></a>`;
      }).join('')}</div></div>`;
    }
    return h;
  }
  function khilaf(nm) {
    // i: رقم الثمن من صفر؛ وأوائل الأرباع هي الزوجي منها
    const one = (i) => {
      const n = i / 2 + 1, q = i % 2 === 0, g = q && tz.g[n];
      const title = (i % 16 ? '' : `الجزء ${ar(i / 16 + 1)} · `) + (q ? ['', 'ربع ', 'نصف ', 'ثلاثة أرباع '][(i / 2) % 4] : `الثمن ${ar((i % 8) + 1)} من `) + `الحزب ${ar(Math.floor(i / 8) + 1)}`;
      return `<div class="ms-kh"><b>${title}</b>${places(i).map(([k, w]) => {
        const [s, a] = sa(k), pg = pageOf(s, a);
        return `<a class="ms-r" href="${pageUrl(pg)}#${s}:${a}" data-p="${pg}" data-k="${s}:${a}"><span class="ms-m"><q>${tz.x[k] || data.q[n - 1][5]}</q></span><span class="ms-s">${nm(s)} ${ar(a)} · <b>${w}</b></span><span class="ms-p">${ar(pg)}</span></a>`;
      }).join('')}${g ? `<details><summary>كلام غيث النفع على منتهى ما قبله</summary><p>${g[0]}<small>الصفاقسي، غيث النفع، ص ${ar(g[1])}</small></p></details>` : ''}</div>`;
    };
    const all = Array.from({ length: 480 }, (_, i) => i).filter((i) => places(i).length > 1);
    const sec = (t, l) => `<h3 class="ms-g">${t} (${ar(l.length)})</h3>${l.map(one).join('')}`;
    return `<p class="ms-qn">المصحف المشرقي: مصحف المدينة وما جرى على تجزئته. والمصاحف المغربية: ما قُسِّم على الأثمان.<br>${STAR}</p>`
      + sec('أوائل الأجزاء والأحزاب', all.filter((i) => i % 8 === 0)) + sec('أوائل الأرباع', all.filter((i) => i % 2 === 0 && i % 8)) + sec('أوائل الأثمان', all.filter((i) => i % 2));
  }
  list.addEventListener('click', (e) => {
    const b = e.target.closest('[data-qv]');
    if (!b) return;
    qv = b.dataset.qv;
    try { localStorage.setItem('mathaba-tahzib', qv === 't' ? 't' : 'r'); } catch { /* لا يُحفظ */ }
    seek = qv !== 'k'; list.scrollTop = 0; renderFx();
    list.querySelector(`[data-qv="${qv}"]`)?.focus({ preventScroll: true });
  });
  // حلقة الأحزاب: شعار مثابة نفسه (بلا تغيير في شكله) فهرسًا فوق قائمة الأحزاب. السن الأول في الأعلى للحزب الأول
  // ثم مع عقارب الساعة؛ يضيء حزب الصفحة الحالية، والضغط على موضع (أو السحب ثم الرفع) ينقل المصحف إلى حزبه.
  let rosP = null;
  const hizbRow = (h) => data.q[(h - 1) * 4];
  const hizbOf = (n) => { let h = 1; for (let i = 1; i <= 60; i++) if (hizbRow(i)[2] <= n) h = i; return h; };
  function ring() {
    const box = D.createElement('div');
    box.className = 'ms-ring';
    box.innerHTML = '<div class="ms-ring-b" role="slider" tabindex="0" aria-label="الأحزاب الستون" aria-valuemin="1" aria-valuemax="60"></div><p></p>';
    list.querySelector('.ms-qv').after(box);
    const el = box.firstChild, out = box.lastChild;
    const mk = D.createElement('i'); mk.className = 'ms-ring-k'; mk.hidden = true;
    let lines = [], pre = 0; // pre: الحزب المعروض قبل الانتقال إليه
    const paint = () => {
      const cur = hizbOf(p), h = pre || cur, r = hizbRow(h);
      lines.forEach((l, i) => {
        const on = i + 1 === h || i + 1 === cur;
        l.setAttribute('stroke', on ? '#E9B44C' : '#F3EBD3'); l.setAttribute('opacity', on ? 1 : 0.4);
      });
      // المؤشر فوق السن المضيء عنصر مستقل، فلا يتغيّر رسم الشعار
      mk.style.transform = `rotate(${(h - 1) * 6}deg)`; mk.hidden = false;
      el.setAttribute('aria-valuenow', h); el.setAttribute('aria-valuetext', `الحزب ${ar(h)}`);
      out.innerHTML = `${pre && pre !== cur ? '' : 'أنت في '}الحزب ${ar(h)} · ${data.s[r[3] - 1][1]} ${ar(r[4])}<small>الصفحة ${ar(r[2])} · اضغط موضعًا في الحلقة لتنتقل إلى حزبه</small>`;
    };
    const jump = (h) => { const r = hizbRow(h); pre = 0; goTo(r[2], `${r[3]}:${r[4]}`); };
    const at = (e) => {
      const b = el.getBoundingClientRect(), x = e.clientX - b.left - b.width / 2, y = e.clientY - b.top - b.height / 2;
      if (Math.hypot(x, y) < b.width * 0.12) return 0; // المركز لا حزب له
      return (Math.round(((Math.atan2(x, -y) * 180) / Math.PI + 360) / 6) % 60) + 1;
    };
    let down = false;
    el.addEventListener('pointerdown', (e) => { down = true; el.setPointerCapture(e.pointerId); pre = at(e); paint(); });
    el.addEventListener('pointermove', (e) => { if (!down && e.pointerType !== 'mouse') return; pre = at(e); paint(); });
    el.addEventListener('pointerup', (e) => { if (!down) return; down = false; const h = at(e); if (h) jump(h); });
    el.addEventListener('pointercancel', () => { down = false; pre = 0; paint(); });
    el.addEventListener('pointerleave', () => { if (!down) { pre = 0; paint(); } });
    el.addEventListener('keydown', (e) => {
      const d = { ArrowLeft: 1, ArrowUp: 1, ArrowRight: -1, ArrowDown: -1 }[e.key];
      if (!d && e.key !== 'Enter' && e.key !== ' ') return;
      e.preventDefault(); e.stopPropagation();
      if (d) { pre = (((pre || hizbOf(p)) - 1 + d + 60) % 60) + 1; paint(); } else jump(pre || hizbOf(p));
    });
    ringPaint = () => { if (el.isConnected) paint(); };
    (rosP ||= fetch(`${ROOT}brand/mathaba.svg`).then((x) => { if (!x.ok) throw new Error(x.status); return x.text(); }).catch((e) => { rosP = null; throw e; }))
      .then((t) => {
        el.innerHTML = t; lines = [...el.querySelectorAll('line')]; el.append(mk);
        paint();
      }).catch(() => { box.remove(); });
  }
  // البحث في نص الآيات وحدها (فهرس /data/search/ayat.json من البحث الموحّد): الكلمات كلها، بلا تشكيل ولا همزات
  const norm = (t) => String(t).replace(/[\u0610-\u061A\u064B-\u065F\u0670\u06D6-\u06ED\u0640]/g, '')
    .replace(/[أإآٱ]/g, 'ا').replace(/ى/g, 'ي').replace(/ة/g, 'ه').replace(/ؤ/g, 'و').replace(/ئ/g, 'ي').replace(/\s+/g, ' ').trim();
  const loose = (t) => t.replace(/[اء]/g, '');
  let ayat = null;
  const ayatP = () => (ayat ||= fetch(`${ROOT}data/search/ayat.json`).then((x) => x.json())
    .then((d) => d.r.map(([s, a, t, im]) => { const n = norm(`${t} ${im || ''}`); return [s, a, im || t, n, loose(n)]; })).catch((e) => { ayat = null; throw e; }));
  let uthm = null;
  const uthP = () => (uthm ||= fetch(`${ROOT}data/search/uthmani.json`).then((x) => x.json()).then((d) => d.r).catch((e) => { uthm = null; throw e; }));
  // طريقة البحث في المصحف (أزرار فوق النتائج): اللفظ كما كُتب، أو جذره، أو الكلمات التي تبدأ به
  let sm = 'p';
  let rootsD = null;
  const rootsP = () => (rootsD ||= fetch(`${ROOT}data/search/roots.json`).then((x) => x.json()).then((d) => d.r).catch((e) => { rootsD = null; throw e; }));
  // جذر اللفظ: يُكتب الجذر نفسه (صرط) أو كلمة منه (الصراط، صراط)، ويُجرَّب بلا سوابق (و، ف، ب، ل، ك، ال)
  function rootOf(R, v) {
    const n = norm(v).replace(/\s/g, ''), L = loose(n);
    let i = R.roots.findIndex((r) => norm(r).replace(/\s/g, '') === n);
    if (i >= 0) return i;
    for (const f of [L, L.replace(/^(و|ف)/, ''), L.replace(/^(و|ف)?(ب|ل|ك)?(ل)?/, ''), L.replace(/^(و|ف)?(ب|ك)?ل/, '')]) if (f && R.p[f] != null) return R.p[f];
    return -1;
  }
  let lastHits = null; // نتائج آخر بحث: { label, keys, list: [[s, a]] }، لإبقاء تلوينها في المصحف
  function renderAyat(v, row) {
    const terms = norm(v).split(' ').filter(Boolean), nm = (s) => data.s[s - 1][1];
    const single = terms.length === 1;
    if (!single && sm !== 'p') sm = 'p';
    list.innerHTML = '<p class="ms-muted">يُحمَّل نص الآيات…</p>';
    Promise.all([ayatP(), uthP().catch(() => null), sm === 'r' ? rootsP().catch(() => null) : null]).then(([rows, uth, R]) => {
      if (strip(q.value) !== v) return;
      const U = uth || {}, both = (w) => [norm(w), norm(w.replace(/\u0670/g, 'ا'))];
      const sur = data.s.filter((x) => strip(x[1]) === v || strip(x[1]).startsWith(v) || strip(x[1]).includes(v));
      // الآيات: [[سورة، آية، أرقام الكلمات المطابقة (من ١)]]
      let hits = [], label = '', none = 'لا آيات بهذا اللفظ', fallback = null;
      if (sm === 'r' && R) {
        const i = rootOf(R, v);
        if (i < 0) { none = 'لم يُعرف جذر هذا اللفظ'; }
        else {
          label = `الجذر ${R.roots[i]}`;
          const by = new Map();
          for (const k of R.k[i].split(' ')) { const [s, a, w] = k.split(':').map(Number), id = `${s}:${a}`; if (!by.has(id)) by.set(id, [s, a, []]); by.get(id)[2].push(w); }
          hits = [...by.values()];
        }
      } else if (sm === 's' && uth) {
        const t = terms[0];
        label = `ما يبدأ بـ«${v}»`;
        for (const [k, txt] of Object.entries(U)) {
          const ws = txt.split(' ').map((w, j) => (both(w).some((n) => n.startsWith(t) || n.replace(/^(و|ف)?(ب|ل|ك)?(ال)?/, '').startsWith(t)) ? j + 1 : 0)).filter(Boolean);
          if (ws.length) { const [s, a] = k.split(':').map(Number); hits.push([s, a, ws]); }
        }
        hits.sort((x, y) => x[0] - y[0] || x[1] - y[1]);
      } else {
        let all = rows.filter((x) => terms.every((t) => x[3].includes(t))), ph = terms.join(' '), at = 3;
        // إن لم يوجد اللفظ كما كُتب: يُبحث بلا ألفات ولا همزات، فيُوجد ما خالف الرسم العثماني أو الإملائي
        if (!all.length) { const lt = terms.map(loose).filter(Boolean); ph = loose(ph); at = 4; all = rows.filter((x) => lt.every((t) => x[4].includes(t))); }
        // الترتيب كما في البحث الموحّد: اللفظ كلمةً كاملة، ثم كلمة تبدأ به، ثم في أثناء كلمة، ثم كلماته متفرقة؛ وفي كل منزلة ترتيب المصحف
        const esc = (x) => x.replace(/[.*+?^${}()|[\]\\]/g, '\\$&');
        const whole = new RegExp(`(^| )${esc(ph)}( |$)`), start = new RegExp(`(^| )${esc(ph)}`);
        const rank = (x) => (whole.test(x[at]) ? 0 : start.test(x[at]) ? 1 : x[at].includes(ph) ? 2 : 3);
        const tl = terms.map(at === 4 ? loose : (z) => z);
        const match = (w) => both(w).map((n) => (at === 4 ? loose(n) : n)).some((n) => n && tl.some((z) => n.includes(z)));
        hits = all.map((x, i) => [rank(x), i, x]).sort((a, b) => a[0] - b[0] || a[1] - b[1]).map(([, , x]) => {
          const u = U[`${x[0]}:${x[1]}`];
          return [x[0], x[1], u ? u.split(' ').map((w, j) => (match(w) ? j + 1 : 0)).filter(Boolean) : [], u ? null : x[2]];
        });
        label = `«${v}»`; fallback = (t) => t.split(' ').map((w) => { const n = at === 4 ? loose(norm(w)) : norm(w); return n && tl.some((z) => n.includes(z)) ? `<mark>${w}</mark>` : w; }).join(' ');
      }
      const keys = hits.flatMap(([s, a, ws]) => ws.map((w) => `${s}:${a}:${w}`));
      lastHits = { label, keys, list: hits.map(([s, a]) => [s, a]) };
      const card = ([s, a, ws, plain]) => {
        const u = U[`${s}:${a}`], set = new Set(ws);
        const html = u ? u.split(' ').map((w, j) => (set.has(j + 1) ? `<mark>${w}</mark>` : w)).join(' ') : fallback ? fallback(plain || '') : '';
        return `<a class="ms-r ms-ay" href="${pageUrl(pageOf(s, a))}#${s}:${a}" data-p="${pageOf(s, a)}" data-k="${s}:${a}"><span class="ms-ay-h"><b>${nm(s)}: ${ar(a)}</b><span class="ms-p">${ar(pageOf(s, a))}</span></span><span class="ms-ay-t">${html}</span></a>`;
      };
      const nS = new Set(hits.map((h) => h[0])).size;
      const stat = hits.length ? (sm === 'p' ? (hits.length === 1 ? 'آية واحدة' : hits.length === 2 ? 'آيتان' : `${ar(hits.length)} آية`)
        : `${ar(keys.length)} كلمة في ${ar(hits.length)} آية من ${ar(nS)} سورة`) : none;
      const chips = single ? `<div class="ms-sm" role="group" aria-label="طريقة البحث">${[['p', 'اللفظ'], ['r', 'الجذر'], ['s', 'يبدأ بها']].map(([m, t]) => `<button type="button" data-sm="${m}" aria-pressed="${sm === m}">${t}${sm === m && label && m === 'r' ? ` ${label.slice(6)}` : ''}</button>`).join('')}</div>` : '';
      list.innerHTML = chips + (sur.length && sm === 'p' ? `<h3 class="ms-g">${sur.length > 1 ? `${ar(sur.length)} سور` : 'سورة'}</h3>` + sur.map(([n, name, ayat, pg, m]) => row(pg, `<i class="ms-n">${ar(n)}</i> ${name}`, `${m ? 'مدنية' : 'مكية'} · ${ar(ayat)} آية`, X ? `${n}:1` : '')).join('') : '') +
        `<h3 class="ms-g">${stat}</h3>` +
        hits.slice(0, 150).map(card).join('') +
        (hits.length > 150 ? `<p class="ms-muted">أول ١٥٠ آية من ${ar(hits.length)}، ويتنقل شريط التلوين بينها كلها بعد فتح إحداها.</p>` : '') +
        `<a class="ms-all" href="${ROOT}بحث/?q=${encodeURIComponent(q.value)}">ابحث عن «${q.value.replace(/[<>&"]/g, '')}» في مثابة كلها ←</a>`;
    }).catch(() => { list.innerHTML = '<p class="ms-muted">تعذّر تحميل نص الآيات.</p>'; });
  }
  list.addEventListener('click', (e) => { const b = e.target.closest('[data-sm]'); if (!b) return; e.preventDefault(); e.stopPropagation(); sm = b.dataset.sm; renderFx(); }, true);

  // ---------- تلوين نتائج البحث في المصحف: يبقى في كل الصفحات حتى يمسحه القارئ ----------
  // يُحفظ في mathaba-find { label, keys, list, i }، وشريط صغير أعلى المصحف فيه الموضع والسهمان وزر المسح
  const pill = D.createElement('div');
  pill.className = 'ms-find'; pill.hidden = true; pill.dir = 'rtl';
  pill.innerHTML = '<span class="ms-find-t"></span><button type="button" data-f="-1" aria-label="الموضع السابق">‹</button><button type="button" data-f="1" aria-label="الموضع التالي">›</button><button type="button" data-f="x" aria-label="مسح التلوين">✕</button>';
  D.body.append(pill);
  let HL = store.get('mathaba-find', null), HS = new Set(HL?.keys || []);
  function paintFind() {
    D.querySelectorAll('.ms-hit').forEach((e) => e.classList.remove('ms-hit'));
    if (!HL) { pill.hidden = true; return; }
    pill.hidden = false;
    pill.querySelector('.ms-find-t').textContent = `${HL.label} · ${ar(HL.i + 1)} من ${ar(HL.list.length)}`;
    const n = new Map(); // رقم الكلمة في آيتها لما ليس عليه معرّفها
    D.querySelectorAll('.w[data-a]:not(.mk), .w[data-w], .w[data-k]').forEach((e) => {
      let k = e.dataset.w || e.dataset.k;
      if (!k) { const a = e.dataset.a; n.set(a, (n.get(a) || 0) + 1); k = `${a}:${n.get(a)}`; }
      if (HS.has(k)) e.classList.add('ms-hit');
    });
  }
  function setFind(v) { HL = v; HS = new Set(v?.keys || []); v ? store.set('mathaba-find', v) : localStorage.removeItem('mathaba-find'); paintFind(); }
  pill.addEventListener('click', (e) => {
    const b = e.target.closest('[data-f]'); if (!b || !HL) return;
    if (b.dataset.f === 'x') return setFind(null);
    const i = (HL.i + +b.dataset.f + HL.list.length) % HL.list.length, [s, a] = HL.list[i];
    setFind({ ...HL, i }); goTo(pageOf(s, a), `${s}:${a}`);
  });
  list.addEventListener('click', (e) => {
    const r = e.target.closest('.ms-ay'); if (!r || !lastHits?.keys.length) return;
    const [s, a] = r.dataset.k.split(':').map(Number);
    setFind({ ...lastHits, i: Math.max(0, lastHits.list.findIndex((x) => x[0] === s && x[1] === a)) });
  }, true);
  new MutationObserver(() => { clearTimeout(paintFind.t); paintFind.t = setTimeout(paintFind, 80); }).observe(spread || D.body, { childList: true, subtree: true });
  paintFind();
  fx.querySelectorAll('[data-tab]').forEach((b) => b.addEventListener('click', () => { tab = b.dataset.tab; q.value = ''; seek = true; renderFx(); }));
  q.addEventListener('input', () => { if (tab !== 's' && q.value) tab = 's'; renderFx(); });
  list.addEventListener('click', (e) => { const r = e.target.closest('.ms-r'); if (!r) return; e.preventDefault(); goTo(+r.dataset.p, r.dataset.k); });
  $('.ms-go').addEventListener('submit', async (e) => {
    e.preventDefault(); await dataP;
    const v = strip(q.value); let m;
    if ((m = v.match(/^(\d+)\s*[:：/،,.\s]\s*(\d+)$/))) { const s = +m[1], a = +m[2]; if (s >= 1 && s <= 114 && a >= 1 && a <= data.s[s - 1][2]) return goTo(pageOf(s, a), `${s}:${a}`); }
    else if ((m = v.match(/^(\d+)$/))) return goTo(+m[1]);
    const s = data.s.find((x) => strip(x[1]) === v); if (s) return goTo(s[3]);
    renderFx(); // نص: تبقى نتائج الآيات في الفهرس ليختار منها
  });

  // ---------- التثبيت ----------
  if (C.install) {
    if (!D.querySelector('link[rel=manifest]')) { const l = D.createElement('link'); l.rel = 'manifest'; l.href = `${ROOT}manifest.webmanifest`; D.head.append(l); }
    if ('serviceWorker' in navigator) navigator.serviceWorker.register(`${ROOT}sw.js`, { scope: ROOT }).catch(() => {});
    const ib = $('.ms-inst'), dlg = $('.ms-inst-d');
    const standalone = matchMedia('(display-mode: standalone)').matches || navigator.standalone;
    const ua = navigator.userAgent;
    const os = /iPhone|iPad|iPod/.test(ua) || (/Macintosh/.test(ua) && navigator.maxTouchPoints > 1) ? 'ios' : /Android/.test(ua) ? 'android' : 'desktop';
    let ev = null;
    if (!standalone) ib.hidden = false;
    addEventListener('beforeinstallprompt', (e) => { e.preventDefault(); ev = e; });
    addEventListener('appinstalled', () => { ib.hidden = true; });
    ib.addEventListener('click', () => {
      if (ev) { ev.prompt(); ev.userChoice.finally(() => { ev = null; }); return; }
      dlg.querySelectorAll('[data-os]').forEach((x) => { x.hidden = x.dataset.os !== os; });
      dlg.showModal();
    });
    dlg.addEventListener('click', (e) => { if (e.target === dlg) dlg.close(); });
  }

  // ---------- المفاتيح واللمس (تتقدّم على تنقل القسم القديم) ----------
  bar.querySelectorAll('[data-go]').forEach((b) => b.addEventListener('click', () => step(b.dataset.go === 'next' ? 1 : -1)));
  // اختصارات لوحة المفاتيح (تُوقف من الإعدادات: mathaba-keys = 0). تُقرأ بموضع المفتاح (e.code)
  // فتعمل باللوحة العربية والإنجليزية: / البحث، M (ة) علامة، F (ب) التركيز، ؟ قائمة الاختصارات، Esc إغلاق.
  const KEYS = [['← →', 'تقليب الصفحة'], ['/', 'البحث في الآيات والانتقال إلى صفحة أو آية'], ['M أو ة', 'علامة على الصفحة الحالية'],
    ['F أو ب', 'وضع التركيز'], ['Esc', 'إغلاق الفهرس أو التركيز'], ['؟', 'هذه القائمة']];
  function keysHelp() {
    let d = D.getElementById('ms-keys');
    if (!d) {
      d = D.createElement('dialog'); d.id = 'ms-keys';
      d.style.cssText = 'border:1px solid #e2e0da;border-radius:12px;padding:16px 20px;max-width:min(440px,92vw);font:16px/1.7 "IBM Plex Sans Arabic",Zain,system-ui,sans-serif;direction:rtl;color:#0F172A';
      d.innerHTML = `<h2 style="margin:0 0 8px;font-size:20px">اختصارات لوحة المفاتيح</h2>
        <table style="border-collapse:collapse">${KEYS.map(([k, t]) => `<tr><td style="padding:4px 10px;border-bottom:1px solid #e2e0da"><kbd style="font-family:'IBM Plex Sans Arabic',sans-serif;border:1px solid #cbd5e1;border-bottom-width:2px;border-radius:6px;padding:0 6px">${k}</kbd></td><td style="padding:4px 10px;border-bottom:1px solid #e2e0da">${t}</td></tr>`).join('')}</table>
        <p style="color:#475569;font-size:14px">توقفها أو تشغّلها من الإعدادات.</p><form method="dialog"><button class="ms-btn">إغلاق</button></form>`;
      d.addEventListener('click', (e) => { if (e.target === d) d.close(); });
      D.body.append(d);
    }
    d.showModal();
  }
  addEventListener('keydown', (e) => {
    if (e.target.closest?.('input,select,textarea,[contenteditable]') || e.metaKey || e.ctrlKey || e.altKey) return;
    if (X && !X.active()) return; // خارج المصحف (تبويبات مكنز الأخرى) لا يقلّب الإطار الصفحة
    if (D.querySelector('dialog[open]')) return;
    const keys = localStorage.getItem('mathaba-keys') !== '0';
    if (e.key === 'ArrowLeft' || e.key === 'ArrowRight') { if (!keys) return; e.stopImmediatePropagation(); step(e.key === 'ArrowLeft' ? 1 : -1); }
    else if (e.key === 'Escape' && H.classList.contains('ms-focus')) setFocus(false);
    else if (!keys) return;
    else if (e.code === 'Slash' && e.shiftKey) { e.preventDefault(); e.stopImmediatePropagation(); keysHelp(); }
    else if (e.code === 'Slash') { e.preventDefault(); e.stopImmediatePropagation(); openFx(); q.focus(); }
    else if (e.code === 'KeyM') { e.stopImmediatePropagation(); bar.querySelector('[data-t="mark"]').click(); }
    else if (e.code === 'KeyF') { e.stopImmediatePropagation(); fbtn.click(); }
    else if (e.key === 'Escape' && fx.classList.contains('open') && !D.querySelector('.panel.open')) closeFx(true);
  }, true);
  let x0 = null, y0 = null;
  addEventListener('touchstart', (e) => { x0 = e.touches[0].clientX; y0 = e.touches[0].clientY; }, { passive: true, capture: true });
  addEventListener('touchend', (e) => {
    if (x0 == null) return;
    const dx = e.changedTouches[0].clientX - x0, dy = e.changedTouches[0].clientY - y0; x0 = null;
    if (Math.abs(dx) <= 60 || Math.abs(dx) < Math.abs(dy) * 1.5) return;
    if (vertical || (X && !X.active()) || !e.target.closest?.('.spread, .pg')) return;
    e.stopImmediatePropagation(); step(dx > 0 ? 1 : -1);
  }, { capture: true });
  addEventListener('popstate', () => { if (!swap) return; const n = urlPage(); if (n !== p) vertical ? goV(n) : show(n, { push: false }); });

  // شريط القسم الثابت في الأسفل (مشغّل التلاوة في مكنز): يعلوه شريط الإطار
  const above = C.above && D.querySelector(C.above);
  if (above) new ResizeObserver(() => H.style.setProperty('--ms-bottom', `${above.getClientRects().length ? above.offsetHeight : 0}px`)).observe(above);
  // خارج المصحف (تبويبات مكنز الأخرى) لا يظهر شريط المصحف ولا لوحة الآية (mushaf-tap.js يتبع mathaba:view)
  const viewSync = () => {
    const off = !X.active(); if (off === H.classList.contains('ms-off')) return;
    H.classList.toggle('ms-off', off); dispatchEvent(new Event('mathaba:view'));
  };
  if (X) viewSync(); // عند فتح الصفحة أيضًا، لا عند الانتقال وحده
  if (X) X.hook(() => {
    viewSync();
    const n = X.page();
    if (n !== p) { p = n; moved = true; remember(); changed(); } // changed: لمن يتبع الصفحة (لوحة الآية الثابتة، الشريط العلوي)
    label(); marksAll();
  });
  D.fonts.ready.then(fitAll);
  Promise.all([...fonts.values()]).then(fitAll);
  dataP.then(label).catch(() => {});
  label(); remember(); marksAll();
  if (vertical) { sbtn?.setAttribute('aria-pressed', 'true'); enterV(); } else if (!X) prefetch();
  // ---------- مزلاج الصفحات في الشريط ----------
  // تحته السورة والجزء والصفحة، ووقت السحب بطاقة فوقه فيها أول آية من الصفحة، وعند الإفلات ينتقل إليها. تنسيقه في public/mushaf-strip.css.
  {
    const css = D.createElement('link'); css.rel = 'stylesheet'; css.href = `${ROOT}mushaf-strip.css`; D.head.append(css);
    const box = bar.querySelector('.ms-st-sl'), sl = box.querySelector('input'), out = box.querySelector('output');
    let sliding = false, first = null; // first: أوائل الآيات من فهرس البحث، تُحمَّل عند أول سحب
    const tell = (n) => {
      sl.style.setProperty('--v', `${((n - 1) / (max - 1)) * 100}%`);
      if (!data) { out.textContent = `ص${ar(n)}`; return; }
      const [s, a] = firstOf(n), t = first?.get(`${s}:${a}`), txt = `${data.s[s - 1][1]} · ج${ar(juzOfPage(n))} · ص${ar(n)}`;
      out.innerHTML = `<b>${txt}</b>${t ? `<small>${t.split(' ').slice(0, 7).join(' ')}${t.split(' ').length > 7 ? '…' : ''}</small>` : ''}`;
      sl.setAttribute('aria-valuetext', txt);
    };
    sl.addEventListener('input', () => {
      sliding = true; tell(+sl.value); box.classList.add('ms-sliding');
      if (!first) { first = new Map(); ayatP().then((r) => { for (const x of r) first.set(`${x[0]}:${x[1]}`, x[2]); if (sliding) tell(+sl.value); }).catch(() => { first = null; }); }
    });
    sl.addEventListener('change', () => { sliding = false; box.classList.remove('ms-sliding'); if (+sl.value !== p) goTo(+sl.value); });
    new ResizeObserver(() => H.style.setProperty('--ms-barh', `${bar.offsetHeight}px`)).observe(bar);
    const fill = () => { if (!sliding) { sl.value = String(p); tell(p); } };
    const lb = label; label = function () { lb(); fill(); };
    fill(); dataP.then(fill).catch(() => {});
  }
  // ---------- الاستماع ----------
  // زر واحد في الشريط: يبدأ التلاوة من الصفحة ويوقفها. وصف القارئ (مشغّل مكنز #lens، أو شريط مثابة .lsn) لا يظهر إلا مع التلاوة
  {
    const b = bar.querySelector('[data-t="listen"]'), pl = D.getElementById('player'), hub = D.getElementById('lsn');
    const paint = (on) => { b.innerHTML = `${svg(on ? 'M8 5v14M16 5v14' : 'M7 4l13 8-13 8z')}<small>${on ? 'إيقاف' : 'استماع'}</small>`; b.classList.toggle('on', on); b.setAttribute('aria-label', on ? 'أوقف التلاوة' : 'استمع من هذه الصفحة'); };
    if (above && pl) {
      const main = () => D.getElementById('plPlay'), on = () => main()?.getAttribute('aria-label') === 'إيقاف';
      const show = (v) => { H.classList.toggle('ms-lsn', v); if (!v && above.classList.contains('open')) above.querySelector('.lens-tg')?.click(); };
      const x = D.createElement('button'); x.type = 'button'; x.className = 'ms-lx'; x.textContent = '✕'; x.setAttribute('aria-label', 'أوقف التلاوة وأخفِ صف القارئ');
      x.onclick = () => { if (on()) main().click(); show(false); };
      const put = () => { const z = D.getElementById('lensBody'); if (z && !x.isConnected) above.insertBefore(x, z); };
      const sync = () => { put(); paint(on()); if (on()) show(true); b.hidden = above.hidden; };
      b.onclick = () => { if (on()) return x.onclick(); show(true); main()?.click(); };
      new MutationObserver(sync).observe(pl, { childList: true });
      new MutationObserver(sync).observe(above, { attributes: true, attributeFilter: ['hidden'] });
      sync();
    } else if (hub) {
      const on = () => !hub.hidden, pp = D.getElementById('lsn-pp');
      b.onclick = () => { const L = window.mathabaListen; if (!L) return; if (on()) L.stop(); else dataP.then(() => L.start(...firstOf(p))); };
      const sync = () => paint(on());
      new MutationObserver(sync).observe(hub, { attributes: true, attributeFilter: ['hidden'] });
      b.hidden = !pp; sync();
    }
  }
  // واجهة لسكربت إعدادات القراءة (public/mushaf-read.js): التمرير التلقائي، والتكبير، والمصحف مع التفسير، وإخفاء الأشرطة
  window.mathabaShell = {
    C, ROOT, X, swap, max, spread, bar, ar, ago, pageUrl, nameOf, juzLabel, firstOf, pageOf, juzOfPage, surahOfPage,
    page: () => p, data: () => dataP, go: goTo, step, fit: fitAll, openFind: () => { openFx(); setTimeout(() => q.focus(), 80); },
    canVertical: !!sbtn, vertical: () => vertical, setVertical: (v) => { if (sbtn && v !== vertical) sbtn.click(); },
    mark: () => bar.querySelector('[data-t="mark"]').click(), marked: () => marksList().some((m) => m.p === p),
    hook: (h) => { hook = h; },
    // موضع القراءة في عرض لا يقلّب الصفحات (المصحف مع التفسير): يحدّث الشريط والرابط و«آخر قراءة»
    track: (n) => { if (n === p) return; p = n; moved = true; if (!X) history.replaceState({ p: n }, '', pageUrl(n)); label(); remember(); },
  };
  const rd = D.createElement('script'); rd.src = `${ROOT}mushaf-read.js`; rd.defer = true; D.body.append(rd);
  // ملء الشاشة وإظهار الأدوات بالضغط: بعد الشريط العلوي (mushaf-read.js)
  rd.addEventListener('load', () => { const f = D.createElement('script'); f.src = `${ROOT}mushaf-full.js`; D.body.append(f); });
  // الضغط على المصحف (آية أو كلمة)، وبطاقة الكلمة، وتحديد الآيات: public/mushaf-tap.js
  const tap = D.createElement('script'); tap.type = 'module'; tap.src = `${ROOT}mushaf-tap.js`; D.body.append(tap);
})();
