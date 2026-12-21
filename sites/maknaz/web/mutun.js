// مكتبة المتون: #m فهرس المتون، #m/<id> المتن بأبوابه وأبياته، وتحت كل بيت شروحه، و#m/<id>/<n> بيت بعينه.
// البيانات من data/mutun/ (يولّدها scripts/build_site.py).
const Mutun = (() => {
  const SCI = {tajwid: 'متون التجويد', qiraat: 'متون القراءات'};
  const KIND = {sharh: 'شرح', hashiya: 'حاشية'};
  const st = {shown: JSON.parse(localStorage.getItem('mutun.shown') || '{}')};  // الشروح الظاهرة لكل متن
  const who = s => s.author ? `${esc(s.author)}${s.death ? ` (ت ${ar(s.death)}هـ)` : ''}` : '';
  const para = t => esc(t).split('\n').map(l => `<p>${l}</p>`).join('');

  const SCI_ORDER = ['qiraat', 'tajwid'];
  const plural = (n, one, many) => `${ar(n)} ${n === 1 ? one : many}`;

  async function renderIndex() {
    const idx = await getJSON('data/mutun/index.json') || [];
    document.title = 'المتون — مكنز';
    const scis = SCI_ORDER.filter(sci => idx.some(m => m.science === sci));
    let h = `<div class="mt-wrap"><header class="mt-hero"><h1 class="mt-h">المتون وشروحها</h1>
      <p class="muted">كل بيت مربوط بشروحه وحواشيه. النصوص بحروفها من مصادرها.</p>
      <p class="mt-hz-p"><a class="btn" href="../تعاهد/#متون">احفظ المتن في تعاهد</a> <span class="muted">خطة يومية للحفظ والربط والمراجعة، ومتابعتها.</span></p></header>
      <nav class="mt-jump">${scis.map(sci => `<a href="#m" data-j="${sci}">${SCI[sci]} <small>${ar(idx.filter(m => m.science === sci).length)}</small></a>`).join('')}</nav>`;
    for (const sci of scis) {
      const ms = idx.filter(m => m.science === sci);
      h += `<section class="mt-grp" id="mt-${sci}"><h2 class="mt-sci">${SCI[sci]}<small>${plural(ms.length, 'متن', 'متون')}</small></h2><div class="mt-cards">`;
      for (const m of ms) {
        const withText = m.shuruh.filter(s => s.segs).length, cat = m.shuruh.length - withText;
        h += `<article class="mt-ent"><a class="mt-ent-a" href="#m/${m.id}"><b>${esc(m.title)}</b><span class="muted">${who(m)}</span></a>
          <div class="mt-stats"><span><b>${ar(m.verses)}</b> بيتًا</span>${withText ? `<span><b>${ar(withText)}</b> ${withText > 1 ? 'شروح' : 'شرح'} بنصها</span>` : ''}${cat ? `<span><b>${ar(cat)}</b> في الفهرس</span>` : ''}</div>
          <div class="mt-acts"><a class="btn" href="#m/${m.id}">اقرأ المتن</a><a class="btn o" href="../تعاهد/#متون/mk${m.id}">احفظه في تعاهد</a></div></article>`;
      }
      h += '</div></section>';
    }
    $('#mutun').innerHTML = h + '</div>';
    $('#mutun').querySelectorAll('[data-j]').forEach(a => a.onclick = e => { e.preventDefault(); document.getElementById(`mt-${a.dataset.j}`)?.scrollIntoView({behavior: 'smooth', block: 'start'}); });
  }

  // صفحة المتن: بلا بيت محدد تعرض الأبواب قوالب؛ واختيار باب (أو بيت) يعرض أبيات ذلك الباب وحده مبتدئًا بأول بيت منه.
  async function renderMatn(id, at) {
    const [idx, d] = await Promise.all([getJSON('data/mutun/index.json'), getJSON(`data/mutun/${id}.json`)]);
    const m = idx?.find(x => x.id === id);
    if (!m || !d) { $('#mutun').innerHTML = '<div class="loading">لم يوجد المتن.</div>'; return; }
    document.title = `${m.short} — مكنز`;
    const src = Object.fromEntries(m.shuruh.map(s => [s.id, s]));
    const withText = m.shuruh.filter(s => s.segs);
    const shown = new Set(st.shown[id] || withText.map(s => s.id));
    const segsAt = {};  // المقطع يظهر بعد آخر بيت من مداه
    for (const g of d.segs) if (!g.par) (segsAt[g.t] ||= []).push(g);
    const kids = {};
    for (const g of d.segs) if (g.par) (kids[g.par] ||= []).push(g);
    const secs = d.sections.filter(s => !s.p);
    const nIn = s => d.verses.filter(v => v.n >= s.f && v.n <= s.to).length;
    const si = at ? secs.findIndex(s => at >= s.f && at <= s.to) : -1;
    const sec = secs[si];

    let h = `<div class="mt-wrap"><div class="crumb"><a href="#m">المتون</a><span>·</span><span>${SCI[m.science] || ''}</span>${sec ? `<span>·</span><a href="#m/${id}">${esc(m.short)}</a>` : ''}</div>`;
    if (!sec) {
      h += `<h1 class="mt-h">${esc(m.title)}</h1><div class="muted">${who(m)}${m.notes ? ` — ${esc(m.notes)}` : ''}</div>
        <p><a class="btn" href="../تعاهد/#متون/mk${m.id}">احفظ هذا المتن في تعاهد</a></p>`;
      const cat = m.shuruh.filter(s => !s.segs);
      if (cat.length) h += `<details class="mt-cat"><summary>شروح وحواش في الفهرس لم يُدخل نصها (${ar(cat.length)})</summary><ul>${cat.map(s =>
        `<li><b>${esc(s.title)}</b>${s.author ? ' — ' + who(s) : ''} <span class="tag">${KIND[s.kind] || ''}${s.parent && src[s.parent] ? ' على ' + esc(src[s.parent].short) : ''}</span>${s.url ? ` <a href="${esc(s.url)}" target="_blank" rel="noopener">المصوّرة</a>` : ''}${s.notes ? `<div class="muted">${esc(s.notes)}</div>` : ''}</li>`).join('')}</ul></details>`;
    }
    if (secs.length && !sec) {  // الأبواب قوالب
      h += `<h2 class="mt-sci">الأبواب<small>${plural(secs.length, 'بابًا', 'بابًا')}</small></h2><div class="mt-abwab">${secs.map((s, i) => {
        const n = nIn(s);
        return `<a class="mt-bab" href="#m/${id}/${s.f}"><span class="mt-bab-i">${ar(i + 1)}</span><b>${esc(s.t)}</b><span class="muted">${s.f === s.to ? `البيت ${ar(s.f)}` : `الأبيات ${ar(s.f)}–${ar(s.to)}`}${n && n !== s.to - s.f + 1 ? ` · ${ar(n)} مدخلة` : ''}</span></a>`;
      }).join('')}</div></div>`;
      $('#mutun').innerHTML = h;
      return;
    }
    const nav = () => sec ? `<nav class="mt-pn">${si > 0 ? `<a class="btn o" href="#m/${id}/${secs[si - 1].f}">→ ${esc(secs[si - 1].t)}</a>` : '<span></span>'}<a class="btn o" href="#m/${id}">كل الأبواب</a>${secs[si + 1] ? `<a class="btn o" href="#m/${id}/${secs[si + 1].f}">${esc(secs[si + 1].t)} ←</a>` : '<span></span>'}</nav>` : '';
    if (sec) h += `<h1 class="mt-h mt-h-bab">${esc(sec.t)}</h1><div class="muted">${esc(m.title)} · ${sec.f === sec.to ? `البيت ${ar(sec.f)}` : `الأبيات ${ar(sec.f)}–${ar(sec.to)}`}</div>`;
    if (withText.length) h += `<div class="mt-shs"><span>الشروح الظاهرة:</span>${withText.map(s =>
      `<label class="chip"><input type="checkbox" data-s="${s.id}"${shown.has(s.id) ? ' checked' : ''}> ${esc(s.short)}</label>`).join('')}</div>`;
    h += '<div class="mt-verses">';
    let prev = 0;
    const secAt = Object.fromEntries(d.sections.map(s => [s.f, s]));
    for (const v of d.verses) {
      if (sec && (v.n < sec.f || v.n > sec.to)) continue;
      if (!sec && secAt[v.n]) h += `<h3 class="mt-sec">${esc(secAt[v.n].t)}</h3>`;
      else if (sec && v.n !== sec.f && secAt[v.n]) h += `<h3 class="mt-sec">${esc(secAt[v.n].t)}</h3>`;  // أبواب فرعية داخل الباب
      else if (!secs.length && prev && v.n !== prev + 1) h += '<div class="mt-gap">…</div>';
      prev = v.n;
      h += `<div class="mt-v${at === v.n && at !== sec?.f ? ' on' : ''}" id="mv${v.n}"><a class="mt-n" href="#m/${id}/${v.n}">${ar(v.n)}</a><div class="mt-b"><span>${esc(v.s)}</span><span>${esc(v.a)}</span></div></div>`;
      const gs = (segsAt[v.n] || []).filter(g => shown.has(g.src));
      for (const g of gs) {
        const s = src[g.src];
        h += `<details class="mt-seg"${gs.length === 1 && at === v.n ? ' open' : ''}><summary><b>${esc(s.short)}</b>${g.f !== g.t ? ` على الأبيات ${ar(g.f)}–${ar(g.t)}` : ''}${g.l ? ` — ${esc(g.l)}` : ''} <span class="muted">ص${ar(g.pg)}</span></summary>${para(g.x)}${
          (kids[g.id] || []).map(k => `<div class="mt-hash"><b>${esc(src[k.src]?.short || '')}</b> ${para(k.x)}</div>`).join('')}</details>`;
      }
    }
    $('#mutun').innerHTML = h + '</div>' + nav() + '</div>';
    $('#mutun').querySelectorAll('.mt-shs input').forEach(c => c.onchange = () => {
      st.shown[id] = [...$('#mutun').querySelectorAll('.mt-shs input:checked')].map(x => +x.dataset.s);
      localStorage.setItem('mutun.shown', JSON.stringify(st.shown));
      renderMatn(id, at);
    });
    if (at && (!sec || at !== sec.f)) document.getElementById(`mv${at}`)?.scrollIntoView({block: 'start'});
    else scrollTo(0, 0);  // أول الباب: أعلى الصفحة
  }

  async function render(path) {  // path: '' أو '<id>' أو '<id>/<n>'، والمعرّف قد يكون اسم المتن المختصر (من البحث الموحد في مثابة)
    const [p0, p1] = path.split('/').filter(Boolean);
    let id = Number(p0);
    if (p0 && !id) { const idx = await getJSON('data/mutun/index.json') || []; id = idx.find(m => m.short === p0 || m.title === p0)?.id; }
    return id ? renderMatn(id, Number(p1) || undefined) : renderIndex();
  }
  return {render};
})();
