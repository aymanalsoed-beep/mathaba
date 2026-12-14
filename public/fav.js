/* المفضلة في مثابة وأقسامها: يضع القارئ نجمة على آية أو مصحف مرتل أو كتاب، فيجده في «محفوظاتي».
 * التخزين في المتصفح (mathaba-fav: {النوع: [{id, t العنوان, u الرابط, at وقت الإضافة}]})، ويُزامن مع الحساب (sync.ts).
 * الأنواع: ayah آية، rec مصحف مرتل (معرّفه معرّف mp3quran في مكنز)، book كتاب.
 * ولقط له حفظه الخاص (mathaba-saved-laqt في fawaid.ts).
 * يُحمَّل في <head> (مثابة: Base.astro، والأقسام: scripts/sections/build.py)، ويعلن window.mathabaFav. */
(function () {
  var KEY = 'mathaba-fav';
  var read = function () { try { return JSON.parse(localStorage.getItem(KEY)) || {}; } catch (e) { return {}; } };
  var write = function (d) { try { localStorage.setItem(KEY, JSON.stringify(d)); } catch (e) {} };
  var list = function (kind) { return read()[kind] || []; };
  var has = function (kind, id) { id = String(id); return list(kind).some(function (x) { return x.id === id; }); };
  function toggle(kind, item) {
    var d = read(), l = d[kind] || [], id = String(item.id), on = !has(kind, id);
    l = l.filter(function (x) { return x.id !== id; });
    if (on) l.unshift({ id: id, t: item.t || id, u: item.u || '', at: Date.now() });
    d[kind] = l.slice(0, 300); write(d);
    document.dispatchEvent(new CustomEvent('mathaba:fav', { detail: { kind: kind, id: id, on: on } }));
    return on;
  }
  // زر نجمة جاهز: يعكس حالته ويتبدّل بالنقر. item دالة تعيد {id, t, u} وقت النقر (لما يتغير كالآية المفتوحة)
  function star(kind, item, label) {
    var b = document.createElement('button');
    b.type = 'button'; b.className = 'mth-star';
    var sync = function () {
      if (b.dataset.live && !b.isConnected) { document.removeEventListener('mathaba:fav', sync); return; } // زر أُزيل من الصفحة
      if (b.isConnected) b.dataset.live = '1';
      var it = typeof item === 'function' ? item() : item, on = !!it && has(kind, it.id);
      b.setAttribute('aria-pressed', String(on)); b.textContent = on ? '★' : '☆';
      b.title = b.ariaLabel = on ? 'في المفضلة (انقر للإزالة)' : 'أضف ' + (label || '') + ' إلى المفضلة';
    };
    b.addEventListener('click', function (e) { e.stopPropagation(); var it = typeof item === 'function' ? item() : item; if (it) { toggle(kind, it); sync(); } });
    document.addEventListener('mathaba:fav', sync);
    b.refresh = sync; sync();
    return b;
  }
  if (!document.getElementById('mth-star-css')) {
    var css = document.createElement('style'); css.id = 'mth-star-css';
    css.textContent = '.mth-star{border:1px solid currentColor;border-color:rgba(127,127,127,.45);background:none;color:#B45309;border-radius:999px;min-width:34px;height:34px;padding:0 8px;font:20px/1 system-ui,sans-serif;cursor:pointer;vertical-align:middle}' +
      '.mth-star[aria-pressed=true]{background:#B45309;border-color:#B45309;color:#fff}';
    (document.head || document.documentElement).appendChild(css);
  }
  window.mathabaFav = { list: list, has: has, toggle: toggle, star: star, all: read };
  addEventListener('storage', function (e) { if (e.key === KEY) document.dispatchEvent(new CustomEvent('mathaba:fav', { detail: {} })); });
})();
