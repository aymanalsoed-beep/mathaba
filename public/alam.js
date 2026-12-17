/* ربط الأعلام: كل اسم علم يظهر في مثابة وأقسامها يصير رابطًا إلى صفحته في /أعلام/ (ترجمته أو بطاقته).
 * الأسماء من /data/alam.json (packages/mushaf/lib/alam.ts): سجل الأعلام data/core/persons.json مع الصيغ المختصرة data/alam/aliases.json.
 * يُحمَّل من شريط يُمن العلوي (packages/mushaf/brand/top.html) فيعمل في مثابة وكل الأقسام بلا تعديل لمجلد sites/.
 * الاسم المركب (ابن جرير الطبري) يُربط حيث ورد في النص، والاسم المفرد (نافع، الطبري) لا يُربط إلا إذا كان النص كله ذلك الاسم،
 * كاسم القارئ في جدول الخلاف أو المؤلف في بطاقة كتاب، حتى لا تُربط كلمة عادية تشبه اسمًا.
 * والاسم الذي يحمله علمان (ابن كثير القارئ والمفسر) يُختار في مكنز للقارئ، وفي غيره للمؤلف.
 * لا يُربط ما في الروابط والأزرار والحقول والعناوين ونص القرآن، ولا ما عليه data-no-alam. */
(function () {
  if (window.mathabaAlam) return;
  window.mathabaAlam = true;
  var me = document.currentScript, B = me ? me.src.replace(/alam\.js.*$/, '') : '/';
  var path = decodeURIComponent(location.pathname), inMaknaz = path.indexOf('/مكنز/') >= 0;
  var self = (path.match(/\/أعلام\/([^/]+)\/?$/) || [])[1];
  var SKIP = 'a,button,script,style,noscript,textarea,input,select,option,code,pre,svg,h1,label,.mth-bar,.ymn-foot,[contenteditable],[data-no-alam],' +
    '.card .q,.fd .q,.ayah-text,.ayah,.word,.w,[data-w],[data-k],[class*="quran"],[class*="verse"]';
  var L = '\u0621-\u064A\u0660-\u0669\u0671-\u06D3';
  var M, RE, timer, queue = [];

  function pick(list) {
    if (list.length > 1) {
      var want = inMaknaz ? 'q' : 'a';
      for (var i = 0; i < list.length; i++) if (list[i][1] === want) return list[i][0];
    }
    return list[0][0];
  }
  function link(name) {
    var slug = pick(M[name]);
    if (slug === self) return null;
    var a = document.createElement('a');
    a.className = 'alam-l'; a.href = B + 'أعلام/' + slug + '/'; a.textContent = name; a.title = 'ترجمة ' + name;
    return a;
  }
  function doText(node) {
    var s = node.nodeValue, el = node.parentElement;
    if (!s || s.trim().length < 3 || !el || el.closest(SKIP)) return;
    var t = s.trim();
    if (M[t] && t.indexOf(' ') < 0) { // اسم مفرد: النص كله اسم (تسمية لا جملة)
      var a = link(t); if (!a) return;
      var i = s.indexOf(t), f = document.createDocumentFragment();
      if (i) f.appendChild(document.createTextNode(s.slice(0, i)));
      f.appendChild(a);
      if (i + t.length < s.length) f.appendChild(document.createTextNode(s.slice(i + t.length)));
      el.replaceChild(f, node);
      return;
    }
    if (!RE) return;
    RE.lastIndex = 0;
    var m, last = 0, frag = null;
    while ((m = RE.exec(s))) {
      var a2 = link(m[1]); if (!a2) continue;
      frag = frag || document.createDocumentFragment();
      if (m.index > last) frag.appendChild(document.createTextNode(s.slice(last, m.index)));
      frag.appendChild(a2); last = m.index + m[1].length;
    }
    if (!frag) return;
    if (last < s.length) frag.appendChild(document.createTextNode(s.slice(last)));
    el.replaceChild(frag, node);
  }
  function scan(root) {
    if (!root || (root.nodeType === 1 && root.closest(SKIP))) return;
    if (root.nodeType === 3) return doText(root);
    var w = document.createTreeWalker(root, NodeFilter.SHOW_TEXT), n, all = [];
    while ((n = w.nextNode())) all.push(n);
    all.forEach(doText);
  }
  function flush() { timer = 0; var q = queue; queue = []; q.forEach(function (n) { if (n.isConnected) scan(n); }); }
  function start(data) {
    M = data;
    var multi = Object.keys(M).filter(function (n) { return n.indexOf(' ') > 0; })
      .sort(function (a, b) { return b.length - a.length; })
      .map(function (n) { return n.replace(/[.*+?^${}()|[\]\\]/g, '\\$&'); });
    try { RE = multi.length ? new RegExp('(?<![' + L + '])(' + multi.join('|') + ')(?![' + L + '])', 'g') : null; } catch (e) { RE = null; }
    var st = document.createElement('style');
    st.textContent = 'a.alam-l{color:inherit;text-decoration:underline dotted;text-underline-offset:4px}a.alam-l:hover{text-decoration-style:solid}';
    document.head.appendChild(st);
    scan(document.body);
    new MutationObserver(function (ms) {
      ms.forEach(function (m) { m.addedNodes.forEach(function (n) { if (n.nodeType === 1 || n.nodeType === 3) queue.push(n); }); });
      if (queue.length && !timer) timer = setTimeout(flush, 250);
    }).observe(document.body, { childList: true, subtree: true });
  }
  function go() { fetch(B + 'data/alam.json').then(function (r) { return r.json(); }).then(start).catch(function () {}); }
  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', go); else go();
})();
