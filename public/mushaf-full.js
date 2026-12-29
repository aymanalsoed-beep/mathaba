// المصحف بملء الشاشة على الجوال واللوحي، في مثابة وأقسامها (يحمّله الإطار المشترك mushaf-shell.js، وتنسيقه آخر mushaf-shell.css).
// الأصل صفحة المصحف وحدها، ويقلّبها السحب. والضغط على موضع خالٍ يُظهر شريطي الأدوات (وفي مكنز لوح قراءات الصفحة)، والضغط على كلمة أو آية
// يفتح لوحها في النصف الأسفل ويبقى المصحف فوقه يُمرَّر. ويعود ملء الشاشة بعلامة الإغلاق أو بضغطة على موضع خالٍ.
// الأصناف على <html>: mf ملء الشاشة، وmf-ui الأدوات ظاهرة، وmf-sheet لوح مفتوح، وmf-hm لوح قراءات الصفحة في مكنز.
// المفتاح mathaba-full: '0' لمن أوقفه من «إعدادات القراءة». وزر القوائم يعيد الصفحة المعتادة حتى يُغلقها القارئ.
(() => {
  const S = window.mathabaShell; if (!S) return;
  const D = document, H = D.documentElement, C = H.classList, FIT = matchMedia('(max-width: 900px), (orientation: landscape) and (max-height: 500px)');
  const on = (c) => C.contains(c), wanted = () => { try { return localStorage.getItem('mathaba-full') !== '0'; } catch { return true; } };
  const $ = (q) => D.querySelector(q);
  let force = false; // فتحه بزره وإن كان موقوفًا في الإعدادات
  let menus = false; // فتح القارئ القوائم: الصفحة المعتادة

  // ---------- الشريط العلوي: القوائم، والفهرس من اسم السورة، وعلامة الإغلاق ----------
  const top = $('.ms-top');
  const btn = (cls, label, html) => { const b = D.createElement('button'); b.type = 'button'; b.className = cls; b.title = label; b.setAttribute('aria-label', label); b.innerHTML = html; return b; };
  const menuB = btn('ms-tb mf-only', 'القوائم والأقسام', '<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M4 7h16M4 12h16M4 17h16"/></svg>');
  const xB = btn('mf-only mf-x', 'إخفاء الأدوات والعودة إلى ملء الشاشة', '✕');
  top.prepend(menuB); top.append(xB);
  menuB.onclick = () => { menus = true; sync(); scrollTo(0, 0); };
  xB.onclick = () => { if (on('ms-fxon')) return $('.ms-close').click(); closeSheets(); ui(false); }; // والفهرس المفتوح يُغلق وحده
  top.querySelector('.ms-tt').addEventListener('click', () => { if (on('mf')) S.bar.querySelector('.ms-label').click(); });
  // زر التركيز في الشريط السفلي هو زر ملء الشاشة هنا
  addEventListener('click', (e) => {
    if (!FIT.matches || !e.target.closest?.('.ms-bar [data-t="focus"]')) return;
    e.preventDefault(); e.stopImmediatePropagation();
    if (on('mf')) return ui(false);
    menus = false; force = true; sync(); scrollTo(0, 0);
  }, true);

  // ---------- الأدوات ----------
  // ما فوق الوجه يُزاد في أعلاه بقدر الشريط ويُمرَّر بقدره، فلا يتحرك السطر من تحت إصبع القارئ ويصل إلى أول الصفحة بالتمرير
  let pad = 0;
  function setPad() {
    const tools = $('.mf-tools'), h = on('mf-ui') ? Math.round(top.offsetHeight + (tools?.offsetParent !== null && tools ? tools.offsetHeight : 0)) : 0;
    if (h === pad) return;
    const d = h - pad; pad = h; H.style.setProperty('--mf-pad', `${h}px`); H.style.setProperty('--mf-toph', `${top.offsetHeight}px`);
    scrollBy({ top: d, behavior: 'instant' });
  }
  function ui(v) {
    if (v && !on('mf')) return;
    C.toggle('mf-ui', v); if (!v) C.remove('mf-hm');
    H.style.setProperty('--mf-toph', `${top.offsetHeight}px`); setPad(); sheetSync();
  }
  // ---------- الألواح ----------
  const sheets = () => [D.getElementById('panel'), $('.mt-sheet'), $('.mt-card')].filter(Boolean);
  const open = (e) => (e.matches('.mt-sheet, .panel[data-base]') ? e.classList.contains('open') : !e.hidden);
  let was = false, uiWas = false;
  function sheetSync() {
    const any = on('mf') && (sheets().some(open) || on('mf-hm'));
    C.toggle('mf-sheet', any);
    if (any === was) return; was = any;
    if (any) { uiWas = on('mf-ui'); if (!uiWas) { C.add('mf-ui'); setPad(); } setTimeout(reveal, 260); }
    else if (!uiWas) ui(false);
  }
  function closeSheets() {
    C.remove('mf-hm');
    for (const e of sheets()) if (open(e)) e.querySelector('#panel-x, #closeP, .mt-x')?.click();
    sheetSync();
  }
  // الكلمة أو الآية المفتوحة تبقى ظاهرة بين الشريط واللوح
  function reveal() {
    if (!on('mf-sheet')) return;
    const w = [...S.spread.querySelectorAll('.pg :is(.on, .mt-on, .mt-w)')].find((x) => x.offsetParent); if (!w) return;
    const r = w.getBoundingClientRect(), a = top.getBoundingClientRect().bottom + ($('.mf-tools')?.getClientRects().length ? $('.mf-tools').getBoundingClientRect().height : 0) + 8, b = innerHeight * 0.5 - 12;
    if (r.top < a || r.bottom > b) scrollBy({ top: r.top - (a + b) / 2 + r.height / 2, behavior: 'smooth' });
  }
  const mo = new MutationObserver(() => { clearTimeout(mo.t); mo.t = setTimeout(sheetSync, 0); });
  const watch = () => sheets().forEach((e) => mo.observe(e, { attributes: true, attributeFilter: ['class', 'hidden'] }));

  // ---------- الضغط على موضع خالٍ ----------
  D.addEventListener('click', (e) => {
    if (!on('mf') || e.defaultPrevented) return;
    const t = e.target;
    if (t.closest('[data-mf-x]')) { C.remove('mf-hm'); sheetSync(); return; }
    if (t.closest('.w, .mk, .ln.hdr, .ln.sh, a, button, input, select, textarea, label, dialog, .hm, .panel, .drawer, .mf-tools, [class^="ms-"]:not(body), [class^="mt-"], [data-a]') || !(t === D.body || t === H || t.closest('.mf-path, .spread'))) return;
    if (on('mf-ui')) { closeSheets(); return ui(false); }
    ui(true);
    if ($('.hm')) { uiWas = true; C.add('mf-hm'); C.add('mf-sheet'); was = true; }
  });

  // ---------- متى يكون ملء الشاشة ----------
  // ما دام الوجه معروضًا: لا في «المصحف مع التفسير» ولا النص المتصل والحواشي ولا تبويبات القسم الأخرى
  function sync() {
    const v = FIT.matches && !menus && (force || wanted()) && !on('ms-off') && !on('ms-tfon') && getComputedStyle(S.spread).display !== 'none';
    if (v === on('mf')) return;
    C.toggle('mf', v);
    if (!v) { C.remove('mf-ui', 'mf-sheet', 'mf-hm'); was = false; pad = 0; H.style.setProperty('--mf-pad', '0px'); }
    refit();
  }
  const refit = () => { S.fit(); setTimeout(S.fit, 60); };
  new MutationObserver(() => sync()).observe(H, { attributes: true, attributeFilter: ['class'] });
  new ResizeObserver(() => sync()).observe(S.spread);
  FIT.addEventListener('change', () => { menus = false; sync(); });
  addEventListener('mathaba:view', () => { menus = false; setTimeout(sync, 0); });
  // اتجاه دخول الصفحة الجديدة: التالية من اليسار والسابقة من اليمين
  let last = S.page();
  addEventListener('mathaba:spread', () => { const n = S.page(); H.style.setProperty('--mf-dir', n >= last ? -1 : 1); last = n; if (!on('mf-sheet') && on('mf')) scrollTo({ top: pad, behavior: 'instant' }); });
  const tools = $('#rwbar, .reader > .vbar, body > .bar');
  if (tools) { tools.classList.add('mf-tools'); new ResizeObserver(() => { if (on('mf-ui')) setPad(); }).observe(tools); }

  window.mathabaFull = { on: () => on('mf'), ui, sheet: () => { if (!on('mf')) return false; C.add('mf-hm'); sheetSync(); return true; }, set: (v) => { try { v ? localStorage.removeItem('mathaba-full') : localStorage.setItem('mathaba-full', '0'); } catch {} menus = false; force = false; sync(); }, wanted, fits: () => FIT.matches };
  sync(); watch(); setTimeout(watch, 1500); refit();
  // تنبيه مرة واحدة لمن يفتحه أول مرة
  try {
    if (on('mf') && !localStorage.getItem('mth-mf-hint')) {
      localStorage.setItem('mth-mf-hint', '1');
      const h = D.createElement('p'); h.className = 'mf-hint'; h.textContent = 'اضغط أي موضع لتظهر الأدوات، واسحب لتقليب الصفحة';
      D.body.append(h); setTimeout(() => h.remove(), 5000);
    }
  } catch {}
})();
