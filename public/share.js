/* «شارك الفائدة» في مثابة وأقسامها: بطاقة مصوّرة لفائدة أو لنص ظلّله القارئ، تُشارك أو تُحفظ صورةً.
 * - زر صغير «شارك» بجانب كل نقل معزوّ (.naql في فسر وأفنان، والنقول في لوحة الآية).
 * - التظليل: إذا حدّد القارئ نصًّا ظهر زر «اصنع بطاقة» عند التحديد.
 * النافذة: معاينة، والنماذج ٥ إلى ١٠، وألوان مثابة الثمانية عشر (الافتراضي لون القارئ)، والمقاس مربع أو طولي،
 * ثم «مشاركة» (قائمة المشاركة في الجوال، أو نسخ الصورة) و«حفظ الصورة» (١٠٨٠ بكسل).
 * البطاقة: الآية في أعلاها بين ﴿ ﴾، والنص بخط ثمانية، والعزو في أسفلها مع الشعار وباركود يفتح الآية في مثابة.
 * العزو والآية يؤخذان من الموضع نفسه، ولا يُخترع شيء: ما لم يُعرف لا يُكتب.
 * تُرسم الصورة في جهاز القارئ (vendor/html-to-image.js و vendor/qrcode.js، يُحمَّلان عند فتح النافذة فقط).
 * يُحمِّله read-font.js، لأنه الملف المشترك الذي تحمّله مثابة والأقسام كلها. */
