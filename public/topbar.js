/* الشريط العلوي (.ymn-top) يبقى ظاهرًا عند النزول في مثابة والأقسام كلها، ورأس القسم الملتصق (.hdr و.top) تحته. التنسيق في yumn.css.
 * هنا قياس ما يلتصق منهما، ليبدأ تحته كل ما يلتصق بأعلى الشاشة (الفهرس، وأعمدة أفنان، والقفز إلى المواضع):
 *   --mth-bar-h: الظاهر من الشريط عند النزول، و--mth-stick: الظاهر منه ومن رأس القسم معًا.
 * على الجوال يلتفّ الشريط ورأس القسم سطورًا، فيبقى آخر سطور كل منهما وحده: أدوات الشريط، وقوائم القسم، فلا يأخذان من الشاشة كثيرًا
 *   (--mth-bar-cut و--mth-hdr-cut: ما يخرج من أعلى الشاشة منهما). يحمّله read-font.js. */
(function () {
  var S = document.documentElement.style, was = {};
  function set(k, v) { v = Math.round(v * 100) / 100 + 'px'; if (was[k] !== v) S.setProperty(k, was[k] = v); }
  // ما فوق السطر الأخير من العنصر، إن كان له أكثر من سطر (ويبقى هامشه الأعلى، وهو شريط الحالة في التطبيق على آيفون)
  function cut(el, last) { if (!last) return 0; var a = mthBox(el), b = mthBox(last), d = b.top - a.top - (parseFloat(getComputedStyle(el).paddingTop) || 0); return b.height && d > 20 ? d - 4 : 0; }
  function init() {
    var bar = document.querySelector('.ymn-top');
    if (!bar || !window.mthBox) return;
    var hdr = document.querySelector('body > :is(header.hdr, header.top[data-ms-top])');
    function run() {
      var c = matchMedia('(max-width: 700px)').matches ? cut(bar, bar.querySelector('.ymn-tools')) : 0, h = mthBox(bar).height - c, hc = 0, hh = 0;
      if (hdr && getComputedStyle(hdr).position === 'sticky') {
        hc = cut(hdr, hdr.querySelector('.nav, .tops')); hh = mthBox(hdr).height - hc;
      }
      set('--mth-bar-cut', c); set('--mth-bar-h', h); set('--mth-hdr-cut', hc); set('--mth-stick', h + hh);
    }
    run();
    var ro = new ResizeObserver(run); ro.observe(bar); if (hdr) ro.observe(hdr);
    addEventListener('resize', run);
    if (document.fonts && document.fonts.ready) document.fonts.ready.then(run);
  }
  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', init); else init();
})();
