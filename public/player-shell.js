/* المشغّل الثابت في مثابة: لا ينقطع المصحف المرتل بالتنقل بين مثابة وأقسامها.
 * يُحمَّل في كل صفحة (يحمّله read-font.js، وهو في <head> مثابة والأقسام).
 * الفكرة: إذا كانت تلاوة تعمل في الصفحة (مصحف مكنز المرتل، أو شريط تعاهد…) وضغط القارئ رابطًا إلى صفحة أخرى
 * في الموقع، لم تُغادَر الصفحة، بل تُفتح الصفحة الجديدة في إطار يغطي الشاشة فوقها، ويبقى الصوت يعمل تحته،
 * ويظهر شريط صغير في الأسفل بألوان مثابة: تشغيل وإيقاف، والآية الجارية، و«افتح في المصاحف المرتلة»، و«ارجع إلى التلاوة»، و«أوقف»،
 * وزر يطويه إلى زر عائم صغير أو يظهره (mathaba-player-min، يبقى على حاله بين الصفحات).
 * التنقل بعدها كله داخل الإطار، ورابط المتصفح وعنوان الصفحة يتبعانه، وزر الرجوع يعمل كالمعتاد؛
 * والرجوع إلى صفحة التلاوة نفسها يغلق الإطار. إعادة تحميل الصفحة تنهي التلاوة (حدّ المتصفح).
 * صفحة التلاوة تعرّف window.MSH_CTL = {info: () => ({t, s}), step: (d) => …} إن أرادت عنوانًا وأزرار الآية في الشريط. */
