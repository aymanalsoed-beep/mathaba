'use strict';
// مكنز: المصاحف المرتلة. مشغّل أسفل المصحف يتبع عدسة الرواية: يعرض مصاحف الروايات المختارة،
// ويظلّل الآية التي يقرؤها القارئ على عدّ روايته، ويقلب الصفحة معه.
// الفهرس data/recitations.json يولّده scripts/fetch_recitations.py من mp3quran، والصوت يُشغَّل من خوادمه.
const Player = (() => {
  const P = {items: [], all: false, cur: null, s: null, t: null, c: null, ay: null, n: 0, follow: true, ok: false};
  const audio = new Audio();
  audio.preload = 'none';
  // سرعة التلاوة يختارها القارئ من إعدادات مثابة (mathaba-rec-rate)
  audio.addEventListener('play', () => { const r = +localStorage.getItem('mathaba-rec-rate'); audio.playbackRate = r > 0 ? r : 1; });
  const ICON = {play: '<svg viewBox="0 0 16 16" width="16" height="16" aria-hidden="true"><path d="M12 8 4 3v10z" fill="currentColor" transform="matrix(-1 0 0 1 16 0)"/></svg>',
    pause: '<svg viewBox="0 0 16 16" width="16" height="16" aria-hidden="true"><path d="M4 3h3v10H4zM9 3h3v10H9z" fill="currentColor"/></svg>'};
  const sss = s => String(s).padStart(3, '0');
  const COUNT = {madani: 2, makki: 3, basri: 5, shami: 4, kufi: 6};
  const countOf = it => it.qari === 'أبو جعفر' ? 1 : COUNT[MISR[it.qari] || 'kufi'];
  const ridOf = it => it.rawi && META.riwayat.find(r => r.qari === it.qari && r.rawi === it.rawi)?.id;
  const item = id => P.items.find(x => x.id === id);
  const hasSurah = (it, s) => !it.surahs || it.surahs.includes(s);
  const label = it => `${it.reciter}${it.style && it.style !== 'مرتل' ? ' (' + it.style + ')' : ''}${it.tariq ? ' ' + it.tariq : ''}`;

  // المصاحف المعروضة: مصاحف الروايات المختارة في العدسة، أو حفص إن لم يُختر أحد، أو الكل
  function shown() {
    const rids = RIDS().length ? RIDS() : [META.riwayat.find(r => r.rawi === 'حفص')?.id];
    return P.all ? P.items : P.items.filter(x => !x.jam && rids.includes(x.rid));
  }
  function render() {
    const el = $('#player');
    if (!el) return;
    if (!P.ok) { el.innerHTML = ''; return; }
    const list = shown();
    if (!audio.paused && P.cur && !list.includes(item(P.cur))) list.unshift(item(P.cur));
    // مع مصحف التجويد يُقدَّم المصحف المعلّم أو المجوّد (بتظليل) ما لم يختر المستعمل مصحفًا
    const tj = S.tajweed && !localStorage.getItem('maknaz.rec') && list.find(x => x.timing && /معلم|مجود/.test(x.style || ''));
    if (tj && P.cur !== tj.id && audio.paused) P.cur = tj.id;
    if (!list.some(x => x.id === P.cur)) P.cur = (list[0] || {}).id || null;
    const groups = new Map();
    for (const it of list) {
      const g = it.jam ? 'مصاحف الجمع' : it.rawi ? `${it.rawi} عن ${it.qari}` : it.qari;
      if (!groups.has(g)) groups.set(g, []);
      groups.get(g).push(it);
    }
    // المفضلة من إعدادات مثابة (public/fav.js) تتقدّم القائمة
    const FAV = window.mathabaFav, favs = FAV ? list.filter(it => FAV.has('rec', it.id)) : [];
    const favOpts = favs.length ? `<optgroup label="المفضلة">${favs.map(it => `<option value="${it.id}"${it.id === P.cur ? ' selected' : ''}>★ ${esc(label(it))}</option>`).join('')}</optgroup>` : '';
    const opts = favOpts + [...groups].map(([g, xs]) => `<optgroup label="${esc(g)}">${xs.map(it =>
      `<option value="${it.id}"${it.id === P.cur && !favs.includes(it) ? ' selected' : ''}>${esc(label(it))}${it.timing ? '' : ' · بلا تظليل'}</option>`).join('')}</optgroup>`).join('');
    const playing = !audio.paused;
    el.innerHTML = `<div class="pl-in">
      <button type="button" class="pl-b" id="plPrev" title="الآية السابقة" aria-label="الآية السابقة">›</button>
      <button type="button" class="pl-b main" id="plPlay" title="${playing ? 'إيقاف' : 'استمع'}" aria-label="${playing ? 'إيقاف' : 'استمع'}">${playing ? ICON.pause : ICON.play}</button>
      <button type="button" class="pl-b" id="plNext" title="الآية التالية" aria-label="الآية التالية">‹</button>
      ${list.length ? `<select id="plRec" aria-label="المصحف المرتل">${opts}</select>`
        : `<span class="pl-st">لا مصحف مرتلًا لمن اخترت بعد.</span>`}
      <label class="pl-all"><input type="checkbox" id="plAll"${P.all ? ' checked' : ''}> كل الروايات</label>
      <span class="pl-st" id="plSt">${esc(status())}</span></div>`;
    $('#plPlay').onclick = () => playing ? audio.pause() : start();
    $('#plPrev').onclick = () => step(-1);
    $('#plNext').onclick = () => step(1);
    $('#plAll').onchange = e => { P.all = e.target.checked; render(); };
    const sel = $('#plRec');
    // نجمة المصحف المرتل المختار
    if (sel && FAV) {
      const cur = () => { const it = item(+sel.value); return it && {id: it.id, t: label(it)}; };
      sel.after(FAV.star('rec', cur, 'هذا المصحف المرتل'));
      sel.addEventListener('change', () => document.querySelectorAll('#player .mth-star').forEach(b => b.refresh()));
    }
    if (sel) sel.onchange = () => {
      const was = !audio.paused, at = P.s && P.n ? keyAt(P.n) : null;
      P.cur = +sel.value; localStorage.setItem('maknaz.rec', P.cur);
      audio.pause(); P.s = null;
      if (was && at) playKey(at); else render();
    };
  }
  function status() {
    if (!P.s) return '';
    const it = item(P.cur);
    let t = `سورة ${surahName(P.s)}`;
    if (P.n) t += `، الآية ${ar(P.n)}`;
    if (it && !P.c) t += !it.timing ? ' · لا توقيت لهذا المصحف، فلا تظليل' : P.t ? ' · لم يطابق التوقيت عدّ الآي، فلا تظليل' : ' · تعذّر تحميل التوقيت، فلا تظليل';
    else if (it && P.c && P.c !== 6) t += ` · على العدّ ${COUNT_NAME[P.c]}`;
    return t;
  }
  const setStatus = () => { const e = $('#plSt'); if (e) e.textContent = status(); };

  // كلمات السورة بترتيبها، وبدايات آيها في كل عدّ
  async function loadSurah(s) {
    const ay = await ayatOf(s);
    const keys = ay.a.flatMap(x => x.w.map(w => w[0]));
    const page = new Map(); for (const x of ay.a) for (const w of x.w) page.set(w[0], x.p);
    return {keys, starts: ay.c || {}, page};
  }
  async function loadTiming(it, s) {
    if (!it.timing) return null;
    let t = await fetch(`data/timings/${it.id}/${sss(s)}.json`).then(r => r.ok ? r.json() : null).catch(() => null);
    if (!t) t = await fetch(`https://www.mp3quran.net/api/v3/ayat_timing?surah=${s}&read=${it.id}`)
      .then(r => r.ok ? r.json() : null).then(rows => {
        if (!rows || !rows.length) return null;
        const a = new Array(Math.max(...rows.map(x => x.ayah)) + 1).fill(null);
        for (const x of rows) a[x.ayah] = [x.start_time, x.end_time];
        return a;
      }).catch(() => null);
    return t;
  }
  // عدّ التوقيت: عدّ رواية القارئ إن طابق عدد آي السورة، وإلا الكوفي، وإلا أي عدّ يطابق
  function pickCount(it, t, starts) {
    if (!t) return null;
    const n = t.length - 1;
    for (const c of [countOf(it), 6, 2, 1, 3, 4, 5]) if ((starts[c] || []).length === n) return c;
    return null;
  }
  // الآية (على عدّ c) التي فيها الكلمة
  function ayahOfKey(k) {
    const i = P.ay.keys.indexOf(k), st = P.ay.starts[P.c] || [];
    let n = 0; while (n < st.length && st[n] <= i) n++;
    return n;
  }
  const range = n => { const st = P.ay.starts[P.c]; return [st[n - 1], n < st.length ? st[n] : P.ay.keys.length]; };
  const keyAt = n => P.c ? P.ay.keys[range(n)[0]] : `${P.s}:1:1`;

  async function prepare(s) {
    const it = item(P.cur);
    if (!it) return null;
    if (P.s === s && audio.getAttribute('src')) return it;
    P.s = s; P.n = 0; P.t = null; P.c = null;
    P.ay = await loadSurah(s);
    P.t = await loadTiming(it, s);
    P.c = pickCount(it, P.t, P.ay.starts);
    audio.src = `${it.server}${sss(s)}.mp3`;
    return it;
  }
  function seek(sec) {
    const go = () => { audio.currentTime = sec; audio.play().catch(fail); };
    if (audio.readyState >= 1) go(); else { audio.addEventListener('loadedmetadata', go, {once: true}); audio.load(); }
  }
  const fail = () => { toast('تعذّر تشغيل التلاوة'); render(); };

  async function playKey(k) {
    const s = +k.split(':')[0];
    const it = item(P.cur);
    if (!it) { toast('لا مصحف مرتلًا مختارًا'); return; }
    if (!hasSurah(it, s)) { toast('ليست هذه السورة في هذا المصحف'); return; }
    await prepare(s);
    P.follow = true;
    if (!P.c) { P.n = 0; seek(0); render(); return; }
    const n = Math.max(1, ayahOfKey(k));
    seek(n === 1 || !P.t[n] ? 0 : P.t[n][0] / 1000);
    paint(n); render();
  }
  function start() {
    if (P.s && audio.getAttribute('src') && audio.currentTime > 0) { audio.play().catch(fail); render(); return; }
    // من الكلمة المختارة، وإلا من أول ما يظهر من الصفحة
    const k = S.sel || document.querySelector(S.view === 'ayah' ? '#ayah .atext .w[data-k]' : '#mushaf .w[data-k]')?.dataset.k;
    if (k) playKey(k);
  }
  function step(d) {
    if (!P.s || !P.c) return;
    const n = Math.min(Math.max(1, (P.n || 1) + d), P.ay.starts[P.c].length);
    if (!P.t[n]) return;
    seek(n === 1 ? 0 : P.t[n][0] / 1000); paint(n);
  }

  // التظليل: كلمات الآية الجارية، ويُقلب المصحف إلى موضع القراءة
  function paint(n) {
    if (n !== undefined) P.n = n;
    document.querySelectorAll('.w.pl').forEach(e => e.classList.remove('pl'));
    setStatus();
    if (!P.s || !P.c || !P.n) return;
    const [a, b] = range(P.n);
    for (let i = a; i < b; i++) document.querySelectorAll(`.w[data-k="${P.ay.keys[i]}"]`).forEach(e => e.classList.add('pl'));
    // إبقاء الآية الجارية ظاهرة فوق الشريط السفلي
    const first = document.querySelector('#view .w.pl');
    if (first && !audio.paused) {
      const r = first.getBoundingClientRect(), bottom = innerHeight - ($('#lens')?.offsetHeight || 0);
      if (r.top < 70 || r.bottom > bottom - 10) scrollBy({top: r.top - (bottom + 70) / 2 + r.height / 2, behavior: 'smooth'});
    }
  }
  // الكلمة التي يُظن أن القارئ عندها: بنسبة ما مضى من وقت الآية إلى عدد كلماتها
  function follow(ms) {
    if (!P.follow || S.view !== 'mushaf' || audio.paused || !P.c || !P.n || !P.t[P.n]) return;
    const [a, b] = range(P.n), [t0, t1] = P.t[P.n];
    const i = Math.min(b - 1, a + Math.floor((b - a) * Math.max(0, ms - t0) / Math.max(1, t1 - t0)));
    const k = P.ay.keys[i];
    if (document.querySelector(`#mushaf .w[data-k="${k}"]`)) return;
    const p = P.ay.page.get(k);
    if (!p) return;
    // صفحة آية الكلمة على العدّ الكوفي؛ فإن كانت معروضة فالكلمة في الصفحة التي بعدها (الآية ممتدة)
    const shownP = [...document.querySelectorAll('#mushaf .pg')].map(e => +e.dataset.p);
    const target = shownP.includes(p) ? Math.max(...shownP) + 1 : p;
    if (!shownP.includes(target) && target <= META.pages) { P.follow = false; go(target); setTimeout(() => { P.follow = true; }, 1500); }
  }
  audio.addEventListener('timeupdate', () => {
    if (!P.c || !P.t) return;
    const ms = audio.currentTime * 1000;
    let n = 0;
    for (let i = 1; i < P.t.length; i++) if (P.t[i] && P.t[i][0] <= ms) n = i; else if (P.t[i]) break;
    if (n !== P.n) paint(n);
    follow(ms);
  });
  audio.addEventListener('play', render);
  audio.addEventListener('pause', render);
  audio.addEventListener('ended', async () => {
    // إلى السورة التالية في المصحف نفسه
    const it = item(P.cur);
    let s = P.s + 1;
    while (s <= 114 && !hasSurah(it, s)) s++;
    if (s > 114) { paint(0); render(); return; }
    await prepare(s);
    seek(0);
    const ay = await ayatOf(s);
    if (S.view === 'mushaf' && ay?.a[0]) go(ay.a[0].p);
  });

  // ——— فهرس المصاحف المرتلة (#r) ———
  const IX = {q: '', timed: false};
  function card(it) {
    const badges = [it.timing ? '<span class="rb-t">تظليل الآيات</span>' : '',
      it.surahs ? `<span class="rb-p">${ar(it.surahs.length)} سورة</span>` : ''].join('');
    return `<div class="rcard${it.id === P.cur ? ' cur' : ''}"><div class="rc-n">${esc(it.reciter)}</div>
      <div class="rc-d">${esc([it.style, it.tariq].filter(Boolean).join(' · ') || 'مرتل')}</div>
      <div class="rc-b">${badges}</div>
      <button type="button" class="btn o rc-go" data-rec="${it.id}">استمع</button></div>`;
  }
  function renderIndex() {
    const el = $('#tilawat');
    document.title = 'المصاحف المرتلة — مكنز';
    if (!P.ok) { el.innerHTML = '<div class="loading">لم يُحمَّل فهرس المصاحف المرتلة.</div>'; return; }
    const q = IX.q.trim();
    const ok = it => (!IX.timed || it.timing) && (!q || it.reciter.includes(q) || it.name.includes(q));
    const items = P.items.filter(ok);
    let h = `<div class="ix"><h1>المصاحف المرتلة</h1>
      <p class="muted">${ar(P.items.length)} مصحفًا مرتلًا بالروايات من <a href="https://mp3quran.net/" target="_blank" rel="noopener">mp3quran</a>، تُشغَّل من خوادمه ولا تُنسخ. ما عليه «تظليل الآيات» تُظلَّل فيه الآية مع القراءة على عدّ روايته، ويُقلب المصحف معها.</p>
      <div class="ix-f"><input id="ixQ" type="search" placeholder="ابحث باسم القارئ" value="${esc(IX.q)}">
      <label><input type="checkbox" id="ixT"${IX.timed ? ' checked' : ''}> ما فيه تظليل الآيات فقط</label></div>`;
    const qurra = [...new Set(META.riwayat.map(r => r.qari))];
    for (const qari of qurra) {
      const rs = META.riwayat.filter(r => r.qari === qari);
      h += `<section class="ix-q"><h2>${esc(qari)}</h2>`;
      for (const r of rs) {
        const xs = items.filter(it => !it.jam && it.rid === r.id);
        const all = P.items.filter(it => !it.jam && it.rid === r.id).length;
        h += `<h3>رواية ${esc(r.rawi)} <small class="muted">${all ? ar(all) + ' مصحفًا' : ''}</small></h3>`;
        h += xs.length ? `<div class="rgrid">${xs.map(card).join('')}</div>`
          : `<div class="none">${all ? 'لا يطابق البحث شيئًا هنا.' : 'لا مصحف مرتلًا متاحًا لهذه الرواية بعد.'}</div>`;
      }
      h += '</section>';
    }
    const jam = items.filter(it => it.jam);
    h += `<section class="ix-q"><h2>مصاحف الجمع</h2><p class="muted">يُقرأ فيها بأكثر من رواية في التلاوة الواحدة، ولا تُظلَّل فيها الآيات بعد.</p>
      ${jam.length ? `<div class="rgrid">${jam.map(it => card({...it, style: [it.rawi ? `${it.rawi} عن ${it.qari}` : `رواة ${it.qari}`, it.style].filter(Boolean).join(' · ')})).join('')}</div>` : '<div class="none">لا شيء.</div>'}</section></div>`;
    el.innerHTML = h;
    const qi = $('#ixQ');
    qi.oninput = () => { IX.q = qi.value; const pos = qi.selectionStart; renderIndex(); const n = $('#ixQ'); n.focus(); n.setSelectionRange(pos, pos); };
    $('#ixT').onchange = e => { IX.timed = e.target.checked; renderIndex(); };
    el.querySelectorAll('[data-rec]').forEach(b => b.onclick = () => listen(+b.dataset.rec));
  }
  // يختار المصحف ويشغّله من أول السورة الأولى التي فيه، على المصحف
  async function listen(id) {
    const it = item(id);
    if (!it) return;
    audio.pause(); P.s = null;
    P.cur = id; localStorage.setItem('maknaz.rec', id);
    if (!shown().includes(it)) P.all = true;
    const s = it.surahs ? it.surahs[0] : 1;
    const ay = await ayatOf(s);
    location.hash = `#p/${ay?.a[0]?.p || 1}`;
    render();
    playKey(`${s}:1:1`);
  }

  async function init() {
    const d = await getJSON('data/recitations.json');
    if (!d || !d.items?.length) return;
    P.items = d.items.map(x => ({...x, rid: ridOf(x)}));
    P.ok = true;
    const saved = +localStorage.getItem('maknaz.rec');
    if (saved && item(saved)) P.cur = saved;
    render();
    if (S.view === 'tilawat') renderIndex();
  }
  return {init, render, renderIndex, paint: () => paint(), playKey, has: () => P.ok && !!P.cur};
})();
