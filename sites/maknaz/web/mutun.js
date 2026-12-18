// مكتبة المتون: #m فهرس المتون، #m/<id> المتن بأبوابه وأبياته، وتحت كل بيت شروحه ومواضعه في المصحف، و#m/<id>/<n> بيت بعينه.
// البيانات من data/mutun/ (يولّدها scripts/build_site.py).
const Mutun = (() => {
  const SCI = {tajwid: 'متون التجويد', qiraat: 'متون القراءات'};
  const KIND = {sharh: 'شرح', hashiya: 'حاشية'};
  const st = {shown: JSON.parse(localStorage.getItem('mutun.shown') || '{}')};  // الشروح الظاهرة لكل متن
  const who = s => s.author ? `${esc(s.author)}${s.death ? ` (ت ${ar(s.death)}هـ)` : ''}` : '';
  const para = t => esc(t).split('\n').map(l => `<p>${l}</p>`).join('');

  async function renderIndex() {
    const idx = await getJSON('data/mutun/index.json') || [];
    document.title = 'المتون — مكنز';
    let h = `<div class="mt-wrap"><h1 class="mt-h">المتون وشروحها</h1>
      <p class="muted">كل بيت مربوط بشروحه وحواشيه، وبمواضعه في المصحف. النصوص بحروفها من مصادرها.</p>
      <p><a class="btn" href="../تعاهد/#متون">احفظ المتن في تعاهد</a> <span class="muted">خطة يومية للحفظ والربط والمراجعة، ومتابعتها.</span></p>`;
    for (const sci of Object.keys(SCI)) {
      const ms = idx.filter(m => m.science === sci);
      if (!ms.length) continue;
      h += `<h2 class="mt-sci">${SCI[sci]}</h2><div class="mt-cards">`;
      for (const m of ms) {
        const withText = m.shuruh.filter(s => s.segs), cat = m.shuruh.filter(s => !s.segs);
        h += `<div class="mt-cardw"><a class="mt-card" href="#m/${m.id}"><b>${esc(m.title)}</b><span class="muted">${who(m)}</span>
          <span>${ar(m.verses)} بيتًا مدخلًا${withText.length ? ` · ${ar(withText.length)} ${withText.length > 1 ? 'شروح' : 'شرح'} بنصها` : ''}${cat.length ? ` · ${ar(cat.length)} في الفهرس` : ''}</span></a><a class="btn o mt-hz" href="../تعاهد/#متون/mk${m.id}">احفظه في تعاهد</a></div>`;
      }
      h += '</div>';
    }
    $('#mutun').innerHTML = h + '</div>';
  }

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
    const secAt = Object.fromEntries(d.sections.map(s => [s.f, s]));

    let h = `<div class="mt-wrap"><div class="crumb"><a href="#m">المتون</a><span>·</span><span>${SCI[m.science] || ''}</span></div>
      <h1 class="mt-h">${esc(m.title)}</h1><div class="muted">${who(m)}${m.notes ? ` — ${esc(m.notes)}` : ''}</div>
      <p><a class="btn o" href="../تعاهد/#متون/mk${m.id}">احفظه في تعاهد</a></p>`;
    if (withText.length) h += `<div class="mt-sh"><span>الشروح الظاهرة:</span>${withText.map(s =>
      `<label class="chip"><input type="checkbox" data-s="${s.id}"${shown.has(s.id) ? ' checked' : ''}> ${esc(s.short)}</label>`).join('')}</div>`;
    const cat = m.shuruh.filter(s => !s.segs);
    if (cat.length) h += `<details class="mt-cat"><summary>شروح وحواش في الفهرس لم يُدخل نصها (${ar(cat.length)})</summary><ul>${cat.map(s =>
      `<li><b>${esc(s.title)}</b>${s.author ? ' — ' + who(s) : ''} <span class="tag">${KIND[s.kind] || ''}${s.parent && src[s.parent] ? ' على ' + esc(src[s.parent].short) : ''}</span>${s.url ? ` <a href="${esc(s.url)}" target="_blank" rel="noopener">المصوّرة</a>` : ''}${s.notes ? `<div class="muted">${esc(s.notes)}</div>` : ''}</li>`).join('')}</ul></details>`;
    if (d.sections.length) h += `<nav class="mt-toc">${d.sections.map(s => `<a href="#m/${id}/${s.f}">${esc(s.t)}</a>`).join('')}</nav>`;
    h += '<div class="mt-verses">';
    let prev = 0;
    for (const v of d.verses) {
      if (secAt[v.n]) h += `<h3 class="mt-sec">${esc(secAt[v.n].t)}</h3>`;
      else if (!d.sections.length && v.n !== prev + 1) h += '<div class="mt-gap">…</div>';
      prev = v.n;
      h += `<div class="mt-v" id="mv${v.n}"><a class="mt-n" href="#m/${id}/${v.n}">${ar(v.n)}</a><div class="mt-b"><span>${esc(v.s)}</span><span>${esc(v.a)}</span></div></div>`;
      const links = [];
      for (const r of v.rules || []) links.push(r.k.length ? `<a class="tag" href="#w/${r.k[0]}" title="أول المواضع">${esc(r.t)}: ${ar(r.n)} ${r.n > 10 ? 'موضعًا' : 'مواضع'}</a>` : `<span class="tag">${esc(r.t)}</span>`);
      for (const k of v.keys || []) links.push(`<a class="tag" href="#w/${k}">${ar(k)}</a>`);
      if (links.length) h += `<div class="mt-loc"><span class="muted">مواضعه:</span> ${links.join(' ')}</div>`;
      const gs = (segsAt[v.n] || []).filter(g => shown.has(g.src));
      for (const g of gs) {
        const s = src[g.src];
        h += `<details class="mt-seg"${gs.length === 1 && at === v.n ? ' open' : ''}><summary><b>${esc(s.short)}</b>${g.f !== g.t ? ` على الأبيات ${ar(g.f)}–${ar(g.t)}` : ''}${g.l ? ` — ${esc(g.l)}` : ''} <span class="muted">ص${ar(g.pg)}</span></summary>${para(g.x)}${
          (kids[g.id] || []).map(k => `<div class="mt-hash"><b>${esc(src[k.src]?.short || '')}</b> ${para(k.x)}</div>`).join('')}</details>`;
      }
    }
    $('#mutun').innerHTML = h + '</div></div>';
    $('#mutun').querySelectorAll('.mt-sh input').forEach(c => c.onchange = () => {
      st.shown[id] = [...$('#mutun').querySelectorAll('.mt-sh input:checked')].map(x => +x.dataset.s);
      localStorage.setItem('mutun.shown', JSON.stringify(st.shown));
      renderMatn(id, at);
    });
    if (at) document.getElementById(`mv${at}`)?.scrollIntoView({block: 'start'});
  }

  async function render(path) {  // path: '' أو '<id>' أو '<id>/<n>'، والمعرّف قد يكون اسم المتن المختصر (من البحث الموحد في مثابة)
    const [p0, p1] = path.split('/').filter(Boolean);
    let id = Number(p0);
    if (p0 && !id) { const idx = await getJSON('data/mutun/index.json') || []; id = idx.find(m => m.short === p0 || m.title === p0)?.id; }
    return id ? renderMatn(id, Number(p1) || undefined) : renderIndex();
  }
  return {render};
})();
