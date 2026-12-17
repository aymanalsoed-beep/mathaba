/* البحث بالصوت: زر ميكروفون بجانب كل مربع بحث (form[role=search]) في المتصفحات التي فيها التعرف على الكلام
 * (Web Speech API: Chrome وSafari وEdge). يسمع القارئ بالعربية، فيكتب ما قاله في المربع ويبحث.
 * لا يُرسل شيء إلى مثابة؛ التعرف على الكلام يتولاه المتصفح نفسه. */
(function () {
  var SR = window.SpeechRecognition || window.webkitSpeechRecognition;
  if (!SR) return;
  var MIC = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><rect x="9" y="3" width="6" height="11" rx="3"/><path d="M5 11a7 7 0 0 0 14 0M12 18v3"/></svg>';
  function attach(form) {
    var input = form.querySelector('input[type=search], input[name=q]');
    if (!input || form.querySelector('.mic')) return;
    var b = document.createElement('button');
    b.type = 'button'; b.className = 'mic'; b.innerHTML = MIC;
    b.setAttribute('aria-label', 'ابحث بصوتك'); b.title = 'ابحث بصوتك';
    var rec = null;
    b.addEventListener('click', function () {
      if (rec) { rec.stop(); return; }
      rec = new SR(); rec.lang = 'ar-SA'; rec.interimResults = true; rec.maxAlternatives = 1;
      b.classList.add('on'); b.setAttribute('aria-pressed', 'true');
      var final = '';
      rec.onresult = function (e) {
        var t = ''; for (var i = 0; i < e.results.length; i++) t += e.results[i][0].transcript;
        input.value = t; if (e.results[e.results.length - 1].isFinal) final = t;
      };
      rec.onerror = function () {};
      rec.onend = function () {
        rec = null; b.classList.remove('on'); b.setAttribute('aria-pressed', 'false');
        if ((final || input.value).trim()) { if (form.requestSubmit) form.requestSubmit(); else form.submit(); }
      };
      rec.start();
    });
    input.after(b);
  }
  function all() { document.querySelectorAll('form[role=search]').forEach(attach); }
  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', all); else all();
})();
