/* «وضع المعاينة» في مثابة وأقسامها: الميزة الجديدة تظهر للمدير وحده حتى يفتحها للجميع من صفحة المراجعة.
 * - في الكود: يُعلَّم عنصر الميزة بـ data-preview="<اسمها>"، أو يُسأل window.mathabaPreview('<اسمها>') في JS.
 * - مفاتيح الميزات في Firestore (config/flags): { <اسمها>: 'admin' | 'all' }، يقرؤها الجميع ويكتبها المدير.
 *   الميزة التي لم تُذكر هناك، أو قيمتها 'admin'، للمدير وحده.
 * - المدير يُعرف بالمفتاح mathaba-admin في المتصفح، يضعه fawaid.ts عند دخوله. وهو تجربة لا حماية:
 *   كود الميزة يصل إلى كل الأجهزة مخفيًّا، فلا يوضع فيها ما هو سري.
 * - mathaba-preview-off: المدير يرى الموقع كما يراه القارئ.
 * يُحمِّله read-font.js، لأنه الملف المشترك الذي تحمّله مثابة والأقسام كلها. */
(function () {
  if (window.mathabaPreview) return;
  var URL_ = 'https://firestore.googleapis.com/v1/projects/mathaba-78f48/databases/(default)/documents/config/flags?key=AIzaSyCMXx0WszpoS-ir7EFtz-oKr6sPmp9jR2c';
  var get = function (k) { try { return localStorage.getItem(k); } catch (e) { return null; } };
  var root = document.documentElement;
  var admin = function () { return get('mathaba-admin') === '1' && get('mathaba-preview-off') !== '1'; };
  var flags = {};
  try { flags = JSON.parse(sessionStorage.getItem('mathaba-flags') || '{}').f || {}; } catch (e) {}

  // قبل أي رسم: كل ميزة معاينة مخفية إلا عن المدير، ثم تُظهر ما فُتح للجميع
  var st = document.createElement('style'); st.id = 'mth-preview';
  function apply() {
    var open = Object.keys(flags).filter(function (k) { return flags[k] === 'all'; });
    root.classList.toggle('mth-admin', admin());
    st.textContent = 'html:not(.mth-admin) [data-preview]' + open.map(function (k) { return ':not([data-preview="' + k.replace(/["\\]/g, '') + '"])'; }).join('') + '{display:none!important}' +
      'html.mth-admin [data-preview]{outline:2px dashed #c2410c;outline-offset:2px}';
    dispatchEvent(new Event('mathaba:flags'));
  }
  (document.head || root).appendChild(st); apply();

  window.mathabaPreview = function (name) { return flags[name] === 'all' || admin(); };
  window.mathabaFlags = function () { return Object.assign({}, flags); };

  // المفاتيح من Firestore، محفوظة في الجلسة عشر دقائق
  var cached = null; try { cached = JSON.parse(sessionStorage.getItem('mathaba-flags') || 'null'); } catch (e) {}
  if (!cached || Date.now() - cached.t > 6e5) {
    fetch(URL_).then(function (r) { return r.ok ? r.json() : { fields: {} }; }).then(function (d) {
      var f = {}, x = d.fields || {}; for (var k in x) if (x[k].stringValue) f[k] = x[k].stringValue;
      flags = f; try { sessionStorage.setItem('mathaba-flags', JSON.stringify({ t: Date.now(), f: f })); } catch (e) {}
      apply();
    }).catch(function () {});
  }
  addEventListener('storage', function (e) { if (e.key === 'mathaba-admin' || e.key === 'mathaba-preview-off') apply(); });
  addEventListener('mathaba:admin', apply);
})();
