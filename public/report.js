/* «أبلغ عن خطأ» في مثابة وأقسامها: يرسل القارئ تصحيحًا على نص بعينه، فيصل إلى صفحة المراجعة (/مراجعة/) بموضعه.
 * لا يظهر دائمًا، بل في موضعين:
 *   - عند تحديد نص: زر «أبلغ عن خطأ» بجانب «اصنع بطاقة» (public/share.js).
 *   - في قائمة «⋯» الصغيرة بجانب زر «شارك» تحت كل نقل.
 * البلاغ يُحفظ في Firestore (المجموعة reports) بواجهة REST، فلا يحتاج القارئ حسابًا،
 * والقواعد (firestore.rules) تسمح بإنشائه فقط بحقول محدودة، ولا يقرؤه إلا المدير.
 * يُحمِّله read-font.js، لأنه الملف المشترك الذي تحمّله مثابة والأقسام كلها. */
(function () {
  if (window.mathabaReport) return;
  var PROJECT = 'mathaba-78f48', KEY = 'AIzaSyCMXx0WszpoS-ir7EFtz-oKr6sPmp9jR2c'; // إعداد Firebase العام (packages/mushaf/lib/firebase-config.ts)
  var SKIP = 'input, textarea, select, [contenteditable], .mushaf, .page, .pf, .msh-dlg, .mrp-dlg, nav, .ymn-top, .ymn-foot, .mbar';
  var clean = function (s) { return String(s || '').replace(/\s+/g, ' ').replace(/اقرأ في الكتاب\s*←?/g, '').replace(/النص كاملًا/g, '').trim(); };
  var esc = function (s) { return String(s == null ? '' : s).replace(/[&<>"']/g, function (c) { return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]; }); };

  var CSS =
    '.mrp-sel{position:fixed;z-index:2147483000;padding:8px 14px;border:0;border-radius:20px;background:#fff;color:#111;font:600 15px/1 system-ui,sans-serif;box-shadow:0 4px 16px #0003;cursor:pointer}' +
    '.mrp-more{display:inline-flex;align-items:center;justify-content:center;margin:4px 6px 0 0;min-width:32px;min-height:28px;padding:0 8px;border:1px solid currentColor;border-radius:14px;background:none;color:inherit;opacity:.7;font:inherit;font-size:.85em;cursor:pointer;vertical-align:middle;position:relative}' +
    '.mrp-more:hover,.mrp-more:focus-visible{opacity:1}' +
    '.mrp-menu{position:absolute;z-index:50;top:calc(100% + 4px);inset-inline-start:0;min-width:160px;background:var(--surface,#fff);color:var(--ink,#111);border:1px solid var(--line,#ddd);border-radius:12px;box-shadow:0 8px 24px #0002;padding:4px;text-align:start}' +
    '.mrp-menu button{display:block;width:100%;padding:8px 12px;border:0;border-radius:8px;background:none;color:inherit;font:inherit;font-size:15px;text-align:start;cursor:pointer;white-space:nowrap}' +
    '.mrp-menu button:hover,.mrp-menu button:focus-visible{background:color-mix(in srgb,currentColor 8%,transparent)}' +
    '.mrp-dlg{position:fixed;inset:0;z-index:2147483001;background:#0007;display:flex;align-items:center;justify-content:center;direction:rtl;font-family:inherit}' +
    '.mrp-box{background:#fff;color:#1b1b1b;width:min(560px,100%);max-height:100%;overflow:auto;border-radius:20px;padding:20px;position:relative}' +
    '@media (max-width:640px){.mrp-dlg{align-items:flex-end}.mrp-box{border-radius:20px 20px 0 0;max-height:92vh}}' +
    '.mrp-box h2{font-size:20px;margin:0 0 12px}' +
    '.mrp-q{background:#f4f2ec;border-radius:12px;padding:10px 14px;margin:0 0 6px;max-height:9.5em;overflow:auto;line-height:1.7}' +
    '.mrp-w{font-size:13px;color:#666;margin:0 0 14px}' +
    '.mrp-box label{display:block;font-weight:700;margin:12px 0 4px}' +
    '.mrp-box textarea{width:100%;box-sizing:border-box;min-height:84px;border:1px solid #ccc;border-radius:10px;padding:8px 10px;font:inherit;font-size:16px;resize:vertical;background:#fff;color:#111}' +
    '.mrp-go{display:flex;gap:8px;margin-top:16px}.mrp-go button{flex:1;min-height:44px;border-radius:12px;border:1px solid #ccc;background:none;color:inherit;font:inherit;font-weight:700;cursor:pointer}' +
    '.mrp-go .pri{background:#1b1b1b;color:#fff;border-color:#1b1b1b}' +
    '.mrp-st{min-height:1.4em;margin-top:10px;font-size:14px;color:#555}' +
    '.mrp-x{position:absolute;top:10px;left:10px;width:40px;height:40px;border:0;border-radius:50%;background:#f1f1f1;font-size:18px;cursor:pointer}' +
    '.mrp-dlg button:focus-visible,.mrp-sel:focus-visible,.mrp-more:focus-visible{outline:3px solid #2563eb;outline-offset:2px}';
  var styled = false;
  function addStyle() { if (styled) return; styled = true; var s = document.createElement('style'); s.textContent = CSS; document.head.appendChild(s); }

  /* ---------- موضع النص ---------- */
  function citeOf(block) {
    if (!block) return '';
    var d = block.closest('[data-cite]'); if (d) return d.getAttribute('data-cite');
    var naql = block.closest('.naql') || block;
    var h = naql.querySelector('.naql-head, .src'); if (h) return clean(h.textContent).replace(/\s*·\s*/g, '، ');
    var c = block.querySelector('.cite'); return c ? clean(c.textContent).replace(/^\(|\)$/g, '') : '';
  }
  function ayahOf(el) {
    var d = el && el.closest('[data-ayah]'), k = d && d.getAttribute('data-ayah');
    if (!k) { var p = decodeURIComponent(location.pathname), m = p.match(/^\/(\d{1,3})\/(\d{1,3})\/?$/) || p.match(/\/آية\/(\d{1,3})\/(\d{1,3})\/?$/); if (m) k = m[1] + ':' + m[2]; }
    var x = /^(\d+):(\d+)/.exec(k || ''); return x ? x[1] + ':' + x[2] : '';
  }
  function section() {
    var p = decodeURIComponent(location.pathname);
    return /^\/مرقوم\//.test(p) ? 'marqum' : /^\/فسر\//.test(p) ? 'fasr' : /^\/مكنز\//.test(p) ? 'maknaz' : /^\/أفنان\//.test(p) ? 'afnan' : 'hub';
  }

  /* ---------- النافذة ---------- */
  var dlg = null, R = null, last = null;
  function open(r) {
    addStyle(); close(); R = r; last = document.activeElement;
    dlg = document.createElement('div'); dlg.className = 'mrp-dlg'; dlg.setAttribute('role', 'dialog'); dlg.setAttribute('aria-modal', 'true'); dlg.setAttribute('aria-label', 'أبلغ عن خطأ');
    dlg.innerHTML = '<div class="mrp-box"><button type="button" class="mrp-x" aria-label="إغلاق">✕</button><h2>أبلغ عن خطأ</h2>' +
      '<p class="mrp-q">' + esc(r.text) + '</p>' +
      '<p class="mrp-w">' + esc([r.cite, r.ayah ? 'الآية ' + r.ayah : ''].filter(Boolean).join(' · ') || decodeURIComponent(location.pathname)) + '</p>' +
      '<label for="mrp-n">ما الخطأ؟</label><textarea id="mrp-n" maxlength="2000" placeholder="مثل: سقطت كلمة، أو العزو إلى غير صاحبه، أو تصحيف"></textarea>' +
      '<label for="mrp-f">الصواب، إن عرفته <small style="font-weight:400">(اختياري، ومعه مصدره إن أمكن)</small></label><textarea id="mrp-f" maxlength="2000"></textarea>' +
      '<div class="mrp-go"><button type="button" class="pri" data-go="send">أرسل</button><button type="button" data-go="x">إلغاء</button></div><p class="mrp-st" role="status"></p></div>';
    dlg.addEventListener('click', function (e) {
      if (e.target === dlg) return close();
      var b = e.target.closest('button'); if (!b) return;
      if (b.classList.contains('mrp-x') || b.dataset.go === 'x') return close();
      if (b.dataset.go === 'send') send(b);
    });
    dlg.addEventListener('keydown', function (e) { if (e.key === 'Escape') close(); });
    document.body.appendChild(dlg);
    dlg.querySelector('#mrp-n').focus();
  }
  function close() { if (!dlg) return; dlg.remove(); dlg = null; if (last && last.focus) try { last.focus(); } catch (e) {} }
  function say(t) { var e = dlg && dlg.querySelector('.mrp-st'); if (e) e.textContent = t; }
  var str = function (v) { return { stringValue: String(v).slice(0, 2000) }; };
  function send(btn) {
    var note = dlg.querySelector('#mrp-n').value.trim(), fix = dlg.querySelector('#mrp-f').value.trim();
    if (note.length < 3) { say('اكتب ما الخطأ في سطر قصير.'); return; }
    btn.disabled = true; say('يُرسل…');
    var id = (crypto.randomUUID ? crypto.randomUUID() : String(Date.now()) + Math.random().toString(36).slice(2)).replace(/-/g, '');
    var name = 'projects/' + PROJECT + '/databases/(default)/documents/reports/' + id;
    var body = { writes: [{
      update: { name: name, fields: { text: str(R.text), note: str(note), fix: str(fix), cite: str(R.cite || ''), ayah: str(R.ayah || ''), url: str(location.href.slice(0, 500)), site: str(section()), status: str('new') } },
      currentDocument: { exists: false },
      updateTransforms: [{ fieldPath: 'createdAt', setToServerValue: 'REQUEST_TIME' }]
    }] };
    fetch('https://firestore.googleapis.com/v1/projects/' + PROJECT + '/databases/(default)/documents:commit?key=' + KEY, {
      method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(body)
    }).then(function (r) {
      if (!r.ok) throw new Error(r.status);
      say('وصل بلاغك، جزاك الله خيرًا.'); setTimeout(close, 1600);
    }).catch(function () { btn.disabled = false; say('تعذّر الإرسال، حاول بعد قليل.'); });
  }
  window.mathabaReport = open;

  /* ---------- عند تحديد نص: بجانب «اصنع بطاقة» ---------- */
  var selBtn = null, selT = 0;
  function hideSel() { if (selBtn) { selBtn.remove(); selBtn = null; } }
  function onSel() {
    clearTimeout(selT);
    selT = setTimeout(function () { // بعد زر البطاقة (share.js ينتظر ٢٥٠)، ليوضع بجانبه
      var s = window.getSelection && window.getSelection();
      var t = s && s.rangeCount ? clean(s.toString()) : '';
      if (!t || t.length < 2 || t.length > 1500 || dlg || document.querySelector('.msh-dlg')) return hideSel();
      var r = s.getRangeAt(0), node = r.commonAncestorContainer, el = node.nodeType === 1 ? node : node.parentElement;
      if (!el || el.closest(SKIP)) return hideSel();
      var rc = r.getBoundingClientRect(); if (!rc.width && !rc.height) return hideSel();
      addStyle();
      if (!selBtn) {
        selBtn = document.createElement('button'); selBtn.type = 'button'; selBtn.className = 'mrp-sel'; selBtn.textContent = 'أبلغ عن خطأ';
        selBtn.addEventListener('mousedown', function (e) { e.preventDefault(); });
        selBtn.addEventListener('click', function () {
          var block = selBtn._el.closest('.naql, p, li, dd, blockquote, td, article, section') || selBtn._el;
          var x = { text: selBtn._t, cite: citeOf(block), ayah: ayahOf(selBtn._el) };
          hideSel(); var sh = document.querySelector('.msh-sel'); if (sh) sh.remove(); open(x);
        });
        document.body.appendChild(selBtn);
      }
      selBtn._t = t; selBtn._el = el;
      var card = document.querySelector('.msh-sel'), touch = matchMedia('(pointer: coarse)').matches;
      var top, left, w = selBtn.offsetWidth || 120;
      if (card && card.style.top) { top = parseFloat(card.style.top); left = parseFloat(card.style.left) - w - 8; if (left < 8) left = parseFloat(card.style.left) + card.offsetWidth + 8;
        if (left + w > innerWidth - 8) { top += card.offsetHeight + 8; left = rc.left + rc.width / 2 - w / 2; } } // لا يتسع الجانبان في الجوال: تحته
      else { top = touch ? rc.bottom + 12 : rc.top - 46; if (top < 8) top = rc.bottom + 12; left = rc.left + rc.width / 2 - w / 2; }
      if (top > innerHeight - 50) top = innerHeight - 56;
      selBtn.style.top = top + 'px';
      selBtn.style.left = Math.max(8, Math.min(innerWidth - w - 8, left)) + 'px';
    }, 320);
  }

  /* ---------- «⋯» بجانب «شارك» تحت كل نقل ---------- */
  function textOf(block) {
    var t = block.querySelector('.naql-text');
    if (t) return clean(t.textContent).replace(/^«|»$/g, '');
    var cp = block.cloneNode(true); [].forEach.call(cp.querySelectorAll('.cite, .msh-b, .mrp-more, .mth-more, details'), function (x) { x.remove(); });
    return clean(cp.textContent);
  }
  function closeMenus() { [].forEach.call(document.querySelectorAll('.mrp-menu'), function (m) { m.remove(); }); }
  function addMore(shareBtn) {
    var host = shareBtn.parentNode; if (!host || host.querySelector(':scope > .mrp-more')) return;
    addStyle();
    var b = document.createElement('button'); b.type = 'button'; b.className = 'mrp-more'; b.textContent = '⋯';
    b.setAttribute('aria-label', 'خيارات أخرى'); b.setAttribute('aria-haspopup', 'menu'); b.setAttribute('aria-expanded', 'false');
    b.addEventListener('click', function (e) {
      e.preventDefault(); e.stopPropagation();
      var had = b.querySelector('.mrp-menu'); closeMenus(); if (had) { b.setAttribute('aria-expanded', 'false'); return; }
      var m = document.createElement('div'); m.className = 'mrp-menu'; m.setAttribute('role', 'menu');
      m.innerHTML = '<button type="button" role="menuitem" data-a="report">أبلغ عن خطأ</button><button type="button" role="menuitem" data-a="copy">انسخ النص</button>';
      m.addEventListener('click', function (ev) {
        ev.stopPropagation(); var a = ev.target.closest('[data-a]'); if (!a) return;
        var text = textOf(host), cite = citeOf(host);
        closeMenus(); b.setAttribute('aria-expanded', 'false');
        if (a.dataset.a === 'report') open({ text: text, cite: cite, ayah: ayahOf(host) });
        else if (navigator.clipboard) navigator.clipboard.writeText(text + (cite ? '\n(' + cite + ')' : '')).catch(function () {});
      });
      b.appendChild(m); b.setAttribute('aria-expanded', 'true'); m.querySelector('button').focus();
    });
    shareBtn.insertAdjacentElement('afterend', b);
  }
  function scan(root) {
    if (!root || root.nodeType !== 1) return;
    if (root.classList.contains('msh-b')) return addMore(root);
    [].forEach.call(root.querySelectorAll('.msh-b'), addMore);
  }
  function start() {
    scan(document.body);
    new MutationObserver(function (ms) { ms.forEach(function (m) { m.addedNodes.forEach(function (n) { if (n.nodeType === 1 && !/mrp-/.test(n.className)) scan(n); }); }); })
      .observe(document.body, { childList: true, subtree: true });
    document.addEventListener('selectionchange', onSel);
    document.addEventListener('click', function (e) { if (!e.target.closest('.mrp-more')) closeMenus(); if (e.target.closest('.msh-sel')) hideSel(); });
    addEventListener('scroll', hideSel, { passive: true });
  }
  if (document.body) start(); else document.addEventListener('DOMContentLoaded', start);
})();
