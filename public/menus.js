/* قوائم الأقسام المنسدلة (.mn في yumn.css): المتصفح يفتحها ويغلقها (popover)، وهنا موضعها تحت عنوانها،
 * وإغلاقها بعد الاختيار، وتعليم العنوان الذي فيه الصفحة الحالية. يحمّله read-font.js في مثابة والأقسام كلها. */
(function () {
  function init() {
    var groups = [].slice.call(document.querySelectorAll('.mn'));
    var solo = [].slice.call(document.querySelectorAll('.tops > a.mn-b'));
    if (!groups.length) return;
    var parts = groups.map(function (g) { return { b: g.querySelector('.mn-b'), l: g.querySelector('.mn-l') }; });
    var isOpen = function (p) { try { return p.l.matches(':popover-open'); } catch (e) { return false; } };
    function place(p) {
      var r = p.b.getBoundingClientRect(), w = p.l.offsetWidth, W = document.documentElement.clientWidth;
      p.l.style.top = r.bottom + 4 + 'px';
      p.l.style.left = Math.max(8, Math.min(r.right - w, W - w - 8)) + 'px';
    }
    parts.forEach(function (p) {
      p.l.addEventListener('toggle', function () { p.b.setAttribute('aria-expanded', isOpen(p)); if (isOpen(p)) place(p); });
      // قبل أول رسم أيضًا، حتى لا تظهر لحظةً في غير موضعها
      p.b.addEventListener('click', function () { requestAnimationFrame(function () { if (isOpen(p)) place(p); }); });
      p.l.addEventListener('click', function (e) { if (e.target.closest('a, button') && isOpen(p)) p.l.hidePopover(); });
    });
    ['scroll', 'resize'].forEach(function (t) { addEventListener(t, function () { parts.forEach(function (p) { if (isOpen(p)) place(p); }); }, { passive: true, capture: true }); });

    // مكنز تطبيق صفحة واحدة: الصفحة الحالية من الرابط بعد #، ومن زر المصحف المختار (data-mode، يعلّمه app.js)
    var mark = function (e, on) { if (on !== e.hasAttribute('aria-current')) { if (on) e.setAttribute('aria-current', 'page'); else e.removeAttribute('aria-current'); } };
    function sync() {
      var h = location.hash.slice(1).split('/')[0];
      parts.forEach(function (p) {
        p.l.querySelectorAll('a[href^="#"]').forEach(function (a) { mark(a, a.getAttribute('href').slice(1) === h); });
        mark(p.b, !!p.l.querySelector('[aria-current]'));
      });
      solo.forEach(function (a) { mark(a, a.getAttribute('href').slice(1) === h); });
    }
    sync();
    addEventListener('hashchange', sync);
    parts.forEach(function (p) { new MutationObserver(sync).observe(p.l, { subtree: true, attributes: true, attributeFilter: ['aria-current'] }); });
  }
  // يُحقن الملف من <head>، فقد يصل قبل اكتمال الصفحة
  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', init); else init();
})();
