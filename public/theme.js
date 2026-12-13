/* طُرُز الألوان في مثابة.
 * يختار القارئ طرازًا من ١٨ (ثلاث مجموعات: من نوع السَّحَر، ومن نوع الطين، وطرز أخرى) وشكل إطار المصحف،
 * ويُحفظ اختياره في المتصفح (mathaba-skin و mathaba-frame). الطراز والإطار مستقلان عن طريقة العرض
 * (mathaba-view) وعن خط القراءة (read-font.js)، فكلها تجتمع.
 * لا يتغير به: الشعار، وألوان الأقسام الأربعة، ونص المصحف وخطه. ولا يمس البيانات.
 * يضبط متغيرات CSS على <html> (انظر src/styles/global.css)، و data-theme=dark للطرز الليلية.
 * يُحمَّل في <head> من Base.astro، وزره «الألوان» في الشريط العلوي. */
(function () {
  var KEY = 'mathaba-skin', FKEY = 'mathaba-frame', OLD = 'mathaba-theme';
  // [المعرّف، الاسم، المجموعة، ليلي؟، المتغيرات]
  // مفاتيح المتغيرات: s الأرضية، r السطوح، p الورقة، i الحبر، m الرمادي، l الخطوط، f الإطار، a التمييز،
  // oa لون الكتابة على التمييز، k التظليل، b الشريط العلوي، bi كتابته، n أرقام الآي، h اسم السورة، hb خلفيته،
  // br الشعار، fw/fs/ow/fr سمك الإطار ونوعه وخطه الخارجي واستدارته، pr استدارة الورقة، rd استدارة العناصر، ps ظل الورقة
  var S = [
    ['sahar', 'السَّحَر', 's', 0, {s:'#eef3f9',r:'#fafcff',p:'#ffffff',i:'#0d2a47',m:'#4b6584',l:'#d8e2ee',f:'#86a6c8',a:'#1f4e7a',oa:'#fff',k:'rgba(214,112,128,.16)',b:'linear-gradient(90deg,#1f4e7a,#7a4e7a)',bi:'#fff',n:'#c0566a',h:'#1f4e7a',fw:'1px',ow:'1px',fr:'8px',pr:'12px',rd:'12px'}],
    ['ghasaq', 'الغسق', 's', 0, {s:'#f2eff7',r:'#fbfaff',p:'#ffffff',i:'#2a1f45',m:'#665a82',l:'#e0daeb',f:'#a597c4',a:'#4b3a78',oa:'#fff',k:'rgba(232,140,100,.18)',b:'linear-gradient(90deg,#4b3a78,#c56f5a)',bi:'#fff',n:'#c56f5a',h:'#4b3a78',fw:'1px',ow:'1px',fr:'8px',pr:'12px',rd:'12px'}],
    ['duha', 'الضحى', 's', 0, {s:'#f3f7fb',r:'#ffffff',p:'#fffefa',i:'#0b2b4c',m:'#4a6a8a',l:'#dbe6f1',f:'#6f9fd0',a:'#1d5fa3',oa:'#fff',k:'rgba(233,178,60,.22)',b:'linear-gradient(90deg,#1d5fa3,#3b8fd6)',bi:'#fff',n:'#c58a12',h:'#1d5fa3',fw:'1px',ow:'1px',fr:'8px',pr:'12px',rd:'12px'}],
    ['khalij', 'الخليج', 's', 0, {s:'#edf6f6',r:'#fafdfd',p:'#ffffff',i:'#0c3236',m:'#4a6e72',l:'#d3e7e7',f:'#6fb2b0',a:'#13706f',oa:'#fff',k:'rgba(232,110,90,.16)',b:'linear-gradient(90deg,#13706f,#2e9c9a)',bi:'#fff',n:'#d0604a',h:'#13706f',fw:'1px',ow:'1px',fr:'8px',pr:'12px',rd:'12px'}],
    ['fajr', 'الفجر الوردي', 's', 0, {s:'#f8f0f0',r:'#fffafa',p:'#ffffff',i:'#1f2547',m:'#6a6480',l:'#ecdcdd',f:'#d29aa3',a:'#2c3466',oa:'#fff',k:'rgba(210,120,135,.16)',b:'linear-gradient(90deg,#2c3466,#b0607a)',bi:'#fff',n:'#b0506a',h:'#2c3466',fw:'1px',ow:'1px',fr:'8px',pr:'12px',rd:'12px'}],
    ['tin', 'الطين', 'e', 0, {s:'#f1e6dc',r:'#faf3ec',p:'#fcf7f1',i:'#3a1f14',m:'#7a5646',l:'#e3cfc0',f:'#b5654a',a:'#9c4a30',oa:'#faf3ec',k:'rgba(181,101,74,.15)',b:'#5a2d1e',bi:'#f1e6dc',n:'#9c4a30',h:'#9c4a30',fw:'2px',ow:'1px',rd:'10px'}],
    ['kathib', 'الكثيب', 'e', 0, {s:'#f4ead2',r:'#fbf5e4',p:'#fdf8ea',i:'#3a2a10',m:'#7a6440',l:'#e6d6ae',f:'#c49a4a',a:'#8a6420',oa:'#fbf5e4',k:'rgba(196,154,74,.2)',b:'#6b4c18',bi:'#f4ead2',n:'#a0721e',h:'#8a6420',fw:'2px',ow:'1px',rd:'10px'}],
    ['hinna', 'الحنّاء', 'e', 0, {s:'#f5e9df',r:'#fcf4ee',p:'#fdf7f2',i:'#3d170b',m:'#7d4a36',l:'#ebd2c2',f:'#c0603a',a:'#a8431e',oa:'#fff',k:'rgba(192,96,58,.16)',b:'#7a2e14',bi:'#f5e9df',n:'#b84a22',h:'#a8431e',fw:'2px',ow:'1px',rd:'10px'}],
    ['zafaran', 'الزعفران', 'e', 0, {s:'#f7efd9',r:'#fdf8ea',p:'#fffbef',i:'#3e1a1a',m:'#7a5440',l:'#ecdcb5',f:'#d1a23a',a:'#7a2630',oa:'#fdf8ea',k:'rgba(209,162,58,.22)',b:'#5c1c24',bi:'#f7efd9',n:'#7a2630',h:'#7a2630',fw:'3px',fs:'double',ow:'0px',rd:'10px'}],
    ['tamr', 'التمر والنخيل', 'e', 0, {s:'#efe7dc',r:'#f9f4ec',p:'#fbf7f0',i:'#33210f',m:'#6e5a44',l:'#ddd0bd',f:'#6f8a4a',a:'#5a3a1a',oa:'#f9f4ec',k:'rgba(111,138,74,.18)',b:'#4a3016',bi:'#efe7dc',n:'#56732f',h:'#5a3a1a',fw:'2px',ow:'1px',rd:'10px'}],
    ['qahwa', 'القهوة', 'e', 0, {s:'#ece3d9',r:'#f7f1ea',p:'#faf5ef',i:'#2b1a10',m:'#6a5444',l:'#dccdbd',f:'#8a6448',a:'#4e3020',oa:'#f7f1ea',k:'rgba(138,100,72,.18)',b:'#2b1a10',bi:'#ece3d9',n:'#7d8a3a',h:'#4e3020',fw:'1px',ow:'1px',fr:'6px',rd:'8px'}],
    ['asl', 'الأصل', 'o', 0, {}],
    ['mushaf', 'ورق المصحف', 'o', 0, {s:'#f3ead8',r:'#fbf6ea',p:'#fbf5e6',i:'#2e2013',m:'#6b5640',l:'#e0d2b4',f:'#a8844a',a:'#6b4a1f',oa:'#fbf6ea',k:'rgba(168,132,74,.18)',b:'#3b2a17',bi:'#f3ead8',n:'#8a6a2e',h:'#6b4a1f',hb:'rgba(168,132,74,.12)',fw:'3px',fs:'double',ow:'1px',rd:'10px',ps:'0 6px 24px rgba(59,42,23,.18)'}],
    ['makhtut', 'المخطوط', 'o', 0, {s:'#ffffff',r:'#ffffff',p:'#fffdf9',i:'#111111',m:'#555555',l:'#e5e5e5',f:'#b3261e',a:'#b3261e',oa:'#fff',k:'rgba(179,38,30,.10)',b:'#111111',bi:'#ffffff',n:'#b3261e',h:'#b3261e',fw:'1px',ow:'0px',rd:'6px'}],
    ['waha', 'الواحة', 'o', 0, {s:'#eef2ea',r:'#f8faf5',p:'#fbfcf8',i:'#1d3327',m:'#4f6656',l:'#d6dfd0',f:'#7d9b84',a:'#2f5d46',oa:'#f8faf5',k:'rgba(47,93,70,.12)',b:'#1d3327',bi:'#eef2ea',n:'#2f5d46',h:'#2f5d46',fw:'2px',ow:'0px',fr:'14px',pr:'18px',rd:'16px'}],
    ['layl', 'الليل', 'o', 1, {}],
    ['siraj', 'السراج', 'o', 1, {s:'#1a1612',r:'#241e18',p:'#211b15',i:'#ece2cf',m:'#b3a68f',l:'#3a3027',f:'#8a7350',a:'#d9a85b',oa:'#1a1612',k:'rgba(217,168,91,.16)',b:'#120f0c',bi:'#ece2cf',n:'#d9a85b',h:'#d9a85b',fw:'3px',fs:'double',ow:'0px',rd:'10px'}],
    ['tabayun', 'التباين العالي', 'o', 0, {s:'#ffffff',r:'#ffffff',p:'#ffffff',i:'#000000',m:'#222222',l:'#000000',f:'#000000',a:'#000000',oa:'#ffffff',k:'rgba(255,214,0,.55)',b:'#000000',bi:'#ffffff',fw:'2px',ow:'0px',rd:'4px'}]
  ];
  var GROUPS = { s: 'من نوع السَّحَر', e: 'من نوع الطين', o: 'طرز أخرى' };
  var VARS = { s:'surface', r:'surface-raised', p:'page', i:'ink', m:'ink-muted', l:'line', f:'frame', a:'accent', oa:'on-accent', k:'mark', b:'bar', bi:'bar-ink', n:'num', h:'sn', hb:'snbg', br:'brand', fw:'fw', fs:'fs', ow:'ow', fr:'fr', pr:'pr', rd:'radius', ps:'pshadow' };
  var FRAMES = [['', 'حسب الطراز'], ['d', 'مزدوج', {fw:'3px',fs:'double',ow:'1px',fr:'0'}], ['s', 'مفرد', {fw:'1px',fs:'solid',ow:'0px',fr:'0'}], ['r', 'مستدير', {fw:'2px',fs:'solid',ow:'0px',fr:'16px'}], ['n', 'بلا إطار', {fw:'0px',fs:'solid',ow:'0px',fr:'0'}]];
  var get = function (k) { try { return localStorage.getItem(k); } catch (e) { return null; } };
  var put = function (k, v) { try { if (v == null || v === '') localStorage.removeItem(k); else localStorage.setItem(k, v); } catch (e) {} };
  var find = function (id) { for (var i = 0; i < S.length; i++) if (S[i][0] === id) return S[i]; return null; };
  var frameOf = function (id) { for (var i = 0; i < FRAMES.length; i++) if (FRAMES[i][0] === id) return FRAMES[i]; return FRAMES[0]; };
  var root = document.documentElement;
  // من اختار الوضع الليلي أو النهاري قبل الطرز يبقى على اختياره
  var skin = get(KEY), old = get(OLD);
  if (!find(skin)) skin = old === 'dark' ? 'layl' : old === 'light' ? 'asl' : (matchMedia('(prefers-color-scheme: dark)').matches ? 'layl' : 'asl');
  var frame = get(FKEY) || '';

  function apply() {
    var t = find(skin) || find('asl'), fr = frameOf(frame), v = {}, k;
    for (k in t[4]) v[k] = t[4][k];
    if (fr[2]) for (k in fr[2]) v[k] = fr[2][k];
    for (k in VARS) { if (v[k] != null) root.style.setProperty('--' + VARS[k], v[k]); else root.style.removeProperty('--' + VARS[k]); }
    root.dataset.theme = t[3] ? 'dark' : 'light';
    root.dataset.skin = t[0];
    var m = document.querySelector('meta[name=theme-color]');
    if (m) m.content = /^#/.test(v.b || '') ? v.b : (t[3] ? '#0a1020' : '#0F172A');
    return t;
  }
  var cur = apply();
  // زر القمر: ينقل بين آخر طراز نهاري وآخر طراز ليلي
  window.mathabaToggleNight = function () {
    var dark = cur[3];
    var to = dark ? (get('mathaba-skin-day') || 'asl') : (get('mathaba-skin-night') || 'layl');
    put(dark ? 'mathaba-skin-night' : 'mathaba-skin-day', skin);
    choose(to);
  };
  var choose = function (id) { skin = id; put(KEY, id); cur = apply(); mark(); };
  var menu;
  var mark = function () {
    if (!menu) return;
    menu.querySelectorAll('button[data-s]').forEach(function (b) { b.setAttribute('aria-checked', String(b.dataset.s === skin)); });
    menu.querySelectorAll('button[data-fr]').forEach(function (b) { b.setAttribute('aria-pressed', String(b.dataset.fr === frame)); });
  };

  function ui() {
    var host = document.querySelector('.yaman .sites');
    if (!host || document.getElementById('mth-th')) return;
    var css = document.createElement('style');
    css.textContent =
      '#mth-th{position:relative;display:inline-flex}' +
      '#mth-th>button{font:inherit;color:inherit;background:none;border:1px solid rgba(248,247,244,.35);border-radius:999px;padding:0 12px;cursor:pointer;line-height:1.7}' +
      '#mth-th>button:hover,#mth-th>button[aria-expanded=true]{background:rgba(248,247,244,.12)}' +
      '#mth-th-m{position:absolute;inset-inline-end:0;top:calc(100% + 6px);z-index:1000;width:min(340px,94vw);max-height:min(75vh,620px);overflow:auto;' +
      'background:#fff;color:#0F172A;border:1px solid #e2e0da;border-radius:12px;box-shadow:0 12px 40px rgba(15,23,42,.22);padding:8px;font:15px/1.6 Zain,system-ui,sans-serif;text-align:start}' +
      '#mth-th-m[hidden]{display:none}' +
      '#mth-th-m p{margin:2px 6px 6px;color:#475569;font-size:13px}' +
      '#mth-th-m b{display:block;margin:8px 6px 4px;color:#475569;font-size:13px}' +
      '#mth-th-m .g{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:4px}' +
      '#mth-th-m button[data-s]{display:flex;align-items:center;gap:6px;min-height:42px;border:1px solid #e2e0da;border-radius:8px;background:#fff;color:inherit;padding:2px 8px;cursor:pointer;text-align:start;font:700 15px Zain,sans-serif}' +
      '#mth-th-m button[aria-checked=true]{border:2px solid #0F172A;background:#F8F7F4}' +
      '#mth-th-m i{font-style:normal;color:#475569;font-family:"IBM Plex Sans Arabic",Zain,sans-serif;font-size:12px;flex:none}' +
      '#mth-th-m .d{display:inline-flex;flex:none;margin-inline-start:auto}#mth-th-m .d u{width:14px;height:14px;border-radius:50%;border:1px solid rgba(0,0,0,.18);margin-inline-start:-4px}' +
      '#mth-th-m .fr{display:flex;flex-wrap:wrap;gap:4px;margin:0 2px 4px}' +
      '#mth-th-m button[data-fr]{border:1px solid #e2e0da;border-radius:999px;background:#fff;color:#0F172A;font:700 14px Zain,sans-serif;padding:4px 12px;min-height:36px;cursor:pointer}' +
      '#mth-th-m button[data-fr][aria-pressed=true]{background:#0F172A;color:#fff;border-color:#0F172A}';
    document.head.appendChild(css);
    var box = document.createElement('span'); box.id = 'mth-th';
    var btn = document.createElement('button');
    btn.type = 'button'; btn.textContent = 'الألوان'; btn.title = 'طراز الألوان وشكل الإطار';
    btn.setAttribute('aria-haspopup', 'true'); btn.setAttribute('aria-expanded', 'false');
    menu = document.createElement('div'); menu.id = 'mth-th-m'; menu.hidden = true;
    var p = document.createElement('p');
    p.textContent = 'يُحفظ اختيارك في متصفحك. الشعار وألوان الأقسام ونص المصحف لا تتغير.';
    menu.appendChild(p);
    var digits = '٠١٢٣٤٥٦٧٨٩', n = 0;
    ['s', 'e', 'o'].forEach(function (g) {
      var h = document.createElement('b'); h.textContent = GROUPS[g]; menu.appendChild(h);
      var grid = document.createElement('div'); grid.className = 'g'; grid.setAttribute('role', 'menu');
      S.forEach(function (t) {
        if (t[2] !== g) return;
        var b = document.createElement('button'); b.type = 'button'; b.dataset.s = t[0];
        b.setAttribute('role', 'menuitemradio');
        var i = document.createElement('i'); i.textContent = String(++n).replace(/\d/g, function (c) { return digits[c]; }) + '.';
        var s = document.createElement('span'); s.textContent = t[1];
        var d = document.createElement('span'); d.className = 'd';
        var v = t[4], dk = t[3];
        [v.s || (dk ? '#0f172a' : '#f8f7f4'), v.i || (dk ? '#f1f0ec' : '#0f172a'), v.n || v.f || '#94a3b8'].forEach(function (c) {
          var u = document.createElement('u'); u.style.background = c; d.appendChild(u);
        });
        b.appendChild(i); b.appendChild(s); b.appendChild(d); grid.appendChild(b);
      });
      menu.appendChild(grid);
    });
    var fh = document.createElement('b'); fh.textContent = 'إطار صفحة المصحف'; menu.appendChild(fh);
    var frow = document.createElement('div'); frow.className = 'fr';
    FRAMES.forEach(function (f) {
      var b = document.createElement('button'); b.type = 'button'; b.dataset.fr = f[0]; b.textContent = f[1]; frow.appendChild(b);
    });
    menu.appendChild(frow);
    box.appendChild(btn); box.appendChild(menu);
    host.appendChild(box);
    mark();
    var toggle = function (open) {
      menu.hidden = !open; btn.setAttribute('aria-expanded', String(open));
      if (!open) return;
      menu.style.insetInlineEnd = '0'; menu.style.insetInlineStart = 'auto';
      var r = menu.getBoundingClientRect();
      if (r.right > innerWidth || r.left < 0) { menu.style.insetInlineEnd = 'auto'; menu.style.insetInlineStart = '0'; }
    };
    btn.addEventListener('click', function (e) { e.stopPropagation(); toggle(menu.hidden); });
    menu.addEventListener('click', function (e) {
      e.stopPropagation();
      var b = e.target.closest('button[data-s]');
      if (b) return choose(b.dataset.s);
      var f = e.target.closest('button[data-fr]');
      if (f) { frame = f.dataset.fr; put(FKEY, frame); cur = apply(); mark(); }
    });
    document.addEventListener('click', function () { toggle(false); });
    document.addEventListener('keydown', function (e) { if (e.key === 'Escape') toggle(false); });
  }
  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', ui); else ui();
  addEventListener('storage', function (e) {
    if (e.key === KEY && find(e.newValue)) { skin = e.newValue; cur = apply(); mark(); }
    if (e.key === FKEY) { frame = e.newValue || ''; cur = apply(); mark(); }
  });
})();