(function () {
  if (window.MSH) return;
  var W = window, D = document;
  var top = null; try { if (W.top !== W && W.top.MSH) top = W.top; } catch (e) { /* إطار من نطاق آخر */ }
  var MSH = W.MSH = { media: null };
  // أي صوت يبدأ يُسجَّل؛ وإن بدأ صوت داخل الإطار وُقف صوت الصفحة الحاملة حتى لا يجتمع صوتان
  var play0 = HTMLMediaElement.prototype.play;
  HTMLMediaElement.prototype.play = function () {
    MSH.media = this;
    if (top && top.MSH.media && top.MSH.media !== this) try { top.MSH.media.pause(); } catch (e) { /* */ }
    return play0.apply(this, arguments);
  };

  // ——— داخل الإطار: يبلغ الصفحة الحاملة بموضعه، ويُبقي الروابط داخله ———
  if (top) {
    var sync = function () { try { top.MSH.sync(location.href, D.title); } catch (e) { /* */ } };
    W.addEventListener('hashchange', sync); W.addEventListener('popstate', sync);
    var ps = history.pushState, rs = history.replaceState;
    history.pushState = function () { var r = ps.apply(this, arguments); sync(); return r; };
    history.replaceState = function () { var r = rs.apply(this, arguments); sync(); return r; };
    new MutationObserver(sync).observe(D.querySelector('title') || D.head || D.documentElement, { childList: true, subtree: true, characterData: true });
    D.addEventListener('click', function (e) {
      var a = e.target.closest && e.target.closest('a[target="_top"], a[target="_parent"]');
      if (a) a.target = '_self';
    }, true);
    sync();
    return;
  }

  // ——— الصفحة الحاملة للتلاوة ———
  var host = null, box = null, frame = null, bar = null, timer = 0;
  var playing = function () { var m = MSH.media; return !!(m && !m.paused && !m.ended); };
  var same = function (u) { return u.pathname === location.pathname && u.search === location.search; };
  // الرابط إلى صفحة التلاوة نفسها (مسارها واستعلامها، والقسم بعد # يتبعها)
  var isHost = function (u) { var h = new URL(host.url); return u.pathname === h.pathname && u.search === h.search; };
  function css() {
    var s = D.createElement('style');
    // بألوان مثابة التي اختارها القارئ (--bar و--bar-ink و--accent من theme.js وread-font.js)، والأصل الكحلي
    s.textContent = '#msh{position:fixed;inset:0 0 calc(56px + env(safe-area-inset-bottom)) 0;z-index:2147483000;background:var(--surface,#fff)}' +
      '#msh iframe{width:100%;height:100%;border:0;display:block}' +
      '#msh-bar{position:fixed;inset-inline:0;bottom:0;z-index:2147483001;height:calc(56px + env(safe-area-inset-bottom));padding:0 12px env(safe-area-inset-bottom);' +
      'display:flex;align-items:center;gap:8px;background:var(--bar,#0F172A);color:var(--bar-ink,#F8F7F4);font-family:"IBM Plex Sans Arabic",Zain,system-ui,sans-serif;direction:rtl;box-shadow:0 -6px 20px rgba(0,0,0,.25)}' +
      '#msh-bar button,#msh-bar a{background:none;border:1px solid color-mix(in srgb,currentColor 35%,transparent);color:inherit;border-radius:8px;height:36px;min-width:36px;padding:0 10px;font:inherit;cursor:pointer;text-decoration:none;display:inline-flex;align-items:center;white-space:nowrap}' +
      '#msh-bar .p{background:var(--bar-ink,#F8F7F4);border-color:transparent;color:var(--bar,#0F172A);font-weight:800}' +
      '#msh-bar .t{flex:1;min-width:0;line-height:1.25;overflow:hidden}' +
      '#msh-bar .t b,#msh-bar .t small{display:block;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}#msh-bar .t small{opacity:.8}' +
      // مطويّ: زر صغير عائم في الزاوية، ويبقى الصوت يعمل (mathaba-player-min)
      '#msh-bar.min{inset-inline:auto;inset-inline-start:12px;bottom:calc(12px + env(safe-area-inset-bottom));height:48px;width:auto;padding:0 6px;border-radius:24px}' +
      '#msh-bar.min>:not(.p):not(.mn){display:none}#msh.min{inset:0}' +
      '@media (max-width:560px){#msh-bar .st,#msh-bar .sp,#msh-bar .mr{display:none}}';
    D.head.appendChild(s);
  }
  // جذر الموقع من موضع هذا الملف، ومكنز تحته
  var SELF = (D.currentScript && D.currentScript.src) || '';
  var MK = (SELF ? SELF.replace(/player-shell\.js.*$/, '') : '/') + encodeURIComponent('مكنز') + '/';
  var mini = function () { try { return localStorage.getItem('mathaba-player-min') === '1'; } catch (e) { return false; } };
  function ctl() { try { return host.win.MSH_CTL || null; } catch (e) { return null; } }
  function paint() {
    if (!bar) return;
    var c = ctl(), i = c && c.info ? c.info() : null, on = playing();
    bar.querySelector('.p').textContent = on ? '❚❚' : '▶';
    bar.querySelector('.p').setAttribute('aria-label', on ? 'إيقاف مؤقت' : 'استمع');
    bar.querySelector('.t b').textContent = (i && i.t) || host.title;
    bar.querySelector('.t small').textContent = (i && i.s) || '';
    bar.querySelectorAll('.sp').forEach(function (b) { b.hidden = !(c && c.step); });
    // «افتح في المصاحف المرتلة»: صفحة الآية الجارية في مكنز (المقارنة بين الروايات وبين القراء)، وإلا فهرسها
    var mr = bar.querySelector('.mr'), k = i && i.k ? String(i.k).split(':') : null;
    mr.href = MK + (k ? '#a/' + k[0] + '/' + k[1] : '#r');
    var min = mini();
    bar.classList.toggle('min', min); box.classList.toggle('min', min);
    bar.querySelector('.mn').textContent = min ? '⌃' : '⌄';
    bar.querySelector('.mn').setAttribute('aria-label', min ? 'أظهر شريط التلاوة' : 'أخفِ شريط التلاوة');
  }
  function open(url) {
    if (!box) {
      host = { url: location.href, title: D.title, win: W, scroll: W.scrollY, ov: D.documentElement.style.overflow };
      css();
      box = D.createElement('div'); box.id = 'msh';
      frame = D.createElement('iframe'); frame.title = 'مثابة'; frame.setAttribute('allow', 'autoplay; clipboard-write; fullscreen');
      box.appendChild(frame);
      bar = D.createElement('div'); bar.id = 'msh-bar'; bar.setAttribute('role', 'region'); bar.setAttribute('aria-label', 'التلاوة الجارية');
      bar.innerHTML = '<button type="button" class="p"></button><button type="button" class="sp" data-d="-1" aria-label="الآية السابقة">›</button>' +
        '<button type="button" class="sp" data-d="1" aria-label="الآية التالية">‹</button><div class="t"><b></b><small></small></div>' +
        '<a class="mr">افتح في المصاحف المرتلة</a>' +
        '<button type="button" class="bk">ارجع إلى التلاوة</button><button type="button" class="st" aria-label="أوقف التلاوة وابقَ هنا">أوقف ✕</button>' +
        '<button type="button" class="mn"></button>';
      D.body.appendChild(box); D.body.appendChild(bar);
      D.documentElement.style.overflow = 'hidden';
      bar.querySelector('.p').onclick = function () { var m = MSH.media; if (m) { if (m.paused) m.play(); else m.pause(); } paint(); };
      bar.querySelectorAll('.sp').forEach(function (b) { b.onclick = function () { var c = ctl(); if (c && c.step) c.step(+b.dataset.d); }; });
      bar.querySelector('.bk').onclick = function () { close(); };
      bar.querySelector('.mn').onclick = function () { try { localStorage.setItem('mathaba-player-min', mini() ? '0' : '1'); } catch (e) { /* */ } paint(); };
      bar.querySelector('.mr').onclick = function (e) { e.preventDefault(); open(bar.querySelector('.mr').href); };
      bar.querySelector('.st').onclick = function () { var u = frame.contentWindow.location.href; if (MSH.media) MSH.media.pause(); location.href = u; };
      frame.addEventListener('load', function () {
        // رجع القارئ إلى صفحة التلاوة نفسها: يُغلق الإطار وتبقى الصفحة كما هي
        try { var L = frame.contentWindow.location; if (isHost(new URL(L.href))) { close(L.hash); return; } } catch (e) { /* */ }
      });
      timer = setInterval(paint, 1000);
      history.pushState({ msh: 1 }, '', url);
    } else history.replaceState({ msh: 1 }, '', url);
    frame.src = url;
    paint();
  }
  function close(hash) {
    if (!box) return;
    clearInterval(timer);
    box.remove(); bar.remove(); box = frame = bar = null;
    D.documentElement.style.overflow = host.ov;
    D.title = host.title;
    history.replaceState(null, '', host.url.split('#')[0] + (hash !== undefined && hash !== '' ? hash : (host.url.split('#')[1] ? '#' + host.url.split('#')[1] : '')));
    if (hash) W.dispatchEvent(new HashChangeEvent('hashchange'));
    W.scrollTo(0, host.scroll);
  }
  MSH.sync = function (href, title) {
    if (!box) return;
    var u = new URL(href);
    if (isHost(u)) { close(u.hash); return; }
    history.replaceState({ msh: 1 }, '', href); if (title) D.title = title;
  };
  MSH.open = open; MSH.close = close;
  // زر الرجوع حتى صفحة التلاوة يغلق الإطار
  W.addEventListener('popstate', function () { if (box && isHost(new URL(location.href))) close(location.hash); });

  // الروابط والنماذج إلى صفحات الموقع، والتلاوة تعمل: تُفتح في الإطار
  D.addEventListener('click', function (e) {
    if (!playing() || e.defaultPrevented || e.button !== 0 || e.metaKey || e.ctrlKey || e.shiftKey || e.altKey) return;
    var a = e.target.closest && e.target.closest('a[href]');
    if (!a || a.hasAttribute('download') || (a.target && a.target !== '_self' && a.target !== '_top')) return;
    var u = new URL(a.href, location.href);
    if (u.origin !== location.origin || !/^https?:$/.test(u.protocol) || (!box && same(u))) return;
    e.preventDefault(); e.stopImmediatePropagation();
    open(u.href);
  }, true);
  D.addEventListener('submit', function (e) {
    var f = e.target;
    if (!playing() || e.defaultPrevented || (f.method || 'get').toLowerCase() !== 'get' || (f.target && f.target !== '_self')) return;
    var u = new URL(f.action || location.href, location.href);
    if (u.origin !== location.origin) return;
    u.search = new URLSearchParams(new FormData(f)).toString();
    if (same(u) && !box) return;
    e.preventDefault();
    open(u.href);
  });
})();
