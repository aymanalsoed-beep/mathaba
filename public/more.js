/* «المزيد» في مثابة وأقسامها: كل نص طويل (فقرة، أو نقل، أو اقتباس) يُعرض منه خمسة أسطر،
 * وتحته زر «المزيد» يفتحه، و«أقل» يطويه. يعمل في الصفحات وفي اللوحات التي تُبنى في المتصفح
 * (لوحة الآية والكلمة في مثابة، ولوحات مرقوم ومكنز وفسر وأفنان)، لأنه يراقب ما يُضاف إلى الصفحة.
 * يُحمِّله read-font.js، لأنه الملف المشترك الذي تحمّله مثابة والأقسام كلها.
 * لا يمسّ: نص المصحف، وقارئ الكتب، وما في <details> (له زره)، وما عليه data-no-more. */
(function () {
  if (window.mathabaMore) return;
  var LINES = 5, MIN = 220; // النص الأقصر من MIN حرفًا لا يُقاس أصلًا
  var SEL = 'p, blockquote, dd, .naql-text';
  var SKIP = '[data-no-more], details, nav, header, footer, form, button, label, table, .bk, .about, .mushaf, .page, .pf, .mbar, .ymn-top, .ymn-foot, .mth-more, .ayah, .ayah-text, .atext, .alt-q, .bk-q, .tj-ayah, .flow, .q, .qt, .bayt, .mt-b, .mt-ct, .nt, .txt, .trnd, [lang="ar-quran"]';
  var css = document.createElement('style');
  css.textContent =
    '.mth-clamp{display:-webkit-box;-webkit-box-orient:vertical;-webkit-line-clamp:' + LINES + ';line-clamp:' + LINES + ';overflow:hidden}' +
    '.mth-more{display:block;margin:2px 0 10px;padding:0;border:0;background:none;color:inherit;font:inherit;font-size:.9em;font-weight:600;cursor:pointer;text-decoration:underline;text-underline-offset:3px}' +
    '.mth-more:hover,.mth-more:focus-visible{text-decoration-thickness:2px}';
  (document.head || document.documentElement).appendChild(css);

  function lineH(el) {
    var cs = getComputedStyle(el), lh = parseFloat(cs.lineHeight);
    return isNaN(lh) ? parseFloat(cs.fontSize) * 1.6 : lh;
  }
  function clamp(el) {
    if (el.dataset.more) return;
    if (!el.offsetParent && getComputedStyle(el).position !== 'fixed') return; // مخفي: يُقاس حين يظهر
    el.dataset.more = '1';
    if (el.scrollHeight <= lineH(el) * (LINES + 0.6)) return;
    el.classList.add('mth-clamp');
    var b = document.createElement('button');
    b.type = 'button'; b.className = 'mth-more'; b.textContent = 'المزيد';
    b.setAttribute('aria-expanded', 'false');
    b.addEventListener('click', function (ev) {
      ev.stopPropagation();
      var open = el.classList.toggle('mth-clamp') === false;
      b.textContent = open ? 'أقل' : 'المزيد';
      b.setAttribute('aria-expanded', String(open));
    });
    el.insertAdjacentElement('afterend', b);
  }
  var io = 'IntersectionObserver' in window ? new IntersectionObserver(function (es) {
    es.forEach(function (e) { if (e.isIntersecting || e.boundingClientRect.height) { clamp(e.target); if (e.target.dataset.more) io.unobserve(e.target); } });
  }, { rootMargin: '400px 0px' }) : null;
  function candidate(el) {
    if (el.dataset.more || el.closest(SKIP)) return false;
    if ((el.textContent || '').length < MIN) return false;
    return !el.querySelector(SEL); // الأعمق وحده، فلا يُطوى نص داخل نص
  }
  function scan(root) {
    if (!root || root.nodeType !== 1) return;
    var list = root.matches && root.matches(SEL) ? [root] : [];
    list = list.concat([].slice.call(root.querySelectorAll(SEL)));
    list.forEach(function (el) { if (candidate(el)) io ? io.observe(el) : clamp(el); });
  }
  var pending = new Set(), t = 0;
  function flush() { t = 0; pending.forEach(scan); pending.clear(); }
  function start() {
    scan(document.body);
    new MutationObserver(function (ms) {
      ms.forEach(function (m) { m.addedNodes.forEach(function (n) { if (n.nodeType === 1 && !n.classList.contains('mth-more')) pending.add(n); }); });
      if (pending.size && !t) t = requestAnimationFrame(flush);
    }).observe(document.body, { childList: true, subtree: true });
  }
  window.mathabaMore = { scan: scan };
  document.readyState === 'loading' ? document.addEventListener('DOMContentLoaded', start) : start();
})();
