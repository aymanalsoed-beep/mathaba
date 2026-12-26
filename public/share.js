/* «شارك الفائدة» في مثابة وأقسامها: بطاقة مصوّرة لفائدة أو لنص ظلّله القارئ، تُشارك أو تُحفظ صورةً.
 * - زر صغير «شارك» بجانب كل نقل معزوّ (.naql في فسر وأفنان، والنقول في لوحة الآية).
 * - التظليل: إذا حدّد القارئ نصًّا ظهر زر «اصنع بطاقة» عند التحديد.
 * النافذة: معاينة، والنماذج ٥ إلى ١٠، وألوان مثابة الثمانية عشر (الافتراضي لون القارئ)، والمقاس مربع أو طولي،
 * ثم «مشاركة» (قائمة المشاركة في الجوال، أو نسخ الصورة) و«حفظ الصورة» (١٠٨٠ بكسل).
 * البطاقة: الآية في أعلاها بين ﴿ ﴾، والنص بخط ثمانية، والعزو في أسفلها مع الشعار وباركود يفتح الآية في مثابة.
 * العزو والآية يؤخذان من الموضع نفسه، ولا يُخترع شيء: ما لم يُعرف لا يُكتب.
 * الآيات: آية الموضع وما ورد في النص من آيات ثبت موضعها (malaf/ayat.js)، يختار القارئ ما يظهر منها، كاملًا أو موضع الشاهد وحده.
 * النص الطويل: سلسلة بطاقات مرقّمة، أو ملف PDF (malaf/malaf.js: window.mathabaMalaf). وصاحب الترجمة في أول البطاقة أو آخرها.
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
    // خط الآية وخط اسم مثابة من مثابة نفسها، فلا تتعلق الصورة بخدمة خارجية
    "@font-face{font-family:msh-q;src:url(" + SELF + "fonts/malaf/amiri-quran-arabic-400-normal.woff2) format('woff2')}" +
    "@font-face{font-family:msh-ruqaa;src:url(" + SELF + "fonts/malaf/aref-ruqaa-arabic-700-normal.woff2) format('woff2')}" +
    // زر «شارك» بجانب النقل، وزر التظليل
    '.msh-b{display:inline-flex;align-items:center;gap:4px;margin:4px 0 0;padding:2px 10px;min-height:28px;border:1px solid currentColor;border-radius:14px;background:none;color:inherit;opacity:.7;font:inherit;font-size:.85em;cursor:pointer}' +
    '.msh-b:hover,.msh-b:focus-visible{opacity:1}' +
    '.msh-sel{position:fixed;z-index:2147483000;border:0;border-radius:20px;background:#111;color:#fff;box-shadow:0 4px 16px #0004}' +
    // النافذة
    '.msh-dlg{position:fixed;inset:0;z-index:2147483001;background:#0007;display:flex;align-items:center;justify-content:center;font-family:msh-sans,system-ui,sans-serif;direction:rtl}' +
    '.msh-box{background:#fff;color:#1b1b1b;width:min(940px,100%);max-height:100%;overflow:auto;border-radius:20px;padding:18px;display:grid;grid-template-columns:minmax(0,1fr) minmax(0,1fr);gap:20px;position:relative}' +
    '@media (max-width:720px){.msh-dlg{align-items:flex-end}.msh-box{grid-template-columns:1fr;border-radius:20px 20px 0 0;max-height:92vh;padding:14px 14px 20px}}' +
    '.msh-x{position:absolute;top:8px;left:8px;width:40px;height:40px;border:0;border-radius:50%;background:#f1f1f1;font-size:18px;cursor:pointer}' +
    '.msh-pv{display:grid;place-items:center;background:#f1efea;border-radius:14px;padding:14px;min-height:240px}' +
    '@media (min-width:721px){.msh-pv{align-self:start;position:sticky;top:0}}' +
    '.msh-pv .msh-c{width:min(100%,400px)}.msh-story .msh-pv .msh-c{width:min(100%,260px)}' +
    '.msh-o h3{font:700 16px/1.3 msh-sans,system-ui,sans-serif;margin:4px 0 8px}' +
    '.msh-o section+section{margin-top:16px}' +
    '.msh-mods{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:6px}' +
    '.msh-mods button,.msh-sz button,.msh-go button{font:inherit;font-size:15px;min-height:44px;border-radius:12px;border:1px solid #ddd;background:none;color:inherit;cursor:pointer;padding:4px 10px}' +
    '.msh-mods button[aria-pressed=true],.msh-sz button[aria-pressed=true]{border-color:#1b1b1b;box-shadow:inset 0 0 0 1px #1b1b1b;font-weight:700}' +
    '.msh-cols{display:grid;grid-template-columns:repeat(9,minmax(0,1fr));gap:6px}' +
    '@media (max-width:720px){.msh-pv{min-height:0;padding:10px}.msh-pv .msh-c{width:min(100%,62vw)}.msh-story .msh-pv .msh-c{width:min(100%,40vw)}.msh-go{bottom:-20px}.msh-cols button{min-height:30px}}' +
    '.msh-cols button{aspect-ratio:1;min-height:34px;border-radius:50%;border:2px solid;cursor:pointer;padding:0;font:700 12px/1 msh-sans,system-ui,sans-serif}' +
    '.msh-cols button[aria-pressed=true]{outline:3px solid #1b1b1b;outline-offset:2px}' +
    '.msh-sz{display:flex;gap:6px}' +
    '.msh-go{display:flex;gap:8px;margin-top:18px;position:sticky;bottom:-18px;background:#fff;padding:10px 0 14px;z-index:1}.msh-go button{flex:1;font-weight:700}' +
    '.msh-go .msh-pri{background:#1b1b1b;color:#fff;border-color:#1b1b1b}' +
    '.msh-pc{width:100%;display:grid;place-items:center}.msh-ays{display:flex;flex-wrap:wrap;gap:6px}.msh-ays button,.msh-wd button{font:inherit;font-size:14px;min-height:40px;padding:2px 12px;border:1px solid #ddd;border-radius:20px;background:none;color:inherit;cursor:pointer}' +
    '.msh-ays button[aria-pressed=true]{border-color:#1b1b1b;box-shadow:inset 0 0 0 1px #1b1b1b;font-weight:700}' +
    '.msh-wd{margin-top:8px;border:1px solid #e3e3e3;border-radius:12px;padding:6px 8px;max-height:190px;overflow:auto}.msh-wd p{margin:0 4px 4px;font-size:13px;color:#555}' +
    '.msh-wd button.md{font:14px/1.6 msh-sans,sans-serif;min-height:34px;color:inherit;border:1px solid #ddd;border-radius:17px;padding:2px 12px;margin:0 0 6px 6px;background:none!important}.msh-wd button.md[aria-pressed=true]{border-color:#1b1b1b;font-weight:700;color:inherit!important}' +
    '.msh-wd.hl .mk{box-shadow:inset 0 -3px 0 #b8862d;color:#111}.msh-wd.hl button:not(.md)[aria-pressed=true]{background:#14213d;color:#fff}' +
    '.msh-wd button:not(.md){border:0;border-radius:8px;padding:0 5px;font:22px/1.9 msh-q,"Amiri Quran",serif;color:#777}.msh-wd button[aria-pressed=true]{background:#efe8d6;color:#111}' +
    '.msh-pn{display:flex;gap:8px;align-items:center;justify-content:center;font-size:14px;margin-top:8px}.msh-pn button{min-width:44px;min-height:40px;border:1px solid #ddd;border-radius:10px;background:#fff;font:inherit;cursor:pointer}' +
    '.msh-go.x{margin-top:8px;position:static;padding:0}.msh-go.x button{font-weight:400}.msh-dlg section[hidden],.msh-pn[hidden]{display:none}' +
    '.msh-sel{display:flex;padding:0;overflow:hidden}.msh-sel button{all:unset;box-sizing:border-box;padding:12px 16px;cursor:pointer;font:600 15px/1 system-ui,sans-serif;color:#fff}.msh-sel button+button{border-inline-start:1px solid #fff4}.msh-sel button:focus-visible{outline:3px solid #7db0ff;outline-offset:-3px}' +
    '.msh-st{min-height:1.4em;margin-top:8px;font-size:14px;color:#555}' +
    '.msh-dlg button:focus-visible,.msh-b:focus-visible,.msh-sel:focus-visible{outline:3px solid #2563eb;outline-offset:2px}' +
    '.msh-off{position:fixed;left:-10000px;top:0;width:540px}' +
    // البطاقة
    '.msh-c{--tint:color-mix(in srgb,var(--a) 8%,var(--p));--tint2:color-mix(in srgb,var(--a) 14%,var(--p));container-type:inline-size;aspect-ratio:1;position:relative;overflow:hidden;border-radius:18px;background:var(--p);color:var(--i);display:flex;flex-direction:column;padding:6.5%;direction:rtl;text-align:right;font-family:msh-sans,sans-serif;box-sizing:border-box}' +
    '.msh-c *{box-sizing:border-box}' +
    // الحالة بنسبة شاشة الجوال كاملة، وأعلاها وأسفلها فارغان لأزرار التطبيق
    '.msh-story .msh-c{aspect-ratio:1179/2556;padding-top:30%;padding-bottom:28%}' +
    '.msh-off .msh-c{border-radius:0}' +
    '.msh-c>:first-child,.msh-c .pg>:first-child{margin-top:auto}' +
    '.msh-c .ay0{font-family:msh-q,"Amiri Quran",serif;color:var(--a);text-align:center;font-size:8cqw;line-height:2.5;margin-bottom:3cqw}' + // السطر واسع لئلا تلتصق علامة الوقف بما فوقها
    '.msh-c .ay0 small{font:3.2cqw/1 msh-sans,sans-serif;color:var(--m);display:block;margin-top:2cqw}' +
    '.msh-c .ay0.md{font-size:6.2cqw}.msh-c .ay0.sm{font-size:4.6cqw}.msh-story .msh-c .ay0.md{font-size:8cqw}.msh-story .msh-c .ay0.sm{font-size:6cqw}' +
    '.msh-c .ay0 .hl{color:var(--n);border-bottom:.35cqw solid var(--n)}' + // الكلمة التي يبرزها القارئ
    '.msh-c .t{font-family:msh-serif,serif;white-space:pre-line}.msh-c .t .q,.msh-c .bt .q{font-family:msh-q,"Amiri Quran",serif;font-weight:400;color:var(--a);line-height:1}' +
    '.msh-c .who{text-align:center;font:700 6cqw/1.4 msh-serif,serif;color:var(--a);margin-bottom:3cqw}.msh-c .who small{display:block;font:3.3cqw/1.6 msh-sans,sans-serif;color:var(--m)}' +
    '.msh-c .ft .who{margin:0 0 2.4cqw;font-size:5cqw;text-align:right}.msh-c .no{font:700 3.4cqw/1 msh-sans,sans-serif;color:var(--n);margin-inline-start:2cqw}' +
    '.msh-c .hd0{text-align:center;text-wrap:balance;font:700 5cqw/1.5 msh-serif,serif;color:var(--n);margin-bottom:3cqw}.msh-story .msh-c .hd0{font-size:5.6cqw}' +
    '.msh-c .ft{margin-top:auto;padding-top:3cqw}' +
    '.msh-c .ref{font:3.3cqw/1.6 msh-sans,sans-serif;color:var(--m);border-top:1px solid var(--l);padding-top:2.4cqw;margin-bottom:3cqw}' +
    '.msh-c .br{display:flex;align-items:center;gap:2.2cqw}' +
    '.msh-c .logo{width:9.5cqw;height:9.5cqw;background:url(' + SELF + 'brand/marqum.svg) center/contain no-repeat;border-radius:2cqw;flex:none}' +
    '.msh-c .nm{font:400 6.4cqw/1 msh-ruqaa,"Aref Ruqaa",serif;color:var(--i)}' +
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
    '.msh-dlg .msh-c .bt{display:block}' + // لصفحات الأقسام نمط باسم bt لأبيات المتون
    '.msh-c.long .bt{font-size:4.4cqw}' +
    // بطاقة المقارنة: صفوف مسطّرة، الحكم في عمود ومن قال به في عمود
    '.msh-c.rows .t,.msh-c.rows .bt{font:400 3.7cqw/1.6 msh-sans,sans-serif;color:var(--i);text-align:right;white-space:normal}.msh-c.rows .t{width:100%}.msh-c.rows .t:empty,.msh-dlg .msh-c.rows .bt:empty{display:none}' +
    '.msh-c.rows .wh{font:700 4.3cqw/1.6 msh-serif,serif;color:var(--n);margin-top:2.2cqw}.msh-c.rows .wh:first-child{margin-top:0}.msh-c.rows .wh .q{font-size:5cqw}' +
    '.msh-c.rows .wr{display:grid;grid-template-columns:26cqw minmax(0,1fr);gap:2cqw;padding:.7cqw 0;border-top:1px solid var(--l)}.msh-c.rows .wr b,.msh-c.rows .wp b{color:var(--a)}' +
    '.msh-c.rows .wp{padding:1cqw 0;line-height:1.7}.msh-story .msh-c.rows .t,.msh-story .msh-c.rows .bt{font-size:5cqw!important}.msh-story .msh-c.rows .wh{font-size:5.6cqw}' +
    // «بطاقة واحدة» للمقارنة: تطول بقدر ما فيها ولا يصغر خطها
    '.msh-dlg .msh-c.tall{aspect-ratio:auto;height:auto}.msh-dlg .msh-c.tall .ft{margin-top:3cqw}' +
    // الطولي (حالة): مساحة أكبر فالخط أكبر
    '.msh-story .msh-c .ay0{font-size:10cqw}.msh-story .msh-c .t{font-size:8.4cqw}.msh-story .m6 .t,.msh-story .m8 .t{font-size:7cqw}' +
    '.msh-story .msh-c .bt{font-size:7cqw}.msh-story .msh-c .ref{font-size:4cqw}.msh-story .msh-c.long .t{font-size:6.2cqw!important}.msh-story .msh-c.xlong .t{font-size:5cqw!important}';

  var styled = false;
  function addStyle() {
    if (styled) return; styled = true;
    var st = document.createElement('style'); st.id = 'msh-css'; st.textContent = CSS;
    (document.head || document.documentElement).appendChild(st);
  }
  var libs = null;
  function loadLibs() {
    if (libs) return libs;
    var one = function (f) { return new Promise(function (ok, no) { var s = document.createElement('script'); s.src = SELF + 'vendor/' + f; s.onload = ok; s.onerror = no; document.head.appendChild(s); }); };
    libs = Promise.all([one('html-to-image.js'), one('qrcode.js')]);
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
    // فقرات الترجمة: مواضعها في السطر الذي يليها، والمتن الذي فيه الشرح
    var nx = block.nextElementSibling; if (nx && nx.matches('.cites')) return clean(nx.textContent);
    var mt = block.closest('[data-src]'); if (mt) return mt.getAttribute('data-src');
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
  // في لوح الكلمة: الكلمة نفسها تبرز في الآية (ترتيبها في نص الآية هو رقمها في معرّفها)
  function wordOf(el) { var d = el && el.closest('[data-word]'), m = d && /^\d+:\d+:(\d+)$/.exec(d.getAttribute('data-word')); return m ? [+m[1] - 1] : undefined; }
  // عنوان الفائدة إن كانت لا تُفهم بدونه (data-head، كالسورتين في المناسبة بينهما)، وdata-head-at موضعها الذي يفتحه الباركود
  function headOf(el, f) {
    var d = el && el.closest('[data-head]'); if (!d) return f;
    f.head = d.getAttribute('data-head'); f.headOn = true;
    var at = d.getAttribute('data-head-at'); if (at && !f.ay && !f.url) f.url = ORIGIN + at.replace(':', '/') + '/';
    return f;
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
  function urlOf(ay) { return ORIGIN + (ay ? ay.s + '/' + ay.a + '/' : ''); }
  function qrRects(u) {
    if (typeof window.qrcode !== 'function') return { n: 1, rects: [] };
    var q = window.qrcode(0, 'M'); q.addData(encodeURI(u)); q.make();
    var n = q.getModuleCount(), d = [];
    for (var y = 0; y < n; y++) for (var x = 0; x < n; x++) if (q.isDark(y, x)) d.push([x, y, 1, 1]);
    return { n: n, rects: d };
  }
  function qr(u) {
    if (qrCache[u]) return qrCache[u];
    var q = qrRects(u); if (!q.rects.length) return '';
    return (qrCache[u] = '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ' + q.n + ' ' + q.n + '" shape-rendering="crispEdges" style="display:block;width:100%;height:100%"><path d="' + q.rects.map(function (r) { return 'M' + r[0] + ' ' + r[1] + 'h1v1h-1z'; }).join('') + '" fill="#14213D"/></svg>');
  }
  // الآية كاملة، أو ما اختاره القارئ من كلماتها
  function ayPart(x) { var w = x.text.split(' '); return x.from == null ? x.text : w.slice(x.from, x.to + 1).join(' '); }
  function ayMarked(x) { // نص الآية وفيه ما أبرزه القارئ من كلماتها
    var o = x.from == null ? 0 : x.from;
    return ayPart(x).split(' ').map(function (w, i) { return (x.hl || []).indexOf(i + o) < 0 ? esc(w) : '<span class="hl">' + esc(w) + '</span>'; }).join(' ');
  }
  function shownAys() { return (F.ays || []).filter(function (x) { return x.on && x.text; }); }
  // الآيات داخل النص بخط المصحف ولونه، بحروفها كما كتبها صاحب النص
  function rich(t) { return esc(t).split(/(﴿[^﴾]*﴾)/).map(function (x) { return x[0] === '﴿' ? '<span class="q">' + x + '</span>' : x.replace(/[^\s<>&;]*[\u0671\u0656-\u065F\u06D6-\u06ED\u08D3-\u08FF][^\s<>&;]*/g, function (w) { return '<span class="q">' + w + '</span>'; }); }).join(''); }
  // بطاقة المقارنة (F.rows): كل سطر صف له موضعه، الكلمة عنوان، والحكم في عمود ومن قال به في عمود يليه
  function table(t) {
    if (!t) return '';
    return t.split('\n').map(function (l) {
      var m = /^([^:«﴿]{1,60}): (.*)$/.exec(l) || /^(علامة «[^»]+»): (.*)$/.exec(l);
      if (/^الوقف على ﴿/.test(l) || l === 'المصطلحات الواردة') return '<div class="wh">' + rich(l) + '</div>';
      if (m && /^«/.test(m[2])) return '<div class="wp"><b>' + esc(m[1]) + ':</b> ' + rich(m[2]) + '</div>';
      return m ? '<div class="wr"><b>' + esc(m[1]) + '</b><span>' + rich(m[2]) + '</span></div>' : '<div class="wp">' + rich(l) + '</div>';
    }).join('');
  }
  // النص الطويل سلسلةً: يُقطع عند نهاية جملة أو فاصلة أو بين كلمتين، ولا يُقطع داخل آية
  function chunks(t, max) {
    var out = [];
    while (t.length > max) {
      var cut = -1, open = function (i) { return t.lastIndexOf('﴿', i) > t.lastIndexOf('﴾', i); };
      [/[.؟!]\s/g, /[،؛:]\s/g, /\s/g].some(function (re) {
        var m; while ((m = re.exec(t)) && m.index < max) if (m.index > max * (re.source === '\\s' ? .2 : .55) && !open(m.index)) cut = m.index + 1;
        return cut > 0;
      });
      if (cut < 0) cut = max;
      out.push(t.slice(0, cut).trim()); t = t.slice(cut).trim();
    }
    if (t) out.push(t);
    return out;
  }
  // ما يُجمع بحسب اختيار القارئ (malaf/waqf.js): تُضم أقسامه إلى البطاقة ما وسعتها بحجم خطها، بالقياس لا بعدد الحروف،
  // والآية الطويلة تنفرد بالأولى، والمصطلحات تبدأ بطاقةً جديدة، والمصادر في الأخيرة
  function composed() {
    var l = F.compose(); F.text = l.join('\n');
    if (!st.series) return [F.text];
    var off = dlg.querySelector('.msh-off'), out = [];
    var fits = function (i, x, end) {
      var list = out.slice(0, i); list[i] = x; if (!end) list.push('');
      off.innerHTML = card(st.m, F, i, list); var c = off.firstChild; c.setAttribute('style', vars(st.c)); return !over(c);
    };
    if (fits(0, F.text, true)) return [F.text];
    var add = function (x, brk) {
      var k = out.length - 1;
      if (k >= 0 && !brk && fits(k, out[k] ? out[k] + '\n' + x : x)) { out[k] = out[k] ? out[k] + '\n' + x : x; return; }
      if (k < 0) { if (fits(0, x) || !shownAys().length) { out.push(x); return; } out.push(''); return add(x, true); }
      if (fits(k + 1, x)) { out.push(x); return; }
      // قسم لا تسعه بطاقة: صفوف الكلمة تتوزع ويتكرر عنوانها، والنقل الطويل يُقطع عند نهاية جملة
      var ls = x.split('\n'), h = Math.ceil(ls.length / 2);
      if (ls.length > 3) { add(ls.slice(0, h).join('\n'), brk); add(ls[0] + '\n' + ls.slice(h).join('\n')); return; }
      var p = x.length > 120 ? chunks(x, Math.ceil(x.length / 2) + 20) : [x];
      if (p.length < 2) out.push(x); else p.forEach(function (y, i) { add(y, brk && !i); });
    };
    l.forEach(function (x, i) { add(x, i === F.brk); });
    // المصادر في آخر بطاقة: إن لم تسعها مع ما فيها فبطاقة لها وحدها
    if (out.length > 1 && !fits(out.length - 1, out[out.length - 1], true)) out.push('');
    return out;
  }
  function pieces() {
    if (F.compose) return composed();
    if (!st.series || F.text.length <= LONG) return [F.text];
    var max = st.s ? 420 : 300, n = Math.ceil(F.text.length / max);
    return chunks(F.text, Math.max(160, Math.ceil(F.text.length / n) + 40)); // بطاقات متقاربة الطول، لا أخيرة بكلمتين
  }
  function card(m, f, i, list) {
    var n = list.length, ays = i ? [] : shownAys(), len = list[i].length, ln = ays.reduce(function (c, x) { return c + ayPart(x).length; }, 0);
    var cls = ln > (f.rows ? 240 : 420) ? ' sm' : ln > 170 ? ' md' : '';
    var ay = ays.map(function (x) { return '<div class="ay0' + cls + '">﴿' + ayMarked(x) + '﴾<small>' + esc(x.surah) + ' ' + ar(x.a) + '</small></div>'; }).join('');
    var who = f.who ? '<div class="who">' + esc(f.who.name) + (f.who.line ? '<small>' + esc(f.who.line) + '</small>' : '') + '</div>' : '';
    if (who && st.w === 'first') { ay = who + ay; who = ''; }
    if (!i && f.head && f.headOn) ay = '<div class="hd0">' + esc(f.head) + '</div>' + ay;
    var ft = '<div class="ft">' + who + (f.cite && (!f.rows || i === n - 1) ? '<div class="ref">' + esc(f.cite) + '</div>' : '') +
      '<div class="br"><i class="logo"></i><span class="nm">مثابة</span>' + (n > 1 ? '<span class="no">' + ar(i + 1) + ' / ' + ar(n) + '</span>' : '') + '<span class="qr">' + qr(f.url || urlOf(f.ay)) + '</span></div></div>';
    // ما على البطاقة كله يحدد حجم خطها، والآية الطويلة تأخذ من مكان النص
    var t = f.rows ? (i && i === n - 1 && !list[i] ? '<div class="wh">المصادر</div>' : table(list[i])) : rich(list[i]), total = len + ln * 1.3, big = 'msh-c m' + (m + 5) + (f.rows ? ' rows' + (st.series ? '' : ' tall') : total > 420 && !f.plain ? ' xlong' : total > 220 ? ' long' : '');
    var body, bayt = i === n - 1 && f.bayt;
    if (m === 0) body = ay + (f.plain ? '' : '<div class="mk">”</div>') + '<div class="t">' + t + '</div>' + ft;
    else if (m === 1) body = '<div class="pg">' + ay + '<div class="orn">✦</div><div class="t">' + t + '</div>' + ft + '</div>';
    else if (m === 2) body = ay + (bayt ? '<div class="t">' + t + '</div><div class="bt">' + esc(f.bayt) + '</div>' : '<div class="bt">' + t + '</div>') + ft;
    else if (m === 3) body = ay + '<div class="dv"><i></i></div><div class="t">' + t + '</div>' + ft;
    else if (m === 4) body = ay + '<div class="t">' + (f.rows ? t : '<span>' + t + '</span>') + '</div>' + ft;
    else body = ay + '<div class="clip"><div class="t">' + (f.plain ? t : '«' + t + '»') + '</div></div>' + ft;
    return '<div class="' + big + '">' + body + '</div>';
  }
  function vars(c) { var v = P[c][1], s = ''; for (var k in v) s += '--' + k + ':' + v[k] + ';'; return s; }

  /* ---------- النافذة ---------- */
  var LONG = 420; // ما زاد عليه يُعرض سلسلةً أو ملفًّا
  var st = { m: 0, c: 0, s: false, w: 'first', series: true, i: 0 };
  try { var sv = JSON.parse(get('mathaba-share') || '{}'); if (sv.m >= 0 && sv.m < 6) st.m = sv.m; st.s = !!sv.s; if (sv.w === 'last') st.w = 'last'; } catch (e) {}
  function readerColour() { var id = get('mathaba-skin'); for (var i = 0; i < P.length; i++) if (P[i][0] === id) return i; return 0; }
  var dlg = null, F = null, last = null;
  function swatches() { return P.map(function (x, i) { return '<button type="button" data-c="' + i + '" style="background:' + x[1].p + ';border-color:' + x[1].a + ';color:' + x[1].a + '" aria-label="لون ' + ar(i + 1) + '">' + ar(i + 1) + '</button>'; }).join(''); }
  function open(f) {
    addStyle(); F = f; last = document.activeElement; st.i = 0;
    st.c = readerColour(); f.text = f.text || '';
    F.ays = F.ays || (f.ay ? [{ s: f.ay.s, a: f.ay.a, on: true, main: true, hl: f.hl, mode: f.hl ? 'hl' : 'cut' }] : []);
    dlg = document.createElement('div'); dlg.className = 'msh-dlg'; dlg.setAttribute('data-no-alam', ''); dlg.setAttribute('role', 'dialog'); dlg.setAttribute('aria-modal', 'true'); dlg.setAttribute('aria-label', 'شارك الفائدة');
    var long = f.compose || f.text.length > LONG, groups = (f.groups || []).map(function (x) { return x.g; }).filter(function (g, i, l) { return l.indexOf(g) === i; });
    dlg.innerHTML = '<div class="msh-box"><button type="button" class="msh-x" aria-label="إغلاق">✕</button>' +
      '<div class="msh-pv"><div class="msh-pc"></div><div class="msh-pn" hidden><button type="button" data-i="-1" aria-label="البطاقة السابقة">→</button><span></span><button type="button" data-i="1" aria-label="البطاقة التالية">←</button></div></div><div class="msh-o">' +
      '<section class="msh-as" hidden><h3>الآيات</h3><div class="msh-ays"></div><div class="msh-wds"></div></section>' +
      (f.head ? '<section><h3>العنوان</h3><div class="msh-ays"><button type="button" data-hd="1" aria-pressed="true">' + esc(f.head) + '</button></div></section>' : '') +
      groups.map(function (g) { return '<section><h3>' + esc(g) + '</h3><div class="msh-ays">' + f.groups.map(function (x, i) { return x.g !== g ? '' : '<button type="button" data-g="' + i + '" aria-pressed="' + !!x.on + '">' + esc(x.name) + '</button>'; }).join('') + '</div></section>'; }).join('') +
      (long ? '<section class="msh-lg"><h3>النص الطويل</h3><div class="msh-sz"><button type="button" data-l="1">سلسلة بطاقات</button><button type="button" data-l="0">بطاقة واحدة</button></div></section>' : '') +
      (f.who ? '<section><h3>صاحب الترجمة</h3><div class="msh-sz"><button type="button" data-w="first">في أول البطاقة</button><button type="button" data-w="last">في آخرها</button></div></section>' : '') +
      '<section><h3>النموذج</h3><div class="msh-mods">' + MODELS.map(function (x, i) { return '<button type="button" data-m="' + i + '"><b>' + x[0] + '</b> ' + x[1] + '</button>'; }).join('') + '</div></section>' +
      '<section><h3>اللون</h3><div class="msh-cols">' + swatches() + '</div></section>' +
      '<section><h3>المقاس</h3><div class="msh-sz"><button type="button" data-s="0">مربع</button><button type="button" data-s="1">طولي (حالة)</button></div></section>' +
      '<div class="msh-go"><button type="button" class="msh-pri" data-go="share">مشاركة</button><button type="button" data-go="save">حفظ الصورة</button></div>' +
      '<div class="msh-go x"><button type="button" data-go="pdf">ملف PDF</button><button type="button" data-go="copy">نسخ النص</button></div>' +
      '<div class="msh-st" aria-live="polite"></div></div></div><div class="msh-off" aria-hidden="true"></div>';
    document.body.appendChild(dlg);
    dlg.addEventListener('click', onClick);
    dlg.addEventListener('keydown', function (e) { if (e.key === 'Escape') close(); });
    draw();
    dlg.querySelector('.msh-x').focus();
    var done = function () { if (dlg && F === f) { draw(); drawAys(); } };
    loadLibs().then(done, done);
    var texts = function () { return Promise.all(F.ays.map(function (x) { return x.text ? 0 : ayahText(x).then(function (t) { if (t) { x.text = t.text; x.surah = t.surah; } }); })).then(done); };
    texts();
    // ما ورد في النص من آيات ثبت موضعها: يُعرض على القارئ، ولا يظهر على البطاقة حتى يختاره
    if (/[﴿{]/.test(f.raw || f.text)) import(SELF + 'malaf/ayat.js').then(function (m) { return m.findAyat(f.raw || f.text, f.ay); }).then(function (r) {
      if (F !== f) return;
      r.list.slice(0, 12).forEach(function (x) { if (!F.ays.some(function (y) { return y.s === x.s && y.a === x.a; })) F.ays.push({ s: x.s, a: x.a, on: false }); });
      return texts();
    }).catch(function () {});
  }
  function drawAys() {
    var l = F.ays.filter(function (x) { return x.text; }); dlg.querySelector('.msh-as').hidden = !l.length;
    dlg.querySelector('.msh-ays').innerHTML = l.map(function (x) { return '<button type="button" data-ay="' + F.ays.indexOf(x) + '" aria-pressed="' + !!x.on + '">' + esc(x.surah) + ' ' + ar(x.a) + '</button>'; }).join('');
    dlg.querySelector('.msh-wds').innerHTML = l.filter(function (x) { return x.on && x.text.split(' ').length > 3; }).map(function (x) {
      var k = F.ays.indexOf(x), ws = x.text.split(' '), hl = x.hl = x.hl || [], waqf = x.main && F.marked;
      var modes = [['hl', waqf ? 'اختيار الكلمة' : 'إبراز كلمة'], ['cut', 'موضع الشاهد']].map(function (m) { return '<button type="button" class="md" data-md="' + m[0] + '" data-k="' + k + '" aria-pressed="' + ((x.mode || 'cut') === m[0]) + '">' + m[1] + '</button>'; }).join('');
      if (x.mode === 'hl') return '<div class="msh-wd hl">' + modes + '<p>' + (waqf ? (hl.length ? 'أحكام ما اخترته وحده.' : 'أحكام الآية كلها. تحت كل كلمة فيها حكم خط، فاضغط كلمة أو أكثر للاقتصار عليها.') : 'اضغط الكلمة لتبرز في الآية، واضغطها ثانية لتعود.') +
        (hl.length ? ' <button type="button" class="md" data-nohl="' + k + '">' + (waqf ? 'الآية كلها' : 'بلا إبراز') + '</button>' : '') + '</p>' +
        ws.map(function (w, i) { return '<button type="button" data-k="' + k + '" data-n="' + i + '"' + (waqf && F.marked.has(i) ? ' class="mk"' : '') + ' aria-pressed="' + (hl.indexOf(i) >= 0) + '">' + esc(w) + '</button>'; }).join('') + '</div>';
      return '<div class="msh-wd">' + modes + '<p>' + (x.pick != null ? 'اضغط آخر كلمة من موضع الشاهد.' : x.from == null ? 'الآية كاملة. للاقتصار على موضع الشاهد اضغط أول كلمة منه.' : 'موضع الشاهد وحده. اضغط أي كلمة لتبدأ من جديد.') + (x.from != null || x.pick != null ? ' <button type="button" class="md" data-all="' + k + '">الآية كاملة</button>' : '') + '</p>' +
        ws.map(function (w, i) { var on = x.pick != null ? i === x.pick : x.from == null || (i >= x.from && i <= x.to); return '<button type="button" data-k="' + k + '" data-n="' + i + '" aria-pressed="' + on + '">' + esc(w) + '</button>'; }).join('') + '</div>';
    }).join('');
    [].forEach.call(dlg.querySelectorAll('.msh-wd.hl'), function (el) { // إلى الكلمة المختارة
      var on = el.querySelector('[data-n][aria-pressed=true]'); if (on) el.scrollTop = on.getBoundingClientRect().top - el.getBoundingClientRect().top - 60;
    });
  }
  function close() { if (!dlg) return; dlg.remove(); dlg = null; F = null; if (last && last.focus) try { last.focus(); } catch (e) {} }
  function draw() {
    if (!dlg) return;
    dlg.classList.toggle('msh-story', st.s);
    var list = pieces(); st.i = Math.min(st.i, list.length - 1);
    var pv = dlg.querySelector('.msh-pc'), off = dlg.querySelector('.msh-off');
    pv.innerHTML = card(st.m, F, st.i, list); pv.firstChild.setAttribute('style', vars(st.c));
    off.innerHTML = list.map(function (x, i) { return card(st.m, F, i, list); }).join('');
    [].forEach.call(off.children, function (c) { c.setAttribute('style', vars(st.c) + 'border-radius:0'); fit(c); });
    fit(pv.firstChild);
    off.classList.toggle('msh-story', st.s);
    var pn = dlg.querySelector('.msh-pn'); pn.hidden = list.length < 2; pn.querySelector('span').textContent = 'بطاقة ' + ar(st.i + 1) + ' من ' + ar(list.length);
    var lg = dlg.querySelector('.msh-lg'); if (lg) lg.hidden = !F.rows && F.text.length <= LONG;
    var press = function (sel, on) { [].forEach.call(dlg.querySelectorAll(sel), function (b) { b.setAttribute('aria-pressed', String(on(b.dataset))); }); };
    press('[data-m]', function (d) { return +d.m === st.m; }); press('[data-c]', function (d) { return +d.c === st.c; });
    press('[data-s]', function (d) { return !!+d.s === st.s; }); press('[data-w]', function (d) { return d.w === st.w; }); press('[data-l]', function (d) { return !!+d.l === st.series; });
    var sv = dlg.querySelector('[data-go=save]'); sv.textContent = list.length > 1 ? 'حفظ الصور (' + ar(list.length) + ')' : 'حفظ الصورة';
    // القياس يحتاج خطوط البطاقة محمّلة: يُعاد التقسيم متى حضرت
    if (F.rows && document.fonts && document.fonts.status === 'loading') { var f = F; document.fonts.ready.then(function () { if (F === f) draw(); }); }
    put('mathaba-share', JSON.stringify({ m: st.m, s: st.s, w: st.w }));
  }
  // إن فاض ما على البطاقة عنها صُغّر خط النص والآية معًا حتى يسعهما
  function over(c) { var box = c.querySelector('.pg') || c; return box.scrollHeight > box.clientHeight + 1 || c.scrollHeight > c.clientHeight + 1; }
  function fit(c) {
    var els = [].slice.call(c.querySelectorAll('.t,.bt,.ay0'));
    [c].concat(els).forEach(function (e) { e.style.removeProperty('font-size'); });
    var sz = els.map(function (e) { return parseFloat(getComputedStyle(e).fontSize); });
    for (var k = .94, n = 0; n < 22 && over(c); n++, k *= .94)
      els.forEach(function (e, i) { e.style.setProperty('font-size', sz[i] * k + 'px', 'important'); });
  }
  function say(t) { var e = dlg && dlg.querySelector('.msh-st'); if (e) e.textContent = t; }
  var fontCSS = null;
  function embedCSS() {
    // الخطوط مضمّنة في الصورة
    if (fontCSS) return fontCSS;
    var toData = function (u) { return fetch(u).then(function (r) { return r.blob(); }).then(function (b) { return new Promise(function (ok) { var fr = new FileReader(); fr.onload = function () { ok(fr.result); }; fr.readAsDataURL(b); }); }); };
    var own = [['msh-q', 400, 'malaf/amiri-quran-arabic-400-normal'], ['msh-ruqaa', 400, 'malaf/aref-ruqaa-arabic-700-normal'], ['msh-serif', 400, 'thmanyahseriftext-Regular'], ['msh-serif', 700, 'thmanyahseriftext-Bold'], ['msh-sans', 400, 'thmanyahsans-Regular'], ['msh-sans', 700, 'thmanyahsans-Bold']].map(function (x) {
      return toData(SELF + 'fonts/' + (/\//.test(x[2]) ? '' : 'thmanyah/') + x[2] + '.woff2').then(function (d) { return "@font-face{font-family:" + x[0] + ";src:url(" + d + ");font-weight:" + x[1] + "}"; });
    });
    fontCSS = Promise.all(own).then(function (a) { return a.join('\n'); });
    return fontCSS;
  }
  function render() { // صورة لكل بطاقة
    return Promise.all([loadLibs(), embedCSS(), document.fonts && document.fonts.ready]).then(function (r) {
      var o = { pixelRatio: 2, fontEmbedCSS: r[1], cacheBust: false }, out = [];
      return [].slice.call(dlg.querySelectorAll('.msh-off .msh-c')).reduce(function (p, el, i, all) {
        return p.then(function () {
          fit(el); if (all.length > 1) say('تُرسم البطاقة ' + ar(i + 1) + ' من ' + ar(all.length) + '…');
          // سفاري يحتاج رسمة أولى لتحميل الخطوط والصور
          return window.htmlToImage.toBlob(el, o).then(function (b) { return i ? b : window.htmlToImage.toBlob(el, o); }).then(function (b) { if (!b) throw new Error('blob'); out.push(b); });
        });
      }, Promise.resolve()).then(function () { return out; });
    });
  }
  function fileName(i, n) { return 'مثابة' + (F.ay ? '-' + F.ay.s + '-' + F.ay.a : '') + (n > 1 ? '-' + (i + 1) : '') + '.png'; }
  function download(blob, name) {
    var a = document.createElement('a'); a.href = URL.createObjectURL(blob); a.download = name;
    document.body.appendChild(a); a.click(); a.remove(); setTimeout(function () { URL.revokeObjectURL(a.href); }, 20000);
  }
  // البطاقات الكثيرة ملف مضغوط واحد: المتصفحات تمنع تنزيل ملفات متتابعة بضغطة واحدة أو تحفظ آخرها وحده. (صيغة ZIP بلا ضغط، فالصور مضغوطة أصلًا)
  function zip(blobs, names) {
    var T = []; for (var i = 0; i < 256; i++) { var c = i; for (var k = 0; k < 8; k++) c = c & 1 ? 0xEDB88320 ^ (c >>> 1) : c >>> 1; T[i] = c >>> 0; }
    var crc = function (u) { var c = 0xFFFFFFFF; for (var i = 0; i < u.length; i++) c = T[(c ^ u[i]) & 255] ^ (c >>> 8); return (c ^ 0xFFFFFFFF) >>> 0; };
    var rec = function (f) { var b = new DataView(new ArrayBuffer(f.reduce(function (n, x) { return n + x[0]; }, 0))), o = 0; f.forEach(function (x) { x[0] === 2 ? b.setUint16(o, x[1], true) : b.setUint32(o, x[1], true); o += x[0]; }); return b.buffer; };
    var d = new Date(), tm = d.getHours() << 11 | d.getMinutes() << 5 | d.getSeconds() >> 1, dt = d.getFullYear() - 1980 << 9 | d.getMonth() + 1 << 5 | d.getDate();
    return Promise.all(blobs.map(function (b) { return b.arrayBuffer(); })).then(function (bufs) {
      var out = [], dir = [], at = 0, dl = 0;
      bufs.forEach(function (b, i) {
        var u = new Uint8Array(b), nm = new TextEncoder().encode(names[i]), h = [[2, 20], [2, 0x800], [2, 0], [2, tm], [2, dt], [4, crc(u)], [4, u.length], [4, u.length], [2, nm.length], [2, 0]];
        out.push(rec([[4, 0x04034b50]].concat(h)), nm, u);
        dir.push(rec([[4, 0x02014b50], [2, 20]].concat(h, [[2, 0], [2, 0], [2, 0], [4, 0], [4, at]])), nm);
        at += 30 + nm.length + u.length; dl += 46 + nm.length;
      });
      return new Blob(out.concat(dir, [rec([[4, 0x06054b50], [2, 0], [2, 0], [2, bufs.length], [2, bufs.length], [4, dl], [4, at], [2, 0]])]), { type: 'application/zip' });
    });
  }
  function caption() { // نص الفائدة كاملًا بآياته وعزوه ورابطه
    var a = shownAys().map(function (x) { return '﴿' + ayPart(x) + '﴾ [' + x.surah + ': ' + ar(x.a) + ']'; });
    var who = F.who ? F.who.name : '';
    return (F.head && F.headOn ? [F.head] : []).concat(st.w === 'first' ? [who] : []).concat(a, [F.plain ? F.text : '«' + F.text + '»'], F.bayt ? [F.bayt] : [], st.w === 'last' ? [who] : [], [F.cite, F.url || urlOf(F.ay)]).filter(Boolean).join('\n\n');
  }
  function toDoc() {
    var mn = F.ays.filter(function (x) { return x.main; })[0];
    return { title: F.head && F.headOn ? F.head : '', url: F.url, ay: F.ay, hl: mn && mn.hl, parts: [F.el ? { el: F.el } : { html: '<p>' + esc(F.text) + '</p>' }], src: F.cite ? [F.cite] : [],
      who: F.who && { name: F.who.name, rows: F.who.rows || (F.who.line ? [['', F.who.line]] : []) }, file: F.who ? F.who.name : F.cite ? F.cite.split('،')[0] : '' };
  }
  function go(kind) {
    if (kind === 'pdf' && F.toPDF) { var tp = F.toPDF; window.mathabaShareKit.c = st.c; close(); return tp(); }
    if (kind === 'pdf') { var d = toDoc(), c = st.c; close(); return malaf(d, c); }
    if (kind === 'copy') { return navigator.clipboard.writeText(caption()).then(function () { say('نُسخ النص بعزوه ورابطه.'); }, function () { say('تعذّر النسخ.'); }); }
    say('تُرسم الصورة…');
    // ما رُسم يُحفظ حتى يتغير شيء من البطاقات، فالضغطة الثانية فورية
    var key = dlg.querySelector('.msh-off').innerHTML.replace(/font-size:[^;"]*;?/g, '') + st.c + st.s, f0 = F;
    (F.done && F.done.key === key ? Promise.resolve(F.done.blobs) : render().then(function (b) { f0.done = { key: key, blobs: b }; return b; })).then(function (blobs) {
      if (F !== f0) return;
      var n = blobs.length, names = blobs.map(function (b, i) { return fileName(i, n); });
      var save = function () {
        if (n === 1) { download(blobs[0], names[0]); return say('حُفظت الصورة.'); }
        return zip(blobs, names).then(function (z) { download(z, fileName(0, 1).replace('.png', '.zip')); say('حُفظت البطاقات في ملف واحد مضغوط، افتحه تجد فيه ' + ar(n) + ' صورة.'); });
      };
      // على الجوال تُحفظ الصور الكثيرة في ألبومه من نافذة المشاركة، وعلى الحاسب ملف واحد
      if (kind === 'save' && !(n > 1 && matchMedia('(pointer: coarse)').matches)) return save();
      var files = blobs.map(function (b, i) { return new File([b], names[i], { type: 'image/png' }); });
      if (navigator.canShare && navigator.canShare({ files: files })) {
        return navigator.share({ files: files, text: F.url || urlOf(F.ay) }).then(function () { say(''); }, function (e) {
          if (e.name === 'NotAllowedError') return say('البطاقات جاهزة، اضغط الزر مرة أخرى.'); // طال الرسم فانتهت مهلة الضغطة
          if (e.name === 'AbortError') return say('');
          return save();
        });
      }
      if (n === 1 && navigator.clipboard && window.ClipboardItem) {
        return navigator.clipboard.write([new window.ClipboardItem({ 'image/png': blobs[0] })]).then(function () { say('نُسخت الصورة، الصقها حيث تشاء.'); }, save);
      }
      return save();
    }).catch(function () { say('تعذّر رسم الصورة، حاول مرة أخرى.'); });
  }
  function onClick(e) {
    if (e.target === dlg) return close();
    var b = e.target.closest('button'); if (!b) return;
    if (b.classList.contains('msh-x')) return close();
    if (b.dataset.m != null) { st.m = +b.dataset.m; draw(); }
    else if (b.dataset.c != null) { st.c = +b.dataset.c; draw(); }
    else if (b.dataset.s != null) { st.s = !!+b.dataset.s; draw(); }
    else if (b.dataset.w) { st.w = b.dataset.w; draw(); }
    else if (b.dataset.l != null) { st.series = !!+b.dataset.l; draw(); }
    else if (b.dataset.hd) { F.headOn = !F.headOn; b.setAttribute('aria-pressed', String(F.headOn)); draw(); }
    else if (b.dataset.g != null) { var go1 = F.groups[+b.dataset.g]; go1.on = !go1.on; b.setAttribute('aria-pressed', String(go1.on)); draw(); }
    else if (b.dataset.i) { st.i = Math.max(0, st.i + +b.dataset.i); draw(); }
    else if (b.dataset.ay != null) { var x = F.ays[+b.dataset.ay]; x.on = !x.on; draw(); drawAys(); }
    else if (b.dataset.all != null) { var y = F.ays[+b.dataset.all]; y.from = y.to = y.pick = null; draw(); drawAys(); }
    else if (b.dataset.md) { F.ays[+b.dataset.k].mode = b.dataset.md; drawAys(); }
    else if (b.dataset.nohl != null) { F.ays[+b.dataset.nohl].hl.length = 0; draw(); drawAys(); }
    else if (b.dataset.k != null && F.ays[+b.dataset.k].mode === 'hl') {
      var u = F.ays[+b.dataset.k], j = +b.dataset.n, at = u.hl.indexOf(j);
      if (u.main && F.marked && !F.marked.has(j)) return say('لم يُنقل في الوقف على هذه الكلمة حكم من الكتب المدخلة.');
      say(''); if (at < 0) u.hl.push(j); else u.hl.splice(at, 1);
      var top = b.parentNode.scrollTop; st.i = 0; draw(); drawAys(); var bx = dlg.querySelector('.msh-wd.hl'); if (bx) bx.scrollTop = top;
    }
    else if (b.dataset.k != null) {
      var z = F.ays[+b.dataset.k], n = +b.dataset.n;
      if (z.pick == null) z.pick = n; else { z.from = Math.min(z.pick, n); z.to = Math.max(z.pick, n); z.pick = null; draw(); }
      drawAys();
    }
    else if (b.dataset.go) go(b.dataset.go);
  }
  window.mathabaShareOpen = open;
  // ما يشترك فيه الملف والبطاقة، وفتح نافذة الملف (malaf/malaf.js يُحمَّل عند الطلب)
  window.mathabaShareKit = {
    P: P, esc: esc, ar: ar, addStyle: addStyle, libs: loadLibs, ayahText: ayahText, swatches: swatches, logo: SELF + 'brand/marqum.svg', qrURL: qr, qrRects: qrRects, urlOf: urlOf, download: download,
    colour: function (n) { if (n != null) this.c = n; return this.c == null ? (this.c = readerColour()) : this.c; }
  };
  function malaf(d, c) { window.mathabaShareKit.c = c == null ? null : c; return import(SELF + 'malaf/malaf.js').then(function (m) { return m.open(d); }); }
  window.mathabaMalaf = malaf;
  // مقارنة الوقف والابتداء بطاقةً أو ملفًّا: زر عليه data-waqf-x="card|pdf" وdata-waqf-k="سورة:آية[:كلمة]" في أي صفحة
  window.mathabaWaqf = function (q, kind) { return import(SELF + 'malaf/waqf.js').then(function (m) { return m.open(q, kind); }); };
  document.addEventListener('click', function (e) {
    var b = e.target.closest && e.target.closest('[data-waqf-x]'); if (!b || !b.dataset.waqfK) return;
    var was = b.textContent; b.disabled = true; b.textContent = 'يُجمع…';
    window.mathabaWaqf(b.dataset.waqfK, b.dataset.waqfX).then(function () { b.disabled = false; b.textContent = was; }, function () { b.textContent = 'تعذّر، أعد المحاولة'; setTimeout(function () { b.disabled = false; b.textContent = was; }, 2500); });
  });

  /* ---------- زر «شارك» بجانب كل نقل ---------- */
  function fromBlock(block) {
    var naql = block.closest('.naql');
    var tEl = naql ? naql.querySelector('p.naql-text') || naql.querySelector('.naql-text') : null;
    var text = '';
    if (tEl) text = tEl.textContent;
    else { var cp = block.cloneNode(true); [].forEach.call(cp.querySelectorAll('.cite, .msh-b, .mth-more, details'), function (x) { x.remove(); }); text = cp.textContent; }
    text = clean(text).replace(/^«|»$/g, '');
    var bayt = naql && naql.querySelector('.bayt') ? clean(naql.querySelector('.bayt span').textContent) : '';
    return headOf(block, { text: text, cite: citeOf(block), ay: ayahOf(block), hl: wordOf(block), bayt: bayt, el: block });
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
      if (!t || t.length < 8 || t.length > 60000 || dlg || document.querySelector('.msh-dlg')) return hideSel();
      var r = s.getRangeAt(0), node = r.commonAncestorContainer;
      var el = node.nodeType === 1 ? node : node.parentElement;
      if (!el || el.closest(SKIP)) return hideSel();
      var rc = r.getBoundingClientRect(); if (!rc.width && !rc.height) return hideSel();
      addStyle();
      if (!selBtn) {
        selBtn = document.createElement('div'); selBtn.className = 'msh-sel'; selBtn.innerHTML = '<button type="button" data-x="card">اصنع بطاقة</button><button type="button" data-x="pdf">ملف PDF</button>';
        selBtn.addEventListener('mousedown', function (e) { e.preventDefault(); });
        selBtn.addEventListener('click', function (e) {
          var b = e.target.closest('button'); if (!b) return;
          var block = selBtn._el.closest('.naql, p, li, dd, blockquote, article, section') || selBtn._el;
          var tr = window.mathabaTarjama && selBtn._el.closest('.tr') ? window.mathabaTarjama : null;
          var f = { text: selBtn._t.replace(/^«([^«»]*)»$/, '$1'), cite: citeOf(block), ay: ayahOf(selBtn._el), hl: wordOf(selBtn._el), who: tr && tr.who, url: tr && tr.url, el: selBtn._h };
          headOf(selBtn._el, f);
          hideSel(); open(f); if (b.dataset.x === 'pdf') go('pdf');
        });
        document.body.appendChild(selBtn);
      }
      selBtn._t = t; selBtn._el = el; selBtn._h = r.cloneContents(); selBtn.firstChild.hidden = t.length > 2500;
      var touch = matchMedia('(pointer: coarse)').matches; // في الجوال تحت التحديد، لأن قائمة النظام فوقه
      var top = touch ? rc.bottom + 12 : rc.top - 46;
      if (top < 8) top = rc.bottom + 12;
      if (top > innerHeight - 50) top = innerHeight - 56;
      selBtn.style.top = top + 'px';
      selBtn.style.left = Math.max(8, Math.min(innerWidth - 230, rc.left + rc.width / 2 - 110)) + 'px';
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