(function () {
  if (window.mathabaShare) return;
  window.mathabaShare = true;
  var me = document.currentScript;
  var SELF = (me && me.src || '').replace(/share\.js.*$/, '') || '/';
  var ORIGIN = 'https://mathaba.aaas.sa/';
  var AR = '٠١٢٣٤٥٦٧٨٩';
  var ar = function (n) { return String(n).replace(/\d/g, function (d) { return AR[+d]; }); };
  var esc = function (s) { return String(s == null ? '' : s).replace(/[&<>"']/g, function (c) { return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]; }); };
  var get = function (k) { try { return localStorage.getItem(k); } catch (e) { return null; } };
  var put = function (k, v) { try { localStorage.setItem(k, v); } catch (e) {} };

  // ألوان مثابة العشرون بترتيب theme.js ومعرّفاتها: s الأرضية، p الورقة، i الحبر، m الرمادي، l الخطوط، a التمييز، n الأرقام
  var P = [
    ['midad', { s: '#F5EEDC', p: '#FBF7EC', i: '#14213D', m: '#5a5646', l: '#e5dabd', a: '#14213D', n: '#B8862B' }],
    ['midad-layl', { s: '#14213D', p: '#1B2A4A', i: '#F3EBD3', m: '#b9b3a0', l: '#2c3b5e', a: '#E9B44C', n: '#E9B44C' }],
    ['sahar', { s: '#eef3f9', p: '#ffffff', i: '#0d2a47', m: '#4b6584', l: '#d8e2ee', a: '#1f4e7a', n: '#c0566a' }],
    ['ghasaq', { s: '#f2eff7', p: '#ffffff', i: '#2a1f45', m: '#665a82', l: '#e0daeb', a: '#4b3a78', n: '#c56f5a' }],
    ['duha', { s: '#f3f7fb', p: '#fffefa', i: '#0b2b4c', m: '#4a6a8a', l: '#dbe6f1', a: '#1d5fa3', n: '#c58a12' }],
    ['khalij', { s: '#edf6f6', p: '#ffffff', i: '#0c3236', m: '#4a6e72', l: '#d3e7e7', a: '#13706f', n: '#d0604a' }],
    ['fajr', { s: '#f8f0f0', p: '#ffffff', i: '#1f2547', m: '#6a6480', l: '#ecdcdd', a: '#2c3466', n: '#b0506a' }],
    ['tin', { s: '#f1e6dc', p: '#fcf7f1', i: '#3a1f14', m: '#7a5646', l: '#e3cfc0', a: '#9c4a30', n: '#9c4a30' }],
    ['kathib', { s: '#f4ead2', p: '#fdf8ea', i: '#3a2a10', m: '#7a6440', l: '#e6d6ae', a: '#8a6420', n: '#a0721e' }],
    ['hinna', { s: '#f5e9df', p: '#fdf7f2', i: '#3d170b', m: '#7d4a36', l: '#ebd2c2', a: '#a8431e', n: '#b84a22' }],
    ['zafaran', { s: '#f7efd9', p: '#fffbef', i: '#3e1a1a', m: '#7a5440', l: '#ecdcb5', a: '#7a2630', n: '#7a2630' }],
    ['tamr', { s: '#efe7dc', p: '#fbf7f0', i: '#33210f', m: '#6e5a44', l: '#ddd0bd', a: '#5a3a1a', n: '#56732f' }],
    ['qahwa', { s: '#ece3d9', p: '#faf5ef', i: '#2b1a10', m: '#6a5444', l: '#dccdbd', a: '#4e3020', n: '#7d8a3a' }],
    ['asl', { s: '#f8f7f4', p: '#ffffff', i: '#0f172a', m: '#475569', l: '#e2e0da', a: '#0f172a', n: '#0f172a' }],
    ['mushaf', { s: '#f3ead8', p: '#fbf5e6', i: '#2e2013', m: '#6b5640', l: '#e0d2b4', a: '#6b4a1f', n: '#8a6a2e' }],
    ['makhtut', { s: '#ffffff', p: '#fffdf9', i: '#111111', m: '#555555', l: '#e5e5e5', a: '#b3261e', n: '#b3261e' }],
    ['waha', { s: '#eef2ea', p: '#fbfcf8', i: '#1d3327', m: '#4f6656', l: '#d6dfd0', a: '#2f5d46', n: '#2f5d46' }],
    ['layl', { s: '#0f172a', p: '#16213a', i: '#f8f7f4', m: '#b6c0cf', l: '#26344f', a: '#f8f7f4', n: '#f8f7f4' }],
    ['siraj', { s: '#1a1612', p: '#211b15', i: '#ece2cf', m: '#b3a68f', l: '#3a3027', a: '#d9a85b', n: '#d9a85b' }],
    ['tabayun', { s: '#ffffff', p: '#ffffff', i: '#000000', m: '#222222', l: '#000000', a: '#000000', n: '#000000' }]
  ];
  var MODELS = [['٥', 'الاقتباس'], ['٦', 'الورقة'], ['٧', 'الشاهد'], ['٨', 'الفاصلة'], ['٩', 'المِرقَم'], ['١٠', 'القصاصة']];
  var SKIP = 'input, textarea, select, [contenteditable], .mushaf, .page, .pf, .msh-dlg, .msh-sel, nav, .ymn-top, .ymn-foot, .mbar';

  /* ---------- الأنماط ---------- */
  var CSS =
    "@font-face{font-family:msh-serif;src:url(" + SELF + "fonts/thmanyah/thmanyahseriftext-Regular.woff2) format('woff2');font-weight:400}" +
    "@font-face{font-family:msh-serif;src:url(" + SELF + "fonts/thmanyah/thmanyahseriftext-Bold.woff2) format('woff2');font-weight:700}" +
    "@font-face{font-family:msh-sans;src:url(" + SELF + "fonts/thmanyah/thmanyahsans-Regular.woff2) format('woff2');font-weight:400}" +
    "@font-face{font-family:msh-sans;src:url(" + SELF + "fonts/thmanyah/thmanyahsans-Bold.woff2) format('woff2');font-weight:700}" +
    // زر «شارك» بجانب النقل، وزر التظليل
    '.msh-b{display:inline-flex;align-items:center;gap:4px;margin:4px 0 0;padding:2px 10px;min-height:28px;border:1px solid currentColor;border-radius:14px;background:none;color:inherit;opacity:.7;font:inherit;font-size:.85em;cursor:pointer}' +
    '.msh-b:hover,.msh-b:focus-visible{opacity:1}' +
    '.msh-sel{position:fixed;z-index:2147483000;padding:8px 14px;border:0;border-radius:20px;background:#111;color:#fff;font:600 15px/1 system-ui,sans-serif;box-shadow:0 4px 16px #0004;cursor:pointer}' +
    // النافذة
    '.msh-dlg{position:fixed;inset:0;z-index:2147483001;background:#0007;display:flex;align-items:center;justify-content:center;font-family:msh-sans,system-ui,sans-serif;direction:rtl}' +
    '.msh-box{background:#fff;color:#1b1b1b;width:min(940px,100%);max-height:100%;overflow:auto;border-radius:20px;padding:18px;display:grid;grid-template-columns:minmax(0,1fr) minmax(0,1fr);gap:20px;position:relative}' +
    '@media (max-width:720px){.msh-dlg{align-items:flex-end}.msh-box{grid-template-columns:1fr;border-radius:20px 20px 0 0;max-height:92vh;padding:14px 14px 20px}}' +
    '.msh-x{position:absolute;top:8px;left:8px;width:40px;height:40px;border:0;border-radius:50%;background:#f1f1f1;font-size:18px;cursor:pointer}' +
    '.msh-pv{display:grid;place-items:center;background:#f1efea;border-radius:14px;padding:14px;min-height:240px}' +
    '.msh-pv .msh-c{width:min(100%,400px)}.msh-story .msh-pv .msh-c{width:min(100%,260px)}' +
    '.msh-o h3{font:700 16px/1.3 msh-sans,system-ui,sans-serif;margin:4px 0 8px}' +
    '.msh-o section+section{margin-top:16px}' +
    '.msh-mods{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:6px}' +
    '.msh-mods button,.msh-sz button,.msh-go button{font:inherit;font-size:15px;min-height:44px;border-radius:12px;border:1px solid #ddd;background:none;color:inherit;cursor:pointer;padding:4px 10px}' +
    '.msh-mods button[aria-pressed=true],.msh-sz button[aria-pressed=true]{border-color:#1b1b1b;box-shadow:inset 0 0 0 1px #1b1b1b;font-weight:700}' +
    '.msh-cols{display:grid;grid-template-columns:repeat(9,minmax(0,1fr));gap:6px}' +
    '@media (max-width:720px){.msh-pv{min-height:0;padding:10px}.msh-pv .msh-c{width:min(100%,62vw)}.msh-story .msh-pv .msh-c{width:min(100%,40vw)}.msh-go{position:sticky;bottom:-20px;background:#fff;padding:10px 0 14px;margin-bottom:-14px}.msh-cols button{min-height:30px}}' +
    '.msh-cols button{aspect-ratio:1;min-height:34px;border-radius:50%;border:2px solid;cursor:pointer;padding:0;font:700 12px/1 msh-sans,system-ui,sans-serif}' +
    '.msh-cols button[aria-pressed=true]{outline:3px solid #1b1b1b;outline-offset:2px}' +
    '.msh-sz{display:flex;gap:6px}' +
    '.msh-go{display:flex;gap:8px;margin-top:18px}.msh-go button{flex:1;font-weight:700}' +
    '.msh-go .msh-pri{background:#1b1b1b;color:#fff;border-color:#1b1b1b}' +
    '.msh-st{min-height:1.4em;margin-top:8px;font-size:14px;color:#555}' +
    '.msh-dlg button:focus-visible,.msh-b:focus-visible,.msh-sel:focus-visible{outline:3px solid #2563eb;outline-offset:2px}' +
    '.msh-off{position:fixed;left:-10000px;top:0;width:540px}' +
    // البطاقة
    '.msh-c{--tint:color-mix(in srgb,var(--a) 8%,var(--p));--tint2:color-mix(in srgb,var(--a) 14%,var(--p));container-type:inline-size;aspect-ratio:1;position:relative;overflow:hidden;border-radius:18px;background:var(--p);color:var(--i);display:flex;flex-direction:column;padding:6.5%;direction:rtl;text-align:right;font-family:msh-sans,sans-serif;box-sizing:border-box}' +
    '.msh-c *{box-sizing:border-box}' +
    '.msh-story .msh-c{aspect-ratio:9/16;padding-top:18%;padding-bottom:9%}' +
    '.msh-off .msh-c{border-radius:0}' +
    '.msh-c>:first-child,.msh-c .pg>:first-child{margin-top:auto}' +
    '.msh-c .ay0{font-family:"Amiri Quran",serif;color:var(--a);text-align:center;font-size:8cqw;line-height:1.7;margin-bottom:3cqw}' +
    '.msh-c .ay0 small{font:3.2cqw/1 msh-sans,sans-serif;color:var(--m);display:block;margin-top:.6cqw}' +
    '.msh-c .t{font-family:msh-serif,serif;white-space:pre-line}' +
    '.msh-c .ft{margin-top:auto;padding-top:3cqw}' +
    '.msh-c .ref{font:3.3cqw/1.6 msh-sans,sans-serif;color:var(--m);border-top:1px solid var(--l);padding-top:2.4cqw;margin-bottom:3cqw}' +
    '.msh-c .br{display:flex;align-items:center;gap:2.2cqw}' +
    '.msh-c .logo{width:9.5cqw;height:9.5cqw;background:url(' + SELF + 'brand/marqum.svg) center/contain no-repeat;border-radius:2cqw;flex:none}' +
    '.msh-c .nm{font:700 6.4cqw/1 "Aref Ruqaa",serif;color:var(--i)}' +
    '.msh-c .qr{margin-inline-start:auto;width:13cqw;height:13cqw;padding:1.1cqw;background:#fff;border-radius:2cqw;flex:none}' +
    '.msh-c .qr svg{display:block;width:100%;height:100%}' +
    '.msh-c .mk{font:700 24cqw/.7 msh-serif,serif;color:var(--a);opacity:.18;height:10cqw}' +
    '.m5 .t{font-size:6.8cqw;line-height:1.55;font-weight:700}' +
    '.m6{background:var(--tint);padding:5%}' +
    '.m6 .pg{flex:1;background:var(--p);border-radius:12px;padding:6cqw;display:flex;flex-direction:column;gap:2.4cqw}' +
    '.m6 .t{font-size:5.2cqw;line-height:1.7;text-align:center}' +
    '.m6 .orn{text-align:center;color:var(--n);font-size:3cqw;opacity:.7}' +
    '.m7 .t{font-size:6.6cqw;line-height:1.5;font-weight:700}' +
    '.m7 .bt{background:var(--tint);border-radius:4cqw;padding:4cqw;margin-top:3cqw;text-align:center;font:700 5.6cqw/1.6 msh-serif,serif;color:var(--a);white-space:pre-line}' +
    '.m8{align-items:center;text-align:center}' +
    '.m8 .dv{display:flex;align-items:center;gap:3cqw;width:60%;margin:2cqw 0 3cqw}' +
    '.m8 .dv:before,.m8 .dv:after{content:"";flex:1;border-top:1px solid var(--l)}' +
    '.m8 .dv i{width:5.5cqw;height:5.5cqw;background:url(' + SELF + 'brand/marqum.svg) center/contain;border-radius:50%}' +
    '.m8 .t{font-size:5.4cqw;line-height:1.7}.m8 .ft{width:100%;text-align:right}' +
    '.m9 .t{font-size:6.8cqw;line-height:1.95;color:var(--i);font-weight:700}' +
    '.m9 .t span{background:linear-gradient(transparent 38%,color-mix(in srgb,var(--a) 22%,transparent) 38%,color-mix(in srgb,var(--a) 22%,transparent) 90%,transparent 90%);-webkit-box-decoration-break:clone;box-decoration-break:clone;padding:0 .6cqw}' +
    '.m10{background:var(--tint2)}' +
    '.m10 .clip{margin:1cqw 1cqw 0;background:var(--p);padding:6cqw 6cqw 8cqw;transform:rotate(-1.4deg);clip-path:polygon(0 0,100% 0,100% 94%,94% 100%,86% 95%,76% 100%,64% 96%,52% 100%,40% 95%,28% 100%,16% 96%,6% 100%,0 95%)}' +
    '.m10 .t{font-size:6.4cqw;line-height:1.7}' +
    // النص الطويل يصغر خطه
    '.msh-c.long .t{font-size:4.6cqw!important;line-height:1.6!important}.msh-c.xlong .t{font-size:3.8cqw!important}' +
    '.msh-c.long .bt{font-size:4.4cqw}' +
    // الطولي (حالة): مساحة أكبر فالخط أكبر
    '.msh-story .msh-c .ay0{font-size:10cqw}.msh-story .msh-c .t{font-size:8.4cqw}.msh-story .m6 .t,.msh-story .m8 .t{font-size:7cqw}' +
    '.msh-story .msh-c .bt{font-size:7cqw}.msh-story .msh-c .ref{font-size:4cqw}.msh-story .msh-c.long .t{font-size:6.2cqw!important}.msh-story .msh-c.xlong .t{font-size:5cqw!important}';

  var styled = false;
  function addStyle() {
    if (styled) return; styled = true;
    var st = document.createElement('style'); st.id = 'msh-css'; st.textContent = CSS;
    (document.head || document.documentElement).appendChild(st);
  }
  var gfont = null;
  function addGoogle() {
    if (gfont) return gfont;
    var l = document.createElement('link'); l.rel = 'stylesheet';
    l.href = 'https://fonts.googleapis.com/css2?family=Amiri+Quran&family=Aref+Ruqaa:wght@700&display=swap';
    document.head.appendChild(l);
    gfont = new Promise(function (ok) { l.onload = ok; l.onerror = ok; setTimeout(ok, 4000); });
    return gfont;
  }
  var libs = null;
  function loadLibs() {
    if (libs) return libs;
    var one = function (f) { return new Promise(function (ok, no) { var s = document.createElement('script'); s.src = SELF + 'vendor/' + f; s.onload = ok; s.onerror = no; document.head.appendChild(s); }); };
    libs = Promise.all([one('html-to-image.js'), one('qrcode.js'), addGoogle()]);
    return libs;
  }

  /* ---------- استخراج الفائدة من الموضع ---------- */
  var clean = function (s) { return String(s || '').replace(/\s+/g, ' ').replace(/اقرأ في الكتاب\s*←?/g, '').replace(/النص كاملًا/g, '').trim(); };
  function citeOf(block) {
    if (!block) return '';
    var d = block.closest('[data-cite]'); if (d) return d.getAttribute('data-cite');
    var naql = block.closest('.naql') || block;
    var h = naql.querySelector('.naql-head, .src');
    if (h) {
      // «الكتاب، المؤلف (ت …)، الموضع»: فاصلة بعد اسم الكتاب، والنقطة الوسطى فاصلة (خط ثمانية يرسمها كالصفر)
      var f = h.firstElementChild, t = clean(h.textContent);
      if (f && /^(A|B)$/.test(f.tagName)) { var ft = clean(f.textContent); if (t.indexOf(ft) === 0 && t.length > ft.length) t = ft + '، ' + t.slice(ft.length).trim(); }
      return t.replace(/\s*·\s*/g, '، ').replace(/،\s*\(/g, ' (').replace(/،\s*،/g, '،');
    }
    var c = block.querySelector('.cite'); if (c) return clean(c.textContent).replace(/^\(|\)$/g, '');
    return '';
  }
  function ayahOf(el) {
    var d = el && el.closest('[data-ayah]');
    var k = d && d.getAttribute('data-ayah');
    if (!k) {
      var p = decodeURIComponent(location.pathname), m = p.match(/^\/(\d{1,3})\/(\d{1,3})\/?$/) || p.match(/\/آية\/(\d{1,3})\/(\d{1,3})\/?$/);
      if (m) k = m[1] + ':' + m[2];
    }
    var x = /^(\d+):(\d+)/.exec(k || '');
    return x && +x[1] >= 1 && +x[1] <= 114 ? { s: +x[1], a: +x[2] } : null;
  }
  var FX = null, JUZ = {};
  function ayahText(ay) {
    FX = FX || fetch('/fihris.json').then(function (r) { return r.json(); }).catch(function () { return null; });
    return FX.then(function (fx) {
      if (!fx) return null;
      var sr = fx.s[ay.s - 1], ap = fx.ap[ay.s - 1] || [], pg = 0, j = 1, i;
      for (i = 0; i < ap.length; i++) if (ap[i][0] <= ay.a) pg = ap[i][1];
      for (i = 0; i < fx.j.length; i++) if (fx.j[i][1] <= pg) j = fx.j[i][0];
      JUZ[j] = JUZ[j] || fetch('/تعاهد/ج/' + j + '.json').then(function (r) { return r.json(); }).catch(function () { return null; });
      return JUZ[j].then(function (d) {
        var t = '';
        Object.keys(d || {}).forEach(function (k) { d[k].forEach(function (r) { if (r[0] === ay.s && r[1] === ay.a) t = r[2]; }); });
        return t ? { text: t, surah: sr ? sr[1] : '' } : null;
      });
    });
  }

  /* ---------- البطاقة ---------- */
  var qrCache = {};
  function qr(ay) {
    var u = ORIGIN + (ay ? ay.s + '/' + ay.a + '/' : '');
    if (qrCache[u]) return qrCache[u];
    if (typeof window.qrcode !== 'function') return '';
    var q = window.qrcode(0, 'M'); q.addData(u); q.make();
    var n = q.getModuleCount(), d = '';
    for (var y = 0; y < n; y++) for (var x = 0; x < n; x++) if (q.isDark(y, x)) d += 'M' + x + ' ' + y + 'h1v1h-1z';
    return (qrCache[u] = '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ' + n + ' ' + n + '" shape-rendering="crispEdges"><path d="' + d + '" fill="#14213D"/></svg>');
  }
  function card(m, f) {
    var ay = f.ayt ? '<div class="ay0">﴿' + esc(f.ayt.text) + '﴾<small>' + esc(f.ayt.surah) + ' ' + ar(f.ay.a) + '</small></div>' : '';
    var ft = '<div class="ft">' + (f.cite ? '<div class="ref">' + esc(f.cite) + '</div>' : '') +
      '<div class="br"><i class="logo"></i><span class="nm">مثابة</span><span class="qr">' + qr(f.ay) + '</span></div></div>';
    var t = esc(f.text), len = f.text.length, cls = 'msh-c m' + (m + 5) + (len > 420 ? ' xlong' : len > 220 ? ' long' : '');
    var body;
    if (m === 0) body = ay + '<div class="mk">”</div><div class="t">' + t + '</div>' + ft;
    else if (m === 1) body = '<div class="pg">' + ay + '<div class="orn">✦</div><div class="t">' + t + '</div>' + ft + '</div>';
    else if (m === 2) body = ay + (f.bayt ? '<div class="t">' + t + '</div><div class="bt">' + esc(f.bayt) + '</div>' : '<div class="bt">' + t + '</div>') + ft;
    else if (m === 3) body = ay + '<div class="dv"><i></i></div><div class="t">' + t + '</div>' + ft;
    else if (m === 4) body = ay + '<div class="t"><span>' + t + '</span></div>' + ft;
    else body = ay + '<div class="clip"><div class="t">«' + t + '»</div></div>' + ft;
    return '<div class="' + cls + '">' + body + '</div>';
  }
  function vars(c) { var v = P[c][1], s = ''; for (var k in v) s += '--' + k + ':' + v[k] + ';'; return s; }

  /* ---------- النافذة ---------- */
  var st = { m: 0, c: 0, s: false };
  try { var sv = JSON.parse(get('mathaba-share') || '{}'); if (sv.m >= 0 && sv.m < 6) st.m = sv.m; st.s = !!sv.s; } catch (e) {}
  function readerColour() { var id = get('mathaba-skin'); for (var i = 0; i < P.length; i++) if (P[i][0] === id) return i; return 0; }
  var dlg = null, F = null, last = null;
  function open(f) {
    addStyle(); F = f; last = document.activeElement;
    st.c = readerColour();
    dlg = document.createElement('div'); dlg.className = 'msh-dlg'; dlg.setAttribute('role', 'dialog'); dlg.setAttribute('aria-modal', 'true'); dlg.setAttribute('aria-label', 'شارك الفائدة');
    dlg.innerHTML = '<div class="msh-box"><button type="button" class="msh-x" aria-label="إغلاق">✕</button>' +
      '<div class="msh-pv"></div><div class="msh-o">' +
      '<section><h3>النموذج</h3><div class="msh-mods">' + MODELS.map(function (x, i) { return '<button type="button" data-m="' + i + '"><b>' + x[0] + '</b> ' + x[1] + '</button>'; }).join('') + '</div></section>' +
      '<section><h3>اللون</h3><div class="msh-cols">' + P.map(function (x, i) { return '<button type="button" data-c="' + i + '" style="background:' + x[1].p + ';border-color:' + x[1].a + ';color:' + x[1].a + '" aria-label="لون ' + ar(i + 1) + '">' + ar(i + 1) + '</button>'; }).join('') + '</div></section>' +
      '<section><h3>المقاس</h3><div class="msh-sz"><button type="button" data-s="0">مربع</button><button type="button" data-s="1">طولي (حالة)</button></div></section>' +
      '<div class="msh-go"><button type="button" class="msh-pri" data-go="share">مشاركة</button><button type="button" data-go="save">حفظ الصورة</button></div>' +
      '<div class="msh-st" aria-live="polite"></div></div></div><div class="msh-off" aria-hidden="true"></div>';
    document.body.appendChild(dlg);
    dlg.addEventListener('click', onClick);
    dlg.addEventListener('keydown', function (e) { if (e.key === 'Escape') close(); });
    draw();
    dlg.querySelector('.msh-x').focus();
    var done = function () { if (dlg) draw(); };
    loadLibs().then(done, done);
    if (f.ay && !f.ayt) ayahText(f.ay).then(function (t) { if (t && F === f) { f.ayt = t; done(); } });
  }
  function close() { if (!dlg) return; dlg.remove(); dlg = null; F = null; if (last && last.focus) try { last.focus(); } catch (e) {} }
  function draw() {
    if (!dlg) return;
    dlg.classList.toggle('msh-story', st.s);
    var pv = dlg.querySelector('.msh-pv'), off = dlg.querySelector('.msh-off');
    pv.innerHTML = card(st.m, F); pv.firstChild.setAttribute('style', vars(st.c));
    off.innerHTML = card(st.m, F); off.firstChild.setAttribute('style', vars(st.c) + 'border-radius:0');
    off.classList.toggle('msh-story', st.s);
    [].forEach.call(dlg.querySelectorAll('[data-m]'), function (b) { b.setAttribute('aria-pressed', String(+b.dataset.m === st.m)); });
    [].forEach.call(dlg.querySelectorAll('[data-c]'), function (b) { b.setAttribute('aria-pressed', String(+b.dataset.c === st.c)); });
    [].forEach.call(dlg.querySelectorAll('[data-s]'), function (b) { b.setAttribute('aria-pressed', String(!!+b.dataset.s === st.s)); });
    put('mathaba-share', JSON.stringify({ m: st.m, s: st.s }));
  }
  function say(t) { var e = dlg && dlg.querySelector('.msh-st'); if (e) e.textContent = t; }
  var fontCSS = null;
  function embedCSS() {
    // الخطوط مضمّنة في الصورة: ثمانية من مثابة، وخط المصحف والرقعة من Google
    if (fontCSS) return fontCSS;
    var toData = function (u) { return fetch(u).then(function (r) { return r.blob(); }).then(function (b) { return new Promise(function (ok) { var fr = new FileReader(); fr.onload = function () { ok(fr.result); }; fr.readAsDataURL(b); }); }); };
    var own = [['msh-serif', 400, 'thmanyahseriftext-Regular'], ['msh-serif', 700, 'thmanyahseriftext-Bold'], ['msh-sans', 400, 'thmanyahsans-Regular'], ['msh-sans', 700, 'thmanyahsans-Bold']].map(function (x) {
      return toData(SELF + 'fonts/thmanyah/' + x[2] + '.woff2').then(function (d) { return "@font-face{font-family:" + x[0] + ";src:url(" + d + ");font-weight:" + x[1] + "}"; });
    });
    var g = fetch('https://fonts.googleapis.com/css2?family=Amiri+Quran&family=Aref+Ruqaa:wght@700&display=swap').then(function (r) { return r.text(); }).then(function (css) {
      var urls = css.match(/url\([^)]+\)/g) || [];
      return Promise.all(urls.map(function (u) { var h = u.slice(4, -1).replace(/["']/g, ''); return toData(h).then(function (d) { css = css.split(h).join(d); }); })).then(function () { return css; });
    }).catch(function () { return ''; });
    fontCSS = Promise.all(own.concat([g])).then(function (a) { return a.join('\n'); });
    return fontCSS;
  }
  function render() {
    var el = dlg.querySelector('.msh-off .msh-c');
    return Promise.all([loadLibs(), embedCSS(), document.fonts && document.fonts.ready]).then(function (r) {
      var o = { pixelRatio: 2, fontEmbedCSS: r[1], cacheBust: false };
      // سفاري يحتاج رسمة أولى لتحميل الخطوط والصور
      return window.htmlToImage.toBlob(el, o).then(function () { return window.htmlToImage.toBlob(el, o); });
    });
  }
  function fileName() { return 'مثابة' + (F.ay ? '-' + F.ay.s + '-' + F.ay.a : '') + '.png'; }
  function save(blob) {
    var a = document.createElement('a'); a.href = URL.createObjectURL(blob); a.download = fileName();
    document.body.appendChild(a); a.click(); a.remove(); setTimeout(function () { URL.revokeObjectURL(a.href); }, 4000);
  }
  function go(kind) {
    say('تُرسم الصورة…');
    render().then(function (blob) {
      if (!blob) throw new Error('blob');
      if (kind === 'save') { save(blob); say('حُفظت الصورة.'); return; }
      var file = new File([blob], fileName(), { type: 'image/png' });
      var url = ORIGIN + (F.ay ? F.ay.s + '/' + F.ay.a + '/' : '');
      if (navigator.canShare && navigator.canShare({ files: [file] })) {
        return navigator.share({ files: [file], text: url }).then(function () { say(''); }, function () { say(''); });
      }
      if (navigator.clipboard && window.ClipboardItem) {
        return navigator.clipboard.write([new window.ClipboardItem({ 'image/png': blob })]).then(function () { say('نُسخت الصورة، الصقها حيث تشاء.'); }, function () { save(blob); say('حُفظت الصورة.'); });
      }
      save(blob); say('حُفظت الصورة.');
    }).catch(function () { say('تعذّر رسم الصورة، حاول مرة أخرى.'); });
  }
  function onClick(e) {
    if (e.target === dlg) return close();
    var b = e.target.closest('button'); if (!b) return;
    if (b.classList.contains('msh-x')) return close();
    if (b.dataset.m != null) { st.m = +b.dataset.m; draw(); }
    else if (b.dataset.c != null) { st.c = +b.dataset.c; draw(); }
    else if (b.dataset.s != null) { st.s = !!+b.dataset.s; draw(); }
    else if (b.dataset.go) go(b.dataset.go);
  }
  window.mathabaShareOpen = open;

  /* ---------- زر «شارك» بجانب كل نقل ---------- */
  function fromBlock(block) {
    var naql = block.closest('.naql');
    var tEl = naql ? naql.querySelector('p.naql-text') || naql.querySelector('.naql-text') : null;
    var text = '';
    if (tEl) text = tEl.textContent;
    else { var cp = block.cloneNode(true); [].forEach.call(cp.querySelectorAll('.cite, .msh-b, .mth-more, details'), function (x) { x.remove(); }); text = cp.textContent; }
    text = clean(text).replace(/^«|»$/g, '');
    var bayt = naql && naql.querySelector('.bayt') ? clean(naql.querySelector('.bayt span').textContent) : '';
    return { text: text, cite: citeOf(block), ay: ayahOf(block), bayt: bayt };
  }
  function addBtn(host, block) {
    if (host.querySelector(':scope > .msh-b')) return;
    var b = document.createElement('button'); b.type = 'button'; b.className = 'msh-b'; b.textContent = 'شارك';
    b.setAttribute('aria-label', 'شارك هذه الفائدة بطاقةً');
    b.addEventListener('click', function (e) { e.preventDefault(); e.stopPropagation(); var f = fromBlock(block); if (f.text) open(f); });
    host.appendChild(b);
  }
  function scan(root) {
    if (!root || root.nodeType !== 1) return;
    var list = [].slice.call(root.querySelectorAll('.naql'));
    if (root.matches && root.matches('.naql')) list.push(root);
    list.forEach(function (n) { if (n.querySelector('.naql-text') && !n.closest(SKIP)) { addStyle(); addBtn(n, n); } });
    [].forEach.call(root.querySelectorAll('p > .cite, td > .cite'), function (c) { var p = c.parentNode; if (!p.closest(SKIP)) { addStyle(); addBtn(p, p); } });
  }

  /* ---------- التظليل ---------- */
  var selBtn = null, selT = 0;
  function hideSel() { if (selBtn) { selBtn.remove(); selBtn = null; } }
  function onSel() {
    clearTimeout(selT);
    selT = setTimeout(function () {
      var s = window.getSelection && window.getSelection();
      var t = s && s.rangeCount ? clean(s.toString()) : '';
      if (!t || t.length < 8 || t.length > 700 || dlg) return hideSel();
      var r = s.getRangeAt(0), node = r.commonAncestorContainer;
      var el = node.nodeType === 1 ? node : node.parentElement;
      if (!el || el.closest(SKIP)) return hideSel();
      var rc = r.getBoundingClientRect(); if (!rc.width && !rc.height) return hideSel();
      addStyle();
      if (!selBtn) {
        selBtn = document.createElement('button'); selBtn.type = 'button'; selBtn.className = 'msh-sel'; selBtn.textContent = 'اصنع بطاقة';
        selBtn.addEventListener('mousedown', function (e) { e.preventDefault(); });
        selBtn.addEventListener('click', function () {
          var block = selBtn._el.closest('.naql, p, li, dd, blockquote, article, section') || selBtn._el;
          var f = { text: selBtn._t, cite: citeOf(block), ay: ayahOf(selBtn._el) };
          hideSel(); open(f);
        });
        document.body.appendChild(selBtn);
      }
      selBtn._t = t; selBtn._el = el;
      var touch = matchMedia('(pointer: coarse)').matches; // في الجوال تحت التحديد، لأن قائمة النظام فوقه
      var top = touch ? rc.bottom + 12 : rc.top - 46;
      if (top < 8) top = rc.bottom + 12;
      if (top > innerHeight - 50) top = innerHeight - 56;
      selBtn.style.top = top + 'px';
      selBtn.style.left = Math.max(8, Math.min(innerWidth - 130, rc.left + rc.width / 2 - 60)) + 'px';
    }, 250);
  }

  function start() {
    scan(document.body);
    var pend = new Set(), raf = 0;
    new MutationObserver(function (ms) {
      ms.forEach(function (m) { m.addedNodes.forEach(function (n) { if (n.nodeType === 1 && !n.classList.contains('msh-b') && !n.classList.contains('msh-dlg') && !n.classList.contains('msh-sel')) pend.add(n); }); });
      if (pend.size && !raf) raf = requestAnimationFrame(function () { raf = 0; pend.forEach(scan); pend.clear(); });
    }).observe(document.body, { childList: true, subtree: true });
    document.addEventListener('selectionchange', onSel);
    addEventListener('scroll', hideSel, { passive: true });
  }
  if (document.body) start(); else document.addEventListener('DOMContentLoaded', start);
})();
