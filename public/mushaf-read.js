// «إعدادات القراءة» في مصاحف مثابة وأقسامها: نافذة واحدة يفتحها زرها في شريط المصحف (mushaf-shell.js يحمّل هذا الملف).
// فيها: طريقة العرض (المصحف، أو المصحف مع التفسير)، والتفاسير، والتقليب أفقيًا أو التمرير عموديًا، والتمرير التلقائي وسرعته،
// وإخفاء الأشرطة أثناء القراءة، ولون الخلفية، وحجم المصحف. ويضيف الشريط العلوي العائم (السورة والجزء والصفحة، والعلامة، والمشاركة، والبحث).
// المفاتيح المحفوظة (تُزامن مع الحساب لأنها تبدأ بـ mathaba-):
//   mathaba-view-tf: '1' المصحف مع التفسير؛ mathaba-tf-books: قائمة معرّفات التفاسير المختارة
//   mathaba-panel: 'dock' لوحة الآية عمودًا ثابتًا بجانب الوجه (mushaf-tap.js)
//   mathaba-zoom: حجم المصحف (1 إلى 2)؛ mathaba-auto-speed: سرعة التمرير التلقائي (1 إلى 4)؛ mathaba-hidebars: '0' لإبقاء الأشرطة ظاهرة
(() => {
  const S = window.mathabaShell; if (!S) return;
  const D = document, H = D.documentElement, ROOT = S.ROOT, ar = S.ar;
  const get = (k, d) => { try { const v = localStorage.getItem(k); return v == null ? d : v; } catch { return d; } };
  const put = (k, v) => { try { v == null ? localStorage.removeItem(k) : localStorage.setItem(k, String(v)); } catch {} };
  const esc = (t) => String(t).replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));
  const svg = (d) => `<svg viewBox="0 0 24 24" aria-hidden="true"><path d="${d}"/></svg>`;
  const css = D.createElement('link'); css.rel = 'stylesheet'; css.href = `${ROOT}mushaf-read.css`; D.head.append(css);
  const canTf = !S.X; // مرقوم ومكنز يرسمان مصحفهما بأنفسهما (روايات وطبقات)، فلا عرض تفسير ولا تكبير فيهما
  const bottomPad = () => (S.bar.offsetHeight || 60);

  // ---------- الشريط العلوي العائم ----------
  const top = D.createElement('div');
  top.className = 'ms-top'; top.setAttribute('role', 'toolbar'); top.setAttribute('aria-label', 'شريط الصفحة');
  top.innerHTML = `<button type="button" class="ms-tb" data-a="mark" aria-pressed="false" title="علامة على هذه الصفحة" aria-label="علامة على هذه الصفحة">${svg('M6 3h12v18l-6-4-6 4z')}</button>
    <button type="button" class="ms-tb" data-a="share" title="شارك الصفحة" aria-label="شارك الصفحة">${svg('M12 3v12M8 7l4-4 4 4M5 11v9h14v-9')}</button>
    <button type="button" class="ms-tb" data-a="find" title="البحث في الآيات" aria-label="البحث في الآيات">${svg('M11 4a7 7 0 1 0 0 14 7 7 0 0 0 0-14zM20 20l-4-4')}</button>
    <span class="ms-tt"></span>
    <button type="button" class="ms-tb" data-a="read" title="إعدادات القراءة" aria-label="إعدادات القراءة">${svg('M4 7h10M18 7h2M4 17h4M12 17h8M14 5v4M8 15v4')}</button>`;
  D.body.append(top);
  const tt = top.querySelector('.ms-tt');
  function topLabel() {
    const n = S.page(), sn = S.nameOf(n), j = S.juzLabel(n);
    if (H.classList.contains('mf')) S.data().then((d) => { if (H.classList.contains('mf')) tt.textContent = `${d.s[S.surahOfPage(S.page()) - 1][1]} · ج${ar(S.juzOfPage(S.page()))} · ص${ar(S.page())} ▾`; }).catch(() => {}); // سطر الجوال، والضغط عليه يفتح الفهرس
    tt.textContent = `${sn ? `سورة ${sn}` : ''}${j ? ` · الجزء ${j}` : ''} · ص${ar(n)}`;
    top.querySelector('[data-a="mark"]').setAttribute('aria-pressed', String(S.marked()));
  }
  top.addEventListener('click', async (e) => {
    const b = e.target.closest('[data-a]'); if (!b) return;
    const a = b.dataset.a;
    if (a === 'mark') { S.mark(); topLabel(); }
    else if (a === 'find') S.openFind();
    else if (a === 'read') openSheet();
    else if (a === 'share') {
      const url = location.href, title = `${tt.textContent} | مثابة`;
      if (navigator.share) navigator.share({ title, url }).catch(() => {});
      else { try { await navigator.clipboard.writeText(url); b.classList.add('ms-ok'); setTimeout(() => b.classList.remove('ms-ok'), 1200); } catch {} }
    }
  });
  S.bar.querySelector('[data-t="read"]')?.addEventListener('click', () => openSheet());
  // ارتفاع رأس الموقع الملتصق (إن بقي ظاهرًا) ليقع الشريط العلوي تحته
  const hz = () => { const r = H.getBoundingClientRect().width, b = mthBox(H).width; return b ? r / b : 1; }; // نسبة تكبير الواجهة في القياس (read-font.js)
  const headH = () => Math.max(0, ...[...D.querySelectorAll('header.hdr, .mth-bar, [data-ms-top]')].map((h) => h.getBoundingClientRect())
    .filter((r) => r.top <= 4 && r.bottom > 0 && r.bottom < innerHeight / 3).map((r) => r.bottom));
  tt.addEventListener('click', () => { if (!H.classList.contains('mf')) S.bar.querySelector('.ms-label').click(); }); // الاسم يفتح الفهرس (وعلى الجوال من mushaf-full.js)
  const S0 = S.bar.querySelector('.ms-label span');
  new MutationObserver(topLabel).observe(S0, { childList: true, characterData: true, subtree: true });
  S.bar.querySelector('[data-t="mark"]').addEventListener('click', () => setTimeout(topLabel, 0));

  // ---------- إخفاء الأشرطة أثناء القراءة: تختفي مع التمرير إلى الأسفل، وتعود بالتمرير إلى الأعلى أو بلمسة على هامش الصفحة ----------
  const hideOn = () => get('mathaba-hidebars', '1') !== '0';
  let lastY = scrollY, hidden = false;
  function setHidden(h) { if (H.classList.contains('mf')) { hidden = false; H.classList.remove('ms-hide'); if (h) window.mathabaFull?.ui(false); return; } hidden = h; H.classList.toggle('ms-hide', h && hideOn()); }
  function onScroll() {
    const y = scrollY, dy = y - lastY; lastY = y;
    // يظهر بعد أن يتجاوز القارئ أعلى الصفحة، تحت رأس الموقع إن كان ملتصقًا
    H.classList.toggle('ms-top-on', y > 160); H.style.setProperty('--ms-headh', `${headH() / hz()}px`);
    if (Math.abs(dy) < 6 || auto.on) return;
    if (dy > 0 && y > 120 && Date.now() - userT < 1200) setHidden(true); else if (dy < 0) setHidden(false);
  }
  // تُخفى الأشرطة بتمرير القارئ نفسه فقط، لا بالقفز البرمجي إلى صفحة أو آية
  let userT = 0;
  const user = () => { userT = Date.now(); };
  ['touchmove', 'wheel', 'keydown'].forEach((t) => addEventListener(t, user, { passive: true }));
  addEventListener('scroll', onScroll, { passive: true });
  // لمسة على موضع فارغ من الصفحة (لا على كلمة أو رابط) تُظهر الأشرطة أو تخفيها
  D.addEventListener('click', (e) => {
    if (H.classList.contains('mf')) return; // ملء الشاشة له ضغطته (mushaf-full.js)
    if (!hideOn() || !e.target.closest?.('.spread, .ms-tf') || e.target.closest('.w, a, button, input, select, [data-a], .ms-tf-q')) return;
    setHidden(!hidden);
  });

  // ---------- حجم المصحف ----------
  function zoom(z) {
    z = Math.min(2, Math.max(1, +z || 1));
    H.style.setProperty('--ms-z', z); H.classList.toggle('ms-zoom', z > 1);
    S.fit(); requestAnimationFrame(S.fit);
  }

  // ---------- التمرير التلقائي ----------
  // سرعته ١× نحو ١٤ بكسل في الثانية، ويضاعفها القارئ حتى ٤×. يتوقف بلمس الشاشة أو بعجلة الفأرة، ويُستأنف من زره.
  // إذا بلغ آخر الصفحة في التقليب الأفقي انتقل إلى الصفحة التالية وبدأ من أعلاها.
  const auto = { on: false, run: false, acc: 0, t: 0, raf: 0, endT: 0 };
  const pill = D.createElement('div');
  pill.className = 'ms-auto'; pill.hidden = true;
  pill.innerHTML = `<button type="button" data-x="pp" aria-label="إيقاف مؤقت">${svg('M8 5v14M16 5v14')}</button>
    <button type="button" data-x="-" aria-label="أبطأ">−</button><output></output><button type="button" data-x="+" aria-label="أسرع">+</button>
    <button type="button" data-x="x" aria-label="أوقف التمرير التلقائي">✕</button>`;
  D.body.append(pill);
  const speed = () => +get('mathaba-auto-speed', '1') || 1;
  const showSpeed = () => { pill.querySelector('output').textContent = `${ar(speed()).replace('.', '٫')}×`; };
  function tick(t) {
    if (!auto.run) return;
    const dt = auto.t ? Math.min(100, t - auto.t) : 16; auto.t = t;
    auto.acc += 14 * speed() * dt / 1000;
    const px = Math.floor(auto.acc);
    if (px >= 1) {
      auto.acc -= px;
      const before = scrollY; scrollBy(0, px);
      if (scrollY === before && innerHeight + scrollY >= D.documentElement.scrollHeight - 4) atEnd(t); else auto.endT = 0;
    }
    auto.raf = requestAnimationFrame(tick);
  }
  function atEnd(t) {
    if (tf.on || S.vertical()) return; // يُحمَّل ما بعدها في أسفل الصفحة
    if (!auto.endT) { auto.endT = t; return; }
    // مهلة بقدر قراءة شاشة كاملة بالسرعة نفسها، ثم الصفحة التالية
    if (t - auto.endT < Math.max(1500, innerHeight / (14 * speed()) * 1000) || S.page() >= S.max) return;
    auto.endT = 0; sessionStorage.setItem('ms-auto', '1');
    S.step(1); setTimeout(() => S.spread.scrollIntoView({ block: 'start' }), 300);
  }
  function play(on) {
    auto.run = on; auto.t = 0; cancelAnimationFrame(auto.raf);
    pill.querySelector('[data-x="pp"]').innerHTML = on ? svg('M8 5v14M16 5v14') : svg('M7 4l13 8-13 8z');
    pill.querySelector('[data-x="pp"]').setAttribute('aria-label', on ? 'إيقاف مؤقت' : 'تابع التمرير');
    if (on) { setHidden(true); auto.raf = requestAnimationFrame(tick); }
  }
  function autoOn(on) {
    auto.on = on; pill.hidden = !on; showSpeed();
    if (!on) { play(false); sessionStorage.removeItem('ms-auto'); setHidden(false); return sheetSync(); }
    // في مصحف يقلّب صفحاته في مكانها: التمرير التلقائي يكون في العرض العمودي المتصل
    if (!tf.on && S.canVertical && !S.vertical()) S.setVertical(true);
    play(true);
    sheetSync();
  }
  pill.addEventListener('click', (e) => {
    const b = e.target.closest('[data-x]'); if (!b) return;
    const x = b.dataset.x, v = speed();
    if (x === 'pp') play(!auto.run);
    else if (x === 'x') autoOn(false);
    else { put('mathaba-auto-speed', Math.min(4, Math.max(1, v + (x === '+' ? 0.5 : -0.5)))); showSpeed(); sheetSync(); }
  });
  const pause = (e) => { if (auto.run && !e.target.closest?.('.ms-auto, .ms-rd')) play(false); };
  addEventListener('touchstart', pause, { passive: true }); addEventListener('wheel', pause, { passive: true });
  addEventListener('keydown', (e) => { if (auto.on && e.code === 'Space' && !e.target.closest?.('input,textarea,button')) { e.preventDefault(); play(!auto.run); } });

  // ---------- المصحف مع التفسير ----------
  // بطاقة لكل آية: نصها بخط المصحف وتحته التفاسير المختارة. النص من ملفات تعاهد (/تعاهد/ج/N.json: {الصفحة: [[سورة، آية، نص]]}).
  // والتفاسير من ملفات فسر (فهرسها /data/tafsir-books.json)، آيةً آية حين تقترب البطاقة من الشاشة.
  const tf = { on: false, box: null, pages: [], juz: new Map(), books: null, cache: new Map(), io: null, pio: null, busy: false };
  const DEF_BOOKS = ['ar-tafsir-al-mukhtasar'];
  const chosen = () => { try { const v = JSON.parse(get('mathaba-tf-books', 'null')); return Array.isArray(v) && v.length ? v : DEF_BOOKS; } catch { return DEF_BOOKS; } };
  const booksP = () => (tf.books ||= fetch(`${ROOT}data/tafsir-books.json`).then((r) => r.json()).catch((e) => { tf.books = null; throw e; }));
  if (canTf && !D.getElementById('ms-hafs')) {
    const st = D.createElement('style'); st.id = 'ms-hafs';
    st.textContent = `@font-face{font-family:'ms-hafs';src:url('${ROOT}data/hafs.ttf') format('truetype');font-display:swap}`;
    D.head.append(st);
  }
  async function juzText(n) {
    await S.data();
    const j = S.juzOfPage(n);
    if (!tf.juz.has(j)) tf.juz.set(j, fetch(`${ROOT}تعاهد/ج/${j}.json`).then((r) => r.json()).catch((e) => { tf.juz.delete(j); throw e; }));
    return (await tf.juz.get(j))[n] || [];
  }
  // نصوص كتب التفسير من ملفات فسر، وفي فهرس الكتب أوائل حزمها p0 وp1 … [[سورة، آية]، …] (انظر fetchText في sites/fasr/src/lib/kutub-text.ts)
  async function tafsirText(meta, slug, s, a) {
    const parts = (meta.books.find((b) => b[0] === slug) || [])[5];
    const k = (parts || []).filter(([x, y]) => x < s || (x === s && y <= a)).length - 1;
    if (k < 0) return '';
    const u = `${ROOT}فسر/data/tafsir/${slug}/p${k}.json`;
    if (!tf.cache.has(u)) tf.cache.set(u, fetch(u).then((r) => { if (!r.ok) throw 0; return r.json(); }).catch(() => { tf.cache.delete(u); throw new Error('تعذّر جلب التفسير'); }));
    const row = (await tf.cache.get(u)).find((r) => r[0] === s && r[1] <= a && a <= r[2]);
    return row ? row[3] : '';
  }
  function render(t) {
    const notes = [];
    let h = esc(t.replace(/\[\[([\s\S]+?)\]\]/g, (_, n) => { notes.push(n.trim()); return `\u0001${notes.length}\u0002`; }))
      .replace(/﴿([^﴾]*)﴾/g, '<span class="ms-tf-qq">﴿$1﴾</span>')
      .replace(/\u0001(\d+)\u0002/g, (_, n) => `<sup>(${ar(n)})</sup>`);
    h = h.split(/\n+/).filter((x) => x.trim()).map((x) => `<p>${x}</p>`).join('');
    if (notes.length) h += `<div class="ms-tf-n">${notes.map((n, i) => `<p>(${ar(i + 1)}) ${esc(n)}</p>`).join('')}</div>`;
    return h;
  }
  async function fillCard(card) {
    if (card.dataset.done) return; card.dataset.done = '1';
    const [s, a] = card.dataset.a.split(':').map(Number);
    let meta;
    try { meta = await booksP(); } catch { card.querySelector('.ms-tf-b').innerHTML = '<p class="ms-muted">تعذّر تحميل فهرس التفاسير.</p>'; return; }
    const names = new Map(meta.books.map((b) => [b[0], b]));
    const list = chosen().filter((x) => names.has(x));
    const box = card.querySelector('.ms-tf-b');
    box.innerHTML = list.map((x) => `<div class="ms-tf-t" data-b="${x}">${list.length > 1 ? `<h4>${esc(names.get(x)[3])}: ${esc(names.get(x)[2])}</h4>` : ''}<p class="ms-muted">…</p></div>`).join('');
    await Promise.all(list.map(async (x) => {
      const el = box.querySelector(`[data-b="${x}"]`);
      try {
        const [t, prev] = await Promise.all([tafsirText(meta, x, s, a), a > 1 ? tafsirText(meta, x, s, a - 1).catch(() => '') : '']);
        el.lastElementChild.outerHTML = !t.trim() ? '<p class="ms-muted">لا كلام له على هذه الآية.</p>'
          : t === prev ? '<p class="ms-muted">فسّرها مع الآية السابقة.</p>' : `<div class="ms-tf-x">${render(t)}</div>`;
      } catch { el.lastElementChild.outerHTML = '<p class="ms-muted">تعذّر جلب التفسير. تحقق من الاتصال.</p>'; }
    }));
  }
  async function pageBlock(n) {
    const rows = await juzText(n), d = await S.data();
    const sec = D.createElement('section');
    sec.className = 'ms-tf-p'; sec.dataset.p = n;
    sec.innerHTML = `<h3 class="ms-tf-h"><span>${esc(S.nameOf(n) || '')}</span><span>الجزء ${ar(S.juzOfPage(n))} · الصفحة ${ar(n)}</span></h3>` +
      rows.map(([s, a, t]) => (a === 1 ? `<h2 class="ms-tf-s">سورة ${esc(d.s[s - 1][1])}</h2>` : '') +
        `<article class="ms-tf-a" data-a="${s}:${a}"><p class="ms-tf-q">${esc(t)} <span class="ms-tf-num">${ar(a)}</span></p><div class="ms-tf-b"></div></article>`).join('');
    sec.querySelectorAll('.ms-tf-a').forEach((c) => tf.io.observe(c));
    tf.pio.observe(sec);
    return sec;
  }
  async function more(dir) {
    if (tf.busy || !tf.on) return; tf.busy = true;
    try {
      const n = dir > 0 ? Math.max(...tf.pages) + 1 : Math.min(...tf.pages) - 1;
      if (n >= 1 && n <= S.max) {
        const sec = await pageBlock(n);
        if (!tf.on) return;
        if (dir > 0) tf.box.querySelector('.ms-tf-end').before(sec);
        else { const h0 = H.scrollHeight; tf.box.querySelector('.ms-tf-start').after(sec); scrollBy(0, H.scrollHeight - h0); }
        tf.pages.push(n);
      }
      tf.box.querySelector('.ms-tf-start').hidden = Math.min(...tf.pages) <= 1;
    } catch {} finally { tf.busy = false; }
    near();
  }
  // ما دامت نهاية العرض قريبة من الشاشة تُحمَّل الصفحة التالية (المراقب لا ينبّه ثانية إن بقيت ظاهرة)
  function near() {
    const e = tf.on && tf.box?.querySelector('.ms-tf-end');
    if (e && tf.pages.length && e.getBoundingClientRect().top < innerHeight + 900) setTimeout(() => more(1), 50);
  }
  async function tfFrom(n, ayah) {
    tf.pages = [];
    tf.box.querySelectorAll('.ms-tf-p').forEach((x) => x.remove());
    try {
      const sec = await pageBlock(n);
      tf.box.querySelector('.ms-tf-end').before(sec); tf.pages = [n];
    } catch { tf.box.querySelector('.ms-tf-end').innerHTML = '<p class="ms-muted">تعذّر تحميل نص الصفحة.</p>'; return; }
    tf.box.querySelector('.ms-tf-start').hidden = n <= 1;
    const card = ayah && tf.box.querySelector(`.ms-tf-a[data-a="${ayah}"]`);
    (card || tf.box).scrollIntoView({ block: 'start' });
    if (card) { card.classList.add('ms-flash-c'); setTimeout(() => card.classList.remove('ms-flash-c'), 2000); }
    near();
  }
  function tfOn(on) {
    if (!canTf) return;
    tf.on = on; put('mathaba-view-tf', on ? '1' : null);
    H.classList.toggle('ms-tfon', on);
    if (!on) {
      tf.io?.disconnect(); tf.pio?.disconnect(); tf.box?.remove(); tf.box = null; S.hook(null);
      S.go(S.page()); return sheetSync();
    }
    tf.box = D.createElement('div'); tf.box.className = 'ms-tf'; tf.box.dataset.noMore = ''; // قراءة متصلة: لا يُطوى التفسير بـ«المزيد»
    tf.box.innerHTML = '<div class="ms-tf-bar"><b>المصحف مع التفسير</b><button type="button" class="ms-tf-books">التفاسير</button><button type="button" class="ms-tf-off">ارجع إلى المصحف</button></div>' +
      '<button type="button" class="ms-tf-start ms-btn">الصفحة السابقة</button><div class="ms-tf-end"></div>';
    S.spread.after(tf.box);
    tf.io = new IntersectionObserver((es) => es.forEach((e) => { if (e.isIntersecting) { tf.io.unobserve(e.target); fillCard(e.target); } }), { rootMargin: '600px 0px' });
    // الصفحة التي يقرؤها القارئ: التي تعبر منتصف الشاشة
    tf.pio = new IntersectionObserver((es) => es.forEach((e) => { if (e.isIntersecting) S.track(+e.target.dataset.p); }), { rootMargin: '-45% 0px -55% 0px' });
    new IntersectionObserver((es) => { if (es[0].isIntersecting) more(1); }, { rootMargin: '900px 0px' }).observe(tf.box.querySelector('.ms-tf-end'));
    tf.box.querySelector('.ms-tf-start').onclick = () => more(-1);
    tf.box.querySelector('.ms-tf-off').onclick = () => tfOn(false);
    tf.box.querySelector('.ms-tf-books').onclick = () => { openSheet(); sheet.querySelector('.ms-rd-books')?.scrollIntoView(); };
    // التنقل من الشريط والفهرس والمسطرة يقع في هذا العرض بدل تقليب الصفحات
    S.hook({
      step: (d) => { const n = S.page() + d; if (n < 1 || n > S.max) return true; go(n); return true; },
      go: (n, ayah) => { go(n, ayah); return true; },
    });
    function go(n, ayah) {
      const sec = tf.box.querySelector(`.ms-tf-p[data-p="${n}"]`);
      if (sec) { (ayah && sec.querySelector(`.ms-tf-a[data-a="${ayah}"]`) || sec).scrollIntoView({ block: 'start', behavior: 'smooth' }); S.track(n); }
      else { S.track(n); tfFrom(n, ayah); }
    }
    tfFrom(S.page(), location.hash.match(/^#(\d+:\d+)/)?.[1]);
    sheetSync();
  }

  // ---------- النافذة ----------
  const sheet = D.createElement('dialog');
  sheet.className = 'ms-rd'; sheet.setAttribute('aria-label', 'إعدادات القراءة');
  sheet.innerHTML = `<div class="ms-rd-h"><h2>إعدادات القراءة</h2><button type="button" class="ms-rd-x" aria-label="إغلاق">✕</button></div>
    ${canTf ? `<h3>العرض</h3><div class="ms-seg" data-k="view"><button type="button" data-v="m">المصحف</button><button type="button" data-v="tf">المصحف مع التفسير</button></div>
    <div class="ms-rd-books" hidden><h3>التفاسير <small class="ms-muted">اختر واحدًا أو أكثر</small></h3><div class="ms-chips"><p class="ms-muted">…</p></div></div>` : ''}
    <h3>التمرير والتصفح</h3>
    ${S.canVertical ? `<div class="ms-row"><span>أسلوب التنقل بين الصفحات</span><div class="ms-seg" data-k="scroll"><button type="button" data-v="h">أفقي</button><button type="button" data-v="v">عمودي</button></div></div>` : ''}
    <div class="ms-row"><span>الضغط على المصحف</span><div class="ms-seg" data-k="tap"><button type="button" data-v="a">الآية</button><button type="button" data-v="w">الكلمة</button></div></div>
    <div class="ms-row"><span>آيات للنسخ والمشاركة</span><button type="button" class="ms-btn" data-pick>حدّد آيات</button></div>
    <div class="ms-row"><span>لوحة الآية <small class="ms-muted">(العمود على الشاشات العريضة)</small></span><div class="ms-seg" data-k="panel"><button type="button" data-v="tap">بالضغط</button><button type="button" data-v="dock">عمود ثابت</button></div></div>
    <label class="ms-row"><span>التمرير التلقائي</span><input type="checkbox" class="ms-sw" data-k="auto"></label>
    <label class="ms-row ms-rng"><span>سرعته</span><input type="range" min="1" max="4" step="0.5" data-k="speed"><output data-o="speed"></output></label>
    ${window.matchMedia('(max-width: 900px)').matches ? '<label class="ms-row"><span>المصحف بملء الشاشة</span><input type="checkbox" class="ms-sw" data-k="full"></label>' : ''}
    <label class="ms-row"><span>إخفاء الأشرطة أثناء القراءة</span><input type="checkbox" class="ms-sw" data-k="hide"></label>
    <h3>المظهر والخط</h3>
    ${canTf ? `<label class="ms-row ms-rng"><span>حجم المصحف</span><input type="range" min="1" max="2" step="0.1" data-k="zoom"><output data-o="zoom"></output></label>` : ''}
    <div class="ms-rd-c"></div>`;
  D.body.append(sheet);
  sheet.querySelector('.ms-rd-x').onclick = () => sheet.close();
  sheet.addEventListener('click', (e) => { if (e.target === sheet) sheet.close(); });
  const pct = (z) => `${ar(Math.round(z * 100))}٪`;
  function sheetSync() {
    const seg = (k, v) => sheet.querySelectorAll(`.ms-seg[data-k="${k}"] button`).forEach((b) => b.setAttribute('aria-pressed', String(b.dataset.v === v)));
    seg('view', tf.on ? 'tf' : 'm'); seg('scroll', S.vertical() ? 'v' : 'h'); seg('panel', get('mathaba-panel', 'tap')); seg('tap', D.querySelector('.mt-menu [data-m][aria-checked="true"]')?.dataset.m);
    const bk = sheet.querySelector('.ms-rd-books'); if (bk) bk.hidden = !tf.on;
    const q = (k) => sheet.querySelector(`[data-k="${k}"]`);
    q('auto').checked = auto.on; q('hide').checked = hideOn();
    if (q('full')) q('full').checked = get('mathaba-full', '1') !== '0';
    q('speed').value = speed(); sheet.querySelector('[data-o="speed"]').textContent = `${ar(speed()).replace('.', '٫')}×`;
    if (q('zoom')) { const z = +get('mathaba-zoom', '1') || 1; q('zoom').value = z; sheet.querySelector('[data-o="zoom"]').textContent = pct(z); }
    // التمرير العمودي لا معنى له في عرض التفسير (هو متصل أصلًا)
    sheet.querySelectorAll('.ms-seg[data-k="scroll"] button').forEach((b) => { b.disabled = tf.on; });
  }
  async function drawBooks() {
    const box = sheet.querySelector('.ms-chips'); if (!box) return;
    try {
      const m = await booksP(), c = chosen();
      // الأشهر أولًا ثم البقية بترتيب الوفاة
      const TOP = ['ar-tafsir-al-mukhtasar', 'ar-tafsir-muyassar', 'ar-tafsir-as-saadi', 'ar-tafsir-ibn-kathir', 'ar-tafsir-al-tabari', 'ar-tafsir-al-baghawi', 'ar-tafsir-al-jalalayn', 'ar-tafseer-al-qurtubi'];
      const bs = [...m.books].sort((a, b) => ((TOP.indexOf(a[0]) + 1 || 99) - (TOP.indexOf(b[0]) + 1 || 99)) || (a[4] || 0) - (b[4] || 0));
      box.innerHTML = bs.map((b) => `<button type="button" data-b="${b[0]}" aria-pressed="${c.includes(b[0])}" title="${esc(b[2])}">${esc(b[0] === 'ar-tafsir-muyassar' || b[0] === 'ar-tafsir-al-mukhtasar' ? b[2] : b[3])}</button>`).join('');
    } catch { box.innerHTML = '<p class="ms-muted">تعذّر تحميل فهرس التفاسير.</p>'; }
  }
  sheet.addEventListener('click', (e) => {
    if (e.target.closest('[data-pick]')) { sheet.close(); D.querySelector('.mt-menu [data-sel]')?.click(); return; }
    const sb = e.target.closest('.ms-seg button');
    if (sb && !sb.disabled) {
      const k = sb.parentElement.dataset.k, v = sb.dataset.v;
      if (k === 'view' && (v === 'tf') !== tf.on) { tfOn(v === 'tf'); drawBooks(); }
      if (k === 'tap') D.querySelector(`.mt-menu [data-m="${v}"]`)?.click(); // زر الضغطة (mushaf-tap.js)
      if (k === 'scroll') S.setVertical(v === 'v');
      if (k === 'panel') { put('mathaba-panel', v === 'dock' ? 'dock' : null); dispatchEvent(new Event('mathaba:panel-mode')); }
      return sheetSync();
    }
    const bb = e.target.closest('.ms-chips button[data-b]');
    if (bb) {
      let c = chosen(); const b = bb.dataset.b;
      c = c.includes(b) ? c.filter((x) => x !== b) : [...c, b];
      if (!c.length) return;
      put('mathaba-tf-books', JSON.stringify(c)); bb.setAttribute('aria-pressed', String(c.includes(b)));
      if (tf.on) { const n = S.page(); tf.box.querySelectorAll('.ms-tf-a').forEach((x) => { delete x.dataset.done; }); tfFrom(n); }
    }
  });
  sheet.addEventListener('input', (e) => {
    const k = e.target.dataset.k;
    if (k === 'speed') { put('mathaba-auto-speed', e.target.value); showSpeed(); }
    if (k === 'zoom') { put('mathaba-zoom', e.target.value === '1' ? null : e.target.value); zoom(e.target.value); }
    if (k === 'speed' || k === 'zoom') sheetSync(); // لا لمفاتيح التشغيل: حدث input يسبق change فيُرجعها
  });
  sheet.addEventListener('change', (e) => {
    const k = e.target.dataset.k;
    if (k === 'auto') { autoOn(e.target.checked); if (e.target.checked) sheet.close(); }
    if (k === 'full') window.mathabaFull?.set(e.target.checked);
    if (k === 'hide') { put('mathaba-hidebars', e.target.checked ? null : '0'); setHidden(false); }
  });
  function openSheet() {
    sheetSync(); drawBooks();
    const c = sheet.querySelector('.ms-rd-c');
    if (!c.childNodes.length) {
      if (window.mathabaColorPanel) { const h = D.createElement('div'); c.append(Object.assign(D.createElement('h3'), { textContent: 'لون الخلفية' }), h); window.mathabaColorPanel(h); }
      else c.innerHTML = `<p class="ms-row"><span>لون الخلفية والخطوط</span><a class="ms-btn" href="${ROOT}إعدادات/">من الإعدادات</a></p>`;
    }
    sheet.showModal();
  }

  // ---------- البدء ----------
  zoom(get('mathaba-zoom', '1'));
  addEventListener('mathaba:spread', topLabel);
  S.data().then(topLabel).catch(() => {}); topLabel(); onScroll();
  if (canTf && get('mathaba-view-tf', '') === '1') tfOn(true);
  if (sessionStorage.getItem('ms-auto') === '1') autoOn(true);
  H.style.setProperty('--ms-pillb', `${bottomPad() + 12}px`);
  new ResizeObserver(() => H.style.setProperty('--ms-pillb', `${bottomPad() + 12}px`)).observe(S.bar);
})();
