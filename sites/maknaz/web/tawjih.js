// قائمة «توجيه القراءات الشاذة» (#tj فهرس السور، #tj/<سورة> مواضعها)
// البيانات من build_site: data/tawjih/index.json و data/tawjih/{s}.json (تعتمد على app.js: $ esc arS ar getJSON surahName tjText)
const Tawjih = (() => {
  async function index(el) {
    const ix = await getJSON('data/tawjih/index.json');
    const ss = Object.keys(ix.surahs).map(Number);
    const total = ss.reduce((n, s) => n + Object.values(ix.surahs[s]).reduce((a, b) => a + b, 0), 0);
    el.innerHTML = `<h2>توجيه القراءات الشاذة</h2>
      <p class="muted">${arS(total)} موضعًا من «المحتسب في تبيين وجوه شواذ القراءات» لابن جني (ت ٣٩٢هـ)، مرتبة على السور. يظهر توجيه كل قراءة أيضًا في لوحة الكلمة تحت «القراءات الشاذة».</p>
      <div class="tjx-grid">${ss.map(s => `<a class="tjx-s" href="#tj/${s}"><b>${esc(surahName(s))}</b><small>${arS(Object.values(ix.surahs[s]).reduce((a, b) => a + b, 0))}</small></a>`).join('')}</div>`;
  }
  async function surah(el, s) {
    const d = await getJSON(`data/tawjih/${s}.json`);
    const ix = await getJSON('data/tawjih/index.json');
    const ss = Object.keys(ix.surahs).map(Number), i = ss.indexOf(s);
    const nav = `<div class="anav">${i > 0 ? `<a class="btn o" href="#tj/${ss[i - 1]}">› سورة ${esc(surahName(ss[i - 1]))}</a>` : '<span></span>'}<a class="btn o" href="#tj">السور</a>${i < ss.length - 1 ? `<a class="btn o" href="#tj/${ss[i + 1]}">سورة ${esc(surahName(ss[i + 1]))} ‹</a>` : '<span></span>'}</div>`;
    el.innerHTML = `<h2>توجيه القراءات الشاذة: سورة ${esc(surahName(s))}</h2>${nav}
      ${d.entries.map(e => {
        const src = d.sources[e.src]?.source || {};
        return `<div class="tjx-e">
          <div><a class="tjx-a" href="#w/${e.keys[0] || `${s}:${e.a}:1`}" title="افتح الكلمة في المصحف">الآية ${arS(e.a)}</a> <b class="sht">${esc(e.quote)}</b></div>
          <div class="muted">${esc(e.report)}</div>
          <details><summary>التوجيه</summary><div class="shtjt">${tjText(e.tawjih)}</div></details>
          <div class="src">${esc(src.title || '')} لـ${esc(src.author || '')}، ج${arS(e.vol)} ص${arS(e.page)}</div></div>`;
      }).join('')}${nav}`;
  }
  return {
    async render(rest) {
      const el = $('#tawjihv');
      const m = /^(\d+)$/.exec(rest || '');
      document.title = 'توجيه القراءات الشاذة — مكنز';
      if (m && (META.tawjih_surahs || []).includes(+m[1])) await surah(el, +m[1]); else await index(el);
    },
  };
})();
