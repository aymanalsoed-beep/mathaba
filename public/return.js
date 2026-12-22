/* الشعار زر الرجوع (المثابة: الموضع الذي يُرجع إليه مرة بعد مرة).
 * آخر آية ضغطها القارئ في أي مصحف من مصاحف مثابة تُحفظ في mth-return (يكتبها public/mushaf-tap.js: {s, a, sn, p, u, sec, t}).
 * فإذا خرج منها إلى تفسير أو كتاب أو متن أو قسم آخر، رجع به شعار مثابة إلى تلك الآية في مصحفها نفسه، ويظهر اسمها تحت «مثابة».
 * وفي المصحف نفسه، أو إن لم تكن آية، أو قلّب بعدها صفحات أخرى، أو مضت ١٢ ساعة: يبقى الشعار رابطًا إلى الرئيسة.
 * يُحمَّل من شريط يُمن العلوي (packages/mushaf/brand/top.html) فيعمل في مثابة وكل الأقسام. */
(function () {
  if (window.mathabaReturn) return;
  window.mathabaReturn = true;
  var HOURS = 12;
  var read = function (k) { try { return JSON.parse(localStorage.getItem(k)); } catch (e) { return null; } };
  var ar = function (n) { return String(n).replace(/\d/g, function (d) { return '٠١٢٣٤٥٦٧٨٩'[+d]; }); };
  // القسم من أول المسار: ما كان مصحفًا من القسم نفسه فالقارئ فيه، ولا رجوع
  var SEC = { 'مرقوم': 'marqum', 'فسر': 'fasr', 'مكنز': 'maknaz', 'أفنان': 'afnan' };
  function here() {
    var root = ((window.MSHELL || {}).root || '/').replace(/\/?$/, '/'), p = location.pathname;
    try { p = decodeURIComponent(p); } catch (e) {}
    return window.MSHELL ? SEC[p.slice(root.length).split('/')[0]] || 'hub' : '';
  }
  function target() {
    var r = read('mth-return'), last = read('mathaba-last');
    if (!r || !r.s || !r.a || typeof r.u !== 'string' || r.u[0] !== '/' || r.u[1] === '/' || Date.now() - r.t > HOURS * 36e5) return null;
    if (here() === r.sec) return null;
    if (last && last.t > r.t && r.p && Math.abs(last.p - r.p) > 1) return null; // قلّب بعدها إلى موضع آخر
    return r;
  }
  function paint() {
    var r = target(), links = document.querySelectorAll('a.ymn-home, .hdr a.brand');
    for (var i = 0; i < links.length; i++) {
      var a = links[i], tag = a.querySelector('.ymn-ret');
      if (!a.dataset.home) { a.dataset.home = a.getAttribute('href'); a.dataset.homeT = a.title; }
      a.classList.toggle('mth-back', !!r);
      a.href = r ? r.u : a.dataset.home;
      a.title = r ? 'عُد إلى آيتك: ' + (r.sn ? r.sn + ' ' : '') + ar(r.a) : a.dataset.homeT;
      var wm = a.querySelector('.ymn-wm');
      if (r && wm) {
        if (!tag) { tag = document.createElement('small'); tag.className = 'ymn-ret'; wm.after(tag); }
        tag.textContent = 'عُد إلى ' + (r.sn ? r.sn + ' ' : 'الآية ') + ar(r.a);
      } else if (tag) tag.remove();
    }
  }
  document.addEventListener('click', function (e) {
    var a = e.target.closest && e.target.closest('a.mth-back');
    // المصحف الذي يُفتح يُبرز الآية (public/mushaf-tap.js)
    if (a) { var r = read('mth-return'); if (r) sessionStorage.setItem('mth-return-go', r.s + ':' + r.a); }
  }, true);
  paint();
  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', paint);
  addEventListener('pageshow', paint);
  addEventListener('storage', function (e) { if (e.key === 'mth-return') paint(); });
})();
