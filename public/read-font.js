/* خط القراءة في مثابة وأقسامها.
 * يختار القارئ خط نصوص القراءة (الكتب، والفوائد، والحواشي، والنقول، وألواح الأقسام في لوحة الآية)،
 * ويُحفظ اختياره في المتصفح (mathaba-read-font) فيسري في كل الأقسام لأنها على نطاق واحد.
 * لا يتغير به: نص المصحف والآيات (لها خطوطها الصريحة)، والشعارات، وأزرار الموقع وقوائمه (زين).
 * يضبط المتغير --font-read على <html>، ويوجّه إليه متغيرات النقول في الأقسام:
 *   فسر وأفنان --font-naql، ومرقوم --serif. ومثابة نفسها تستعمل var(--font-read) في global.css.
 * يُحمَّل في <head> (مثابة: Base.astro، والأقسام: scripts/sections/build.py)، ويبني زر «الخطوط والألوان»
 * في الشريط العلوي (لوحة الخط هنا، ولوحة الألوان من theme.js)، ولوحتاه تظهران أيضًا في صفحة /إعدادات/. */
(function () {
  // أقسام مقفلة حتى تُفتح للجميع (طلب صاحب المستودع قبل نشر الرابط): تعاهد كله، و«القراءة بالتحريرات» في تحضير القراءة بمكنز.
  // المدير يراها (mathaba-admin)، وتُفتح للجميع من صفحة المراجعة ← «وضع المعاينة»: أضف taahud أو tahrirat واجعلها «للجميع».
  (function () {
    var d = document.documentElement, ls = function (k) { try { return localStorage.getItem(k); } catch (e) { return null; } };
    var st = document.createElement('style'), T = 'تعاهد', E = '%D8%AA%D8%B9%D8%A7%D9%87%D8%AF';
    var css = {
      taahud: 'html.hold-taahud a[href*="' + T + '/"],html.hold-taahud a[href*="' + E + '"],html.hold-taahud a[href*="' + E.toLowerCase() + '"],html.hold-taahud a[href="#' + T + '"],' +
        'html.hold-taahud section[id="' + T + '"],html.hold-taahud div:has(>#mb-td),html.hold-taahud .mt-hz-p,html.hold-taahud .tool[data-tool=taahud]{display:none!important}' +
        'html.hold-page body>*:not(.mth-hold){display:none!important}.mth-hold{max-width:520px;margin:18vh auto;padding:24px;text-align:center;font:18px/1.9 system-ui,sans-serif}.mth-hold a{color:inherit}',
      tahrirat: 'html.hold-tahrirat .tcard:has([data-th]){display:none!important}'
    };
    st.textContent = css.taahud + css.tahrirat; (document.head || d).appendChild(st);
    var inTaahud = /\/تعاهد(\/|$)/.test(decodeURIComponent(location.pathname)) && !/\.json$/.test(location.pathname);
    function apply() {
      var f = {}; try { f = JSON.parse(sessionStorage.getItem('mathaba-flags') || '{}').f || {}; } catch (e) {}
      var admin = ls('mathaba-admin') === '1' && ls('mathaba-preview-off') !== '1';
      ['taahud', 'tahrirat'].forEach(function (k) { d.classList.toggle('hold-' + k, !admin && f[k] !== 'all'); });
      var page = inTaahud && d.classList.contains('hold-taahud');
      d.classList.toggle('hold-page', page);
      if (page && document.body && !document.querySelector('.mth-hold')) {
        var m = document.createElement('div'); m.className = 'mth-hold'; m.dir = 'rtl';
        m.innerHTML = '<p><b>تعاهد</b> قريبًا إن شاء الله.</p><p><a href="/">ارجع إلى مثابة</a></p>';
        document.body.appendChild(m);
      }
    }
    apply();
    if (inTaahud) document.addEventListener('DOMContentLoaded', apply);
    addEventListener('mathaba:flags', apply); addEventListener('mathaba:admin', apply);
    addEventListener('storage', function (e) { if (/^mathaba-(admin|preview-off)$/.test(e.key || '')) apply(); });
  })();
  // حجم الواجهة كلها (mathaba-ui، من /إعدادات/): يكبّر الأزرار والقوائم والمصحف معًا، في مثابة والأقسام كلها.
  // --ui-z نسبته: وحدات الشاشة (vh وvw) لا تتغير به، فتُقسم عليها في ملفات التنسيق. و--ui-u مقلوبها (yumn.css).
  (function () {
    var H = document.documentElement, Z = 1, K = 0;
    var scale = function () {
      var z = 1; try { z = +localStorage.getItem('mathaba-ui') || 1; } catch (e) {}
      Z = z; K = 0;
      H.style.zoom = z !== 1 ? String(z) : '';
      if (z !== 1) { H.style.setProperty('--ui-z', z); H.style.setProperty('--ui-u', 1 / z); }
      else { H.style.removeProperty('--ui-z'); H.style.removeProperty('--ui-u'); }
    };
    scale();
    window.mathabaUiScale = scale;
    addEventListener('storage', function (e) { if (e.key === 'mathaba-ui') scale(); });
    // موضع عنصر وأبعاد الشاشة بوحدات الصفحة نفسها، ليوضع بها عنصر عائم (left وtop) مهما كان حجم الواجهة.
    // المتصفحات تختلف: أحدثها يعطي getBoundingClientRect بعد التكبير، وأقدمها قبله، فيُقاس ذلك مرة.
    var k = function () {
      if (Z === 1) return 1;
      if (!K && document.body) {
        var t = document.createElement('div'); t.style.cssText = 'position:fixed;top:0;left:0;width:100px;height:1px;visibility:hidden';
        document.body.appendChild(t); K = Math.abs(t.getBoundingClientRect().width - 100) > 1 ? Z : 1; t.remove();
      }
      return K || 1;
    };
    window.mthBox = function (el) {
      var r = el.getBoundingClientRect(), n = k();
      return { left: r.left / n, right: r.right / n, top: r.top / n, bottom: r.bottom / n, width: r.width / n, height: r.height / n, W: innerWidth / Z, H: innerHeight / Z };
    };
  })();
  // خانات الأرقام (type=number) لا تقبل في أكثر المتصفحات إلا 0-9، فتُحوَّل الأرقام العربية والفارسية عند كتابتها أو لصقها،
  // في مثابة والأقسام كلها، ومنها الخانات التي تُبنى بعد فتح الصفحة
  document.addEventListener('beforeinput', function (e) {
    var t = e.target, s = e.data || (e.dataTransfer && e.dataTransfer.getData('text')) || '';
    if (!t || t.type !== 'number' || !/[٠-٩۰-۹]/.test(s)) return;
    e.preventDefault();
    document.execCommand('insertText', false, s.replace(/[٠-٩۰-۹]/g, function (d) { return d.charCodeAt(0) & 15; }).replace(/[^\d]/g, ''));
  }, true);
  // «المزيد» بعد خمسة أسطر لكل نص طويل (public/more.js)، يُحمَّل من هنا لأن هذا الملف في مثابة والأقسام كلها
  try { var me = document.currentScript; if (me && me.src && !document.querySelector('script[data-mth-more]')) {
    var ms = document.createElement('script'); ms.src = me.src.replace(/read-font\.js(\?.*)?$/, 'more.js'); ms.defer = true; ms.setAttribute('data-mth-more', '');
    (document.head || document.documentElement).appendChild(ms); } } catch (e) {}
  // قوائم الأقسام المنسدلة (public/menus.js)
  try { var me4 = document.currentScript; if (me4 && me4.src && !document.querySelector('script[data-mth-menus]')) {
    var mn = document.createElement('script'); mn.src = me4.src.replace(/read-font\.js(\?.*)?$/, 'menus.js'); mn.defer = true; mn.setAttribute('data-mth-menus', '');
    (document.head || document.documentElement).appendChild(mn); } } catch (e) {}
  // بقاء الشريط العلوي ظاهرًا عند النزول (public/topbar.js)
  try { var me7 = document.currentScript; if (me7 && me7.src && !document.querySelector('script[data-mth-topbar]')) {
    var tb = document.createElement('script'); tb.src = me7.src.replace(/read-font\.js(\?.*)?$/, 'topbar.js'); tb.async = false; tb.setAttribute('data-mth-topbar', '');
    (document.head || document.documentElement).appendChild(tb); } } catch (e) {}
  // «أبلغ عن خطأ» (public/report.js): عند تحديد نص، وفي قائمة «⋯» بجانب «شارك»؛ البلاغات في صفحة المراجعة
  try { var me5 = document.currentScript; if (me5 && me5.src && !document.querySelector('script[data-mth-report]')) {
    var rp = document.createElement('script'); rp.src = me5.src.replace(/read-font\.js(\?.*)?$/, 'report.js'); rp.defer = true; rp.setAttribute('data-mth-report', '');
    (document.head || document.documentElement).appendChild(rp); } } catch (e) {}
  // «شارك الفائدة» بطاقةً مصوّرة (public/share.js)، بزر بجانب كل نقل وبالتظليل، في مثابة والأقسام كلها
  try { var me2 = document.currentScript; if (me2 && me2.src && !document.querySelector('script[data-mth-share]')) {
    var sh = document.createElement('script'); sh.src = me2.src.replace(/read-font\.js(\?.*)?$/, 'share.js'); sh.defer = true; sh.setAttribute('data-mth-share', '');
    (document.head || document.documentElement).appendChild(sh); } } catch (e) {}
  // مثابة تطبيقًا يُثبَّت على الشاشة الرئيسية، من أي صفحة فيها أو في أقسامها: ملف التطبيق الواحد (manifest.webmanifest)
  // وأيقونة الآيفون ووسومه، وعامل مثابة (sw.js) للقراءة بلا إنترنت. يحلّ محلّ ملفات التطبيق القديمة في الأقسام (مثل «مرقوم»)
  // حتى يُثبَّت التطبيق باسم مثابة وشعارها حيثما كان القارئ. لون شريط الحالة يتبع لون القارئ (meta theme-color أدناه وفي theme.js).
  try { var me3 = document.currentScript, B = me3 && me3.src ? me3.src.replace(/read-font\.js(\?.*)?$/, '') : '/', hd = document.head || document.documentElement;
    var tag = function (sel, make) { var x = hd.querySelector(sel); if (!x) { x = document.createElement(make[0]); hd.appendChild(x); } for (var k in make[1]) x.setAttribute(k, make[1][k]); };
    tag('link[rel=manifest]', ['link', { rel: 'manifest', href: B + 'manifest.webmanifest' }]);
    tag('link[rel=apple-touch-icon]', ['link', { rel: 'apple-touch-icon', href: B + 'icons/apple-touch-icon.png' }]);
    tag('meta[name=apple-mobile-web-app-capable]', ['meta', { name: 'apple-mobile-web-app-capable', content: 'yes' }]);
    tag('meta[name=mobile-web-app-capable]', ['meta', { name: 'mobile-web-app-capable', content: 'yes' }]);
    tag('meta[name=apple-mobile-web-app-title]', ['meta', { name: 'apple-mobile-web-app-title', content: 'مثابة' }]);
    tag('meta[name=apple-mobile-web-app-status-bar-style]', ['meta', { name: 'apple-mobile-web-app-status-bar-style', content: 'black-translucent' }]);
    if (!hd.querySelector('meta[name=theme-color]')) tag('meta[name=theme-color]', ['meta', { name: 'theme-color', content: '#14213D' }]);
    // مفتوحةً تطبيقًا على آيفون: الصفحة تمتد تحت شريط الحالة، فيُترك لها هامشه (yumn.css: .ymn-top في وضع standalone)
    if (navigator.standalone) { var vp = hd.querySelector('meta[name=viewport]'); if (vp && !/viewport-fit/.test(vp.content)) vp.content += ', viewport-fit=cover'; }
    if ('serviceWorker' in navigator && !navigator.serviceWorker.controller)
      addEventListener('load', function () { navigator.serviceWorker.register(B + 'sw.js').catch(function () {}); });
  } catch (e) {}
  // «وضع المعاينة» (public/preview.js): الميزات الجديدة تظهر للمدير وحده حتى يفتحها للجميع. يُحمَّل قبل الرسم ليخفيها
  try { var me6 = document.currentScript; if (me6 && me6.src && !document.querySelector('script[data-mth-preview]')) {
    var pv = document.createElement('script'); pv.src = me6.src.replace(/read-font\.js(\?.*)?$/, 'preview.js'); pv.async = false; pv.setAttribute('data-mth-preview', '');
    (document.head || document.documentElement).appendChild(pv); } } catch (e) {}
  // هوية مثابة الواحدة (طلب صاحب المستودع): لا ألوان خاصة للأقسام. كل قسم يأخذ لون مثابة كاملًا: الأرضية والورق والحبر
  // والخطوط والإطار والتمييز من الطراز الذي اختاره القارئ (theme.js يحفظه في mathaba-skin-v)، أو «لون ١» لمن لم يختر.
  // الشعار وألوان البيانات (القراءات والرسم) على أصلها. لكل قسم أسماء متغيراته:
  try {
    var DARK = matchMedia('(prefers-color-scheme: dark)').matches;
    // من لم يختر لونًا فله الافتراضي (نسخة من أول لونين في theme.js)، لا آخر ما حُفظ من افتراضي قديم
    var CH = localStorage.getItem('mathaba-skin') || localStorage.getItem('mathaba-theme');
    var SK = (CH && JSON.parse(localStorage.getItem('mathaba-skin-v') || 'null')) || { d: DARK ? 1 : 0, v: DARK
      ? {s:'#14213D',r:'#1B2A4A',p:'#1B2A4A',i:'#F3EBD3',m:'#b9b3a0',l:'#2c3b5e',f:'#8a7440',a:'#E9B44C',oa:'#14213D',k:'rgba(233,180,76,.16)',b:'#0E1830',bi:'#F3EBD3',n:'#E9B44C',h:'#E9B44C',t:'#E9B44C'}
      : {s:'#F5EEDC',r:'#FBF7EC',p:'#FBF7EC',i:'#14213D',m:'#5a5646',l:'#e5dabd',f:'#C9A24A',a:'#14213D',oa:'#F3EBD3',k:'rgba(233,180,76,.22)',b:'#14213D',bi:'#F3EBD3',n:'#B8862B',h:'#14213D',t:'#E9B44C'} };
    // الشريطان وخلفية الشعار (في مثابة يعيد theme.js ضبطها)
    var RS = document.documentElement.style;
    RS.setProperty('--ymn-bg', SK.v.b); RS.setProperty('--ymn-ink', SK.v.bi);
    RS.setProperty('--mth-logo', SK.v.b.match(/#[0-9a-f]{3,8}/i)[0]);
    if (SK.v.t) RS.setProperty('--ymn-tab', SK.v.t);
    var P = decodeURIComponent(location.pathname);
    var sec = /\/مرقوم\//.test(P) ? 'marqum' : /\/فسر\//.test(P) ? 'fasr' : /\/مكنز\//.test(P) ? 'maknaz' : /\/أفنان\//.test(P) ? 'afnan' : '';
    if (SK && sec) {
      var c = SK.v, H = document.documentElement, sunk = 'color-mix(in srgb, ' + c.s + ' 92%, ' + c.i + ')';
      var MAP = {
        fasr: { surface: c.s, 'surface-raised': c.r, 'surface-sunk': sunk, ink: c.i, 'ink-muted': c.m, line: c.l, navy: c.i,
          'accent-text': c.a, action: c.a, 'on-action': c.oa, focus: c.a, mark: c.k, coral: c.f },
        afnan: { surface: c.s, 'surface-raised': c.r, 'surface-sunk': sunk, ink: c.i, 'ink-muted': c.m, line: c.l, deep: c.a,
          'accent-text': c.a, action: c.a, 'on-action': c.oa, focus: c.a, mark: c.k, 'mark-strong': c.k, ivory: c.oa, leaf: c.f },
        marqum: { paper: c.s, surface: c.r, page: c.p, ink: c.i, muted: c.m, line: c.l, brand: c.b, onbrand: c.bi, gold: c.a, goldb: c.f, hl: c.k, sel: c.k },
        maknaz: { paper: c.s, page: c.p, card: c.r, ink: c.i, muted: c.m, line: c.l, nili: c.a, nili2: c.a, 'on-nili': c.oa },
      }[sec];
      // أسماء شريط المصحف السفلي وفهرسه (mushaf-shell.css)، وليست من متغيرات مكنز ومرقوم: بدونها يبقى الشريط أبيض في الليل
      if (sec === 'maknaz' || sec === 'marqum') { MAP['surface-raised'] = c.r; MAP['ink-muted'] = c.m; MAP.mark = c.k; }
      if (sec === 'maknaz') MAP.surface = c.s;
      MAP.accent = c.a; MAP['on-accent'] = c.oa;
      // هوية واحدة: رأس القسم ومصحفه بألوان مثابة (public/brand/yumn.css يقرأ --mth-*)
      MAP['mth-bg'] = c.s; MAP['mth-raised'] = c.r; MAP['mth-ink'] = c.i; MAP['mth-line'] = c.l;
      MAP['mth-frame'] = c.f; MAP['mth-num'] = c.n || c.a; MAP['mth-sn'] = c.h || c.i;
      for (var n in MAP) H.style.setProperty('--' + n, MAP[n]);
      H.dataset.theme = SK.d ? 'dark' : 'light'; H.style.colorScheme = SK.d ? 'dark' : 'light';
      var mt = document.querySelector('meta[name=theme-color]'); if (mt && /^#/.test(c.b)) mt.content = c.b;
    }
  } catch (e) {}
  var KEY = 'mathaba-read-font';
  // [اسم الخط في Google Fonts، الاسم العربي، العائلة، أوزان متاحة]
  var FONTS = [
    ['Amiri', 'أميري', 'نسخ', '400;700'],
    ['Noto Naskh Arabic', 'نوتو نسخ', 'نسخ', '400;700'],
    ['Scheherazade New', 'شهرزاد', 'نسخ', '400;700'],
    ['Markazi Text', 'مركزي', 'نسخ', '400;700'],
    ['Lateef', 'لطيف', 'نسخ', '400;700'],
    ['Aref Ruqaa', 'رقعة عارف', 'رقعة', '400;700'],
    ['Aref Ruqaa Ink', 'رقعة عارف (حبر)', 'رقعة', '400;700'],
    ['Reem Kufi', 'ريم كوفي', 'كوفي', '400;700'],
    ['Noto Kufi Arabic', 'نوتو كوفي', 'كوفي', '400;700'],
    ['Kufam', 'كوفام', 'كوفي', '400;700'],
    ['Zain', 'زين', 'حديث', '400;700'],
    ['IBM Plex Sans Arabic', 'آي بي إم بلكس', 'حديث', '400;700'],
    ['Readex Pro', 'ريدكس', 'حديث', '400;700'],
    ['Alexandria', 'الإسكندرية', 'حديث', '400;700'],
    ['Tajawal', 'تجوال', 'حديث', '400;700'],
    ['Gulzar', 'گلزار', 'نستعليق', ''],
    ['Noto Nastaliq Urdu', 'نوتو نستعليق', 'نستعليق', '400;700'],
    // خط ثمانية: ملفاته في مثابة (fonts/thmanyah/، وفيه رخصته وملاحظة الإذن)، لا من Google
    ['Thmanyah Serif Text', 'ثمانية نسخ', 'ثمانية', '', 'thmanyahseriftext'],
    ['Thmanyah Sans', 'ثمانية', 'ثمانية', '', 'thmanyahsans']
  ];
  window.mathabaFonts = FONTS; // وتختار منها ملفات PDF (public/malaf/malaf.js)
  var SELF = (document.currentScript && document.currentScript.src || '').replace(/read-font\.js.*$/, '');
  // المشغّل الثابت (player-shell.js): لا تنقطع التلاوة بالتنقل بين صفحات مثابة وأقسامها
  if (!window.MSH) { var ps = document.createElement('script'); ps.src = (SELF || '/') + 'player-shell.js'; document.head.appendChild(ps); }
  var face = function (f) {
    if (!f[4] || document.getElementById('mth-ff-' + f[4])) return;
    var st = document.createElement('style'); st.id = 'mth-ff-' + f[4];
    st.textContent = ['Regular', 400, 'Bold', 700].reduce(function (a, x, i, arr) {
      return i % 2 ? a : a + "@font-face{font-family:'" + f[0] + "';src:url(" + SELF + 'fonts/thmanyah/' + f[4] + '-' + x + ".woff2) format('woff2');font-weight:" + arr[i + 1] + ';font-display:swap}';
    }, '');
    document.head.appendChild(st);
  };
  // الخط الافتراضي «ثمانية نسخ»، ويغيّره القارئ من /إعدادات/
  var DEF = 'Thmanyah Serif Text';
  // نصوص القراءة في كل قسم وحجمها الأصلي بالبكسل: يضربه القارئ في «الحجم»، ويختار «التباعد»
  var READ = [
    ['.site .body', 16], ['.nn', 15],                                   // مثابة: لوحة الآية والحواشي
    ['.naql-text', 19], ['.athar-x', 19], ['.durr-x', 19], ['.kutub .ku-pane', 0], ['.kutub .ku-acc .ku-body', 0], // فسر
    ['.bk-text', 21], ['.lib-res .ex', 17],                             // أفنان
    ['.sh .q p', 18], ['.bt', 20], ['.wqe p', 15.5]                    // مرقوم
  ];
  var SIZES = [0.85, 0.92, 1, 1.1, 1.2, 1.32, 1.45], LHS = [1.6, 1.8, 2, 2.2, 2.5];
  var SK = 'mathaba-read-size', LK = 'mathaba-read-lh';
  var get = function (k) { try { return localStorage.getItem(k); } catch (e) { return null; } };
  var put = function (k, v) { try { if (v == null) localStorage.removeItem(k); else localStorage.setItem(k, v); } catch (e) {} };
  var size = Math.max(0, SIZES.indexOf(+get(SK))), lh = LHS.indexOf(+get(LK));
  if (get(SK) == null) size = 2;
  function rules() {
    var s = SIZES[size], css = '';
    READ.forEach(function (r) {
      if (r[1] && s !== 1) css += r[0] + '{font-size:' + (r[1] * s).toFixed(1) + 'px!important}';
      else if (!r[1] && s !== 1) css += r[0] + '{font-size:' + s + 'em!important}';
      if (lh >= 0) css += r[0] + '{line-height:' + LHS[lh] + '!important}';
    });
    // كلمات القرآن داخل الآثار في فسر تبقى بخطها الأصلي أيًّا كان خط القراءة
    css += '.athar-x .q,.durr-x .q,.durr-h .q{font-family:Amiri,"Amiri Quran",serif}';
    var st = document.getElementById('mth-read-css');
    if (!st) { st = document.createElement('style'); st.id = 'mth-read-css'; document.head.appendChild(st); }
    st.textContent = css;
  }
  rules();
  var root = document.documentElement;
  var gf = function (q) { return 'https://fonts.googleapis.com/css2?' + q + '&display=swap'; };
  var fam = function (f) { return 'family=' + f[0].replace(/ /g, '+') + (f[3] ? ':wght@' + f[3] : ''); };
  var find = function (n) { for (var i = 0; i < FONTS.length; i++) if (FONTS[i][0] === n) return FONTS[i]; return null; };
  var link = function (href, id) {
    var l = id && document.getElementById(id);
    if (!l) { l = document.createElement('link'); l.rel = 'stylesheet'; if (id) l.id = id; document.head.appendChild(l); }
    l.href = href;
  };
  var saved = null;
  saved = get(KEY);

  function apply(name) {
    var f = find(name) || find(DEF);
    var stack = "'" + f[0] + "', Amiri, 'Noto Naskh Arabic', serif";
    root.style.setProperty('--font-read', stack);
    root.style.setProperty('--font-naql', stack);
    root.style.setProperty('--serif', stack);
    root.dataset.readFont = f[0];
    if (f[4]) face(f); else link(gf(fam(f)), 'mth-read-font');
    return f;
  }
  var cur = apply(saved);

  // ---------- قائمة «الخطوط والألوان» ----------
  // زر واحد في الشريط العلوي يجمع خط القراءة وطراز الألوان. لوحة الخط تبنيها هذه الدالة،
  // ولوحة الألوان يبنيها theme.js في #mth-st-c (حيث يُحمَّل). وصفحة /إعدادات/ تستدعي اللوحتين نفسيهما.
  var digits = '٠١٢٣٤٥٦٧٨٩';
  var arNum = function (n) { return String(n).replace(/\d/g, function (c) { return digits[c]; }); };
  var CSS =
    '.mth-pn{font:15px/1.6 "IBM Plex Sans Arabic",Zain,system-ui,sans-serif;text-align:start;color:#0F172A}' +
    '.mth-pn p{margin:2px 6px 6px;color:#475569;font-size:13px}' +
    '.mth-pn b{display:block;margin:8px 6px 2px;color:#475569;font-size:13px}' +
    '.mth-rf-r{display:flex;align-items:center;gap:6px;margin:0 6px 6px}.mth-rf-r span{flex:1;color:#475569;font-size:14px}' +
    '.mth-rf-r button{width:40px;height:36px;border:1px solid #e2e0da;border-radius:8px;background:#F8F7F4;color:#0F172A;font:700 18px/1 Zain,sans-serif;cursor:pointer}' +
    '.mth-pn button[data-f]{display:flex;align-items:center;gap:8px;width:100%;min-height:42px;border:1px solid transparent;border-radius:8px;background:none;color:inherit;padding:2px 8px;cursor:pointer;text-align:start;font-size:20px;line-height:1.5}' +
    '.mth-pn button[data-f]:hover{border-color:#e2e0da}' +
    '.mth-pn button[data-f][aria-checked=true]{border-color:#0F172A;background:#F8F7F4}' +
    '.mth-pn button[data-f] i{font:13px "IBM Plex Sans Arabic",Zain,sans-serif;font-style:normal;color:#475569;width:1.6em;flex:none}' +
    '.mth-fl{display:grid;grid-template-columns:repeat(auto-fill,minmax(150px,1fr));gap:2px}' +
    '#mth-st{position:relative;display:inline-flex}' +
    '#mth-st>button{white-space:nowrap;font:inherit;color:inherit;background:none;border:1px solid rgba(248,247,244,.35);border-radius:999px;padding:0 12px;cursor:pointer;line-height:1.7}' +
    '#mth-st>button:hover,#mth-st>button[aria-expanded=true]{background:rgba(248,247,244,.12)}' +
    '#mth-st-m{position:absolute;inset-inline-end:0;top:calc(100% + 6px);z-index:1000;width:min(360px,94vw);max-height:min(78vh,640px);overflow:auto;' +
    'background:#fff;color:#0F172A;border:1px solid #e2e0da;border-radius:12px;box-shadow:0 12px 40px rgba(15,23,42,.22);padding:8px}' +
    '#mth-st-m[hidden]{display:none}' +
    '#mth-st-m h3{margin:6px 6px 2px;font:800 16px Zain,sans-serif;color:#0F172A}' +
    '#mth-st-m hr{border:0;border-top:1px solid #e2e0da;margin:10px 0 4px}' +
    '#mth-st-m .mth-all{display:block;margin:10px 6px 4px;color:#0F172A;font-weight:700;text-decoration:underline}';
  var styled = false;
  var style = function () {
    if (styled) return; styled = true;
    var css = document.createElement('style'); css.textContent = CSS; document.head.appendChild(css);
    // معاينة كل خط باسمه فقط: Google يرسل حروف الأسماء وحدها، فالتحميل صغير
    var names = FONTS.map(function (f) { return f[1]; }).join('');
    // المعاينة باسم مستقل (mth-p …): لو حملت اسم الخط نفسه لغلبت الخط الكامل في الصفحة، وليس فيها إلا حروف الأسماء،
    // فتأتي الصاد والضاد من خط آخر وينقطع اتصال الكلمة (كان يظهر على الآيفون)
    fetch(gf(FONTS.filter(function (f) { return !f[4]; }).map(fam).join('&') + '&text=' + encodeURIComponent(names)))
      .then(function (r) { if (!r.ok) throw 0; return r.text(); })
      .then(function (t) { var st = document.createElement('style'); st.textContent = t.replace(/font-family:\s*(['"])/g, 'font-family: $1mth-p '); document.head.appendChild(st); })
      .catch(function () {}); // بلا معاينة: تظهر الأسماء بخط الواجهة
  };
  var markFonts = function () {
    document.querySelectorAll('.mth-pn button[data-f]').forEach(function (x) { x.setAttribute('aria-checked', String(x.dataset.f === cur[0])); });
  };
  // تبني لوحة الخط (الحجم، والتباعد، وقائمة الخطوط) داخل el
  function fontPanel(el) {
    style();
    el.classList.add('mth-pn');
    var row = function (label, dec, inc, reset) {
      var d = document.createElement('div'); d.className = 'mth-rf-r';
      var l = document.createElement('span'); l.textContent = label; d.appendChild(l);
      [['−', 'أصغر', dec], ['+', 'أكبر', inc], ['↺', 'الأصل', reset]].forEach(function (x) {
        var b = document.createElement('button'); b.type = 'button'; b.textContent = x[0]; b.setAttribute('aria-label', label + ': ' + x[1]);
        b.addEventListener('click', function (e) { e.stopPropagation(); x[2](); rules(); }); d.appendChild(b);
      });
      el.appendChild(d);
    };
    row('الحجم', function () { size = Math.max(0, size - 1); put(SK, SIZES[size]); },
      function () { size = Math.min(SIZES.length - 1, size + 1); put(SK, SIZES[size]); }, function () { size = 2; put(SK, null); });
    row('تباعد الأسطر', function () { lh = lh < 0 ? 1 : Math.max(0, lh - 1); put(LK, LHS[lh]); },
      function () { lh = lh < 0 ? 3 : Math.min(LHS.length - 1, lh + 1); put(LK, LHS[lh]); }, function () { lh = -1; put(LK, null); });
    var last = '', grid;
    FONTS.forEach(function (f, i) {
      if (f[2] !== last) {
        var h = document.createElement('b'); h.textContent = f[2]; el.appendChild(h); last = f[2];
        grid = document.createElement('div'); grid.className = 'mth-fl'; grid.setAttribute('role', 'menu'); el.appendChild(grid);
      }
      var b = document.createElement('button');
      b.type = 'button';
      b.setAttribute('role', 'menuitemradio');
      b.dataset.f = f[0];
      var n = document.createElement('i'); n.textContent = arNum(i + 1);
      var s = document.createElement('span'); s.textContent = f[1]; s.style.fontFamily = f[4] ? "'" + f[0] + "', serif" : "'mth-p " + f[0] + "', Zain, serif";
      b.appendChild(n); b.appendChild(s);
      grid.appendChild(b);
    });
    el.addEventListener('click', function (e) {
      var b = e.target.closest('button[data-f]');
      if (!b) return;
      e.stopPropagation();
      cur = apply(b.dataset.f);
      put(KEY, cur[0]);
      markFonts();
    });
    FONTS.forEach(face);
    markFonts();
  }
  window.mathabaFontPanel = fontPanel;

  function ui() {
    var host = document.querySelector('.mth-bar nav, .yaman .sites');
    if (!host || document.getElementById('mth-st')) return;
    style();
    var box = document.createElement('span');
    box.id = 'mth-st';
    var btn = document.createElement('button');
    btn.type = 'button';
    btn.textContent = 'الخطوط والألوان';
    btn.title = 'خط القراءة وحجمه، وطراز الألوان وإطار المصحف';
    btn.setAttribute('aria-haspopup', 'true');
    btn.setAttribute('aria-expanded', 'false');
    var menu = document.createElement('div');
    menu.id = 'mth-st-m';
    menu.hidden = true;
    var h1 = document.createElement('h3'); h1.textContent = 'الخط'; menu.appendChild(h1);
    var fp = document.createElement('div');
    var p = document.createElement('p'); p.textContent = 'خط الكتب والفوائد والحواشي. نص المصحف والشعارات لا تتغير.';
    fp.appendChild(p); menu.appendChild(fp);
    var built = false;
    // لوحة الألوان: يملؤها theme.js حيث يُحمَّل
    var hr = document.createElement('hr'); menu.appendChild(hr);
    var h2 = document.createElement('h3'); h2.textContent = 'الألوان'; menu.appendChild(h2);
    var cp = document.createElement('div'); cp.id = 'mth-st-c'; menu.appendChild(cp);
    var all = document.createElement('a'); all.className = 'mth-all'; all.href = SELF + 'إعدادات/'; all.textContent = 'كل الإعدادات';
    menu.appendChild(all);
    box.appendChild(btn); box.appendChild(menu);
    host.appendChild(box);
    // حيث لا يُحمَّل theme.js (صفحات الأقسام) يُدلّ القارئ على الإعدادات
    setTimeout(function () {
      if (cp.childNodes.length) return;
      var q = document.createElement('p'); q.className = 'mth-pn';
      q.textContent = 'طراز الألوان يسري على المصحف ولوحة الآية، وتختاره من صفحة الإعدادات.';
      cp.appendChild(q);
    }, 0);

    var toggle = function (open) {
      menu.hidden = !open; btn.setAttribute('aria-expanded', String(open));
      if (!open) return;
      if (!built) { built = true; fontPanel(fp); }
      // تبقى القائمة داخل الشاشة أيًّا كان موضع الزر في الشريط
      menu.style.insetInlineEnd = '0'; menu.style.insetInlineStart = 'auto';
      var r = menu.getBoundingClientRect();
      if (r.right > innerWidth || r.left < 0) { menu.style.insetInlineEnd = 'auto'; menu.style.insetInlineStart = '0'; }
    };
    btn.addEventListener('click', function (e) { e.stopPropagation(); toggle(menu.hidden); });
    menu.addEventListener('click', function (e) { e.stopPropagation(); });
    document.addEventListener('click', function () { toggle(false); });
    document.addEventListener('keydown', function (e) { if (e.key === 'Escape') toggle(false); });
  }
  // قائمة «الخطوط والألوان» لم تعد في الشريط العلوي (شريط يُمن): مكانها صفحة /إعدادات/ وحدها.
  // تبقى ui() لمن أراد إرجاع الزر: window.mathabaFontMenu()
  window.mathabaFontMenu = ui;
  // قارئ فتح المتصفح في قسمين: يتبع الاختيار الأخير
  addEventListener('storage', function (e) {
    if (e.key === KEY) { cur = apply(e.newValue); markFonts(); }
    if (e.key === SK) { size = e.newValue == null ? 2 : Math.max(0, SIZES.indexOf(+e.newValue)); rules(); }
    if (e.key === LK) { lh = e.newValue == null ? -1 : LHS.indexOf(+e.newValue); rules(); }
  });
})();
