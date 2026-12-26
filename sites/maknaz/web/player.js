'use strict';
// مكنز: المصاحف المرتلة. مشغّل أسفل المصحف يتبع عدسة الرواية: يعرض مصاحف الروايات المختارة،
// ويظلّل الآية التي يقرؤها القارئ على عدّ روايته، ويقلب الصفحة معه.
// الفهرس data/recitations.json يولّده scripts/fetch_recitations.py من mp3quran، والصوت يُشغَّل من خوادمه.
// ترتيب الآية في المصحف على العدّ الكوفي (١–٦٢٣٦) وعكسه، لمتابعة الختمات (هنا وفي tahdir.js)
const AY_ALL = 6236;
const ayIdx = (s, a) => { let n = 0; for (let i = 0; i < s - 1; i++) n += META.surahs[i].ayat; return n + a; };
const ayAt = i => { i = Math.max(1, Math.min(AY_ALL, i)); let s = 1; while (i > META.surahs[s - 1].ayat) { i -= META.surahs[s - 1].ayat; s++; } return [s, i]; };
const ymd = (t = new Date()) => `${t.getFullYear()}-${String(t.getMonth() + 1).padStart(2, '0')}-${String(t.getDate()).padStart(2, '0')}`;
const Player = (() => {
  const P = {items: [], all: false, cur: null, s: null, t: null, c: null, ay: null, n: 0, follow: true, ok: false,
    opt: false, rep: 1, left: 0, to: null, loop: false, rate: 1, from: null, lk: null};
  const audio = new Audio();
  audio.preload = 'none';
  const ICON = {play: '<svg viewBox="0 0 16 16" width="16" height="16" aria-hidden="true"><path d="M12 8 4 3v10z" fill="currentColor" transform="matrix(-1 0 0 1 16 0)"/></svg>',
    pause: '<svg viewBox="0 0 16 16" width="16" height="16" aria-hidden="true"><path d="M4 3h3v10H4zM9 3h3v10H9z" fill="currentColor"/></svg>'};
  const sss = s => String(s).padStart(3, '0');
  const COUNT = {madani: 2, makki: 3, basri: 5, shami: 4, kufi: 6};
  const countOf = it => it.qari === 'أبو جعفر' ? 1 : COUNT[MISR[it.qari] || 'kufi'];
  const ridOf = it => it.rawi && META.riwayat.find(r => r.qari === it.qari && r.rawi === it.rawi)?.id;
  const item = id => P.items.find(x => x.id === id);
  const hasSurah = (it, s) => !it.surahs || it.surahs.includes(s);
  const rwOf = r => `${r.rawi} عن ${({'أبو عمرو': 'أبي عمرو', 'أبو جعفر': 'أبي جعفر'})[r.qari] || r.qari}`;
  // الاسم في القوائم: القارئ · الرواية · ما يميّز المصحف (يولّده scripts/fetch_recitations.py)
  const label = it => it.label || it.reciter;
  const named = it => [it.reciter, it.note].filter(Boolean).join(' · ');  // حيث الرواية مذكورة بجانبه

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
      const g = it.jam ? 'مصاحف الجمع' : it.rawi ? rwOf(it) : it.qari;
      if (!groups.has(g)) groups.set(g, []);
      groups.get(g).push(it);
    }
    const opts = [...groups].map(([g, xs]) => `<optgroup label="${esc(g)}">${xs.map(it =>
      `<option value="${it.id}"${it.id === P.cur ? ' selected' : ''}>${esc(label(it))}${it.timing ? '' : ' · بلا تظليل'}</option>`).join('')}</optgroup>`).join('');
    const playing = !audio.paused;
    el.innerHTML = `<div class="pl-in">
      <button type="button" class="pl-b" id="plPrev" title="الآية السابقة" aria-label="الآية السابقة">›</button>
      <button type="button" class="pl-b main" id="plPlay" title="${playing ? 'إيقاف' : 'استمع'}" aria-label="${playing ? 'إيقاف' : 'استمع'}">${playing ? ICON.pause : ICON.play}</button>
      <button type="button" class="pl-b" id="plNext" title="الآية التالية" aria-label="الآية التالية">‹</button>
      ${list.length ? `<select id="plRec" aria-label="المصحف المرتل">${opts}</select>`
        : `<span class="pl-st">لا مصحف مرتلًا لمن اخترت بعد.</span>`}
      ${!playing && LK.all().length ? `<button type="button" class="pl-o pl-lk" id="plLk" title="${esc(LK.title(LK.all()[0]))}">أكمل ختمة الاستماع</button>` : ''}
      <label class="pl-all"><input type="checkbox" id="plAll"${P.all ? ' checked' : ''}> كل الروايات</label>
      <button type="button" class="pl-o${P.opt ? ' on' : ''}" id="plOpt" aria-expanded="${P.opt}">خيارات التشغيل</button>
      <span class="pl-st" id="plSt">${esc(status())}</span></div>
      <div class="pl-opt" id="plOptBox"${P.opt ? '' : ' hidden'}>
        <label class="pl-f">من سورة<select id="plFs">${META.surahs.map(x => `<option value="${x.n}"${x.n === (P.from ? +P.from.split(':')[0] : P.s || 1) ? ' selected' : ''}>${ar(x.n)}. ${esc(x.name)}</option>`).join('')}</select></label>
        <label class="pl-f">الآية<input id="plFa" type="number" min="1" value="${P.from ? +P.from.split(':')[1] : 1}" inputmode="numeric"></label>
        <button type="button" class="pl-go" id="plGo">ابدأ من هنا</button>
        <label class="pl-f">إلى سورة<select id="plTs"><option value="">آخر المصحف</option>${META.surahs.map(x => `<option value="${x.n}"${P.to && x.n === P.to.s ? ' selected' : ''}>${ar(x.n)}. ${esc(x.name)}</option>`).join('')}</select></label>
        <label class="pl-f">الآية<input id="plTa" type="number" min="1" value="${P.to ? P.to.a : ''}" inputmode="numeric"></label>
        <label class="pl-f">تكرار كل آية<select id="plRep">${[1, 2, 3, 5, 7, 10].map(n => `<option value="${n}"${n === P.rep ? ' selected' : ''}>${n === 1 ? 'بلا تكرار' : ar(n) + ' مرات'}</option>`).join('')}</select></label>
        <label class="pl-c"><input type="checkbox" id="plLoop"${P.loop ? ' checked' : ''}> إعادة المقطع</label>
        <label class="pl-f">السرعة<select id="plRate">${[0.75, 1, 1.25, 1.5].map(r => `<option value="${r}"${r === P.rate ? ' selected' : ''}>${r === 1 ? 'عادية' : ar(r) + '×'}</option>`).join('')}</select></label>
        <span class="pl-note">أرقام الآي هنا على العدّ الكوفي، ويمكن أيضًا الضغط على رقم أي آية في المصحف أو على كلمة ثم «استمع من هنا».</span>
      </div>`;
    $('#plPlay').onclick = () => playing ? audio.pause() : start();
    $('#plPrev').onclick = () => step(-1);
    $('#plNext').onclick = () => step(1);
    if ($('#plLk')) $('#plLk').onclick = () => resume(LK.all()[0].id);
    $('#plAll').onchange = e => { P.all = e.target.checked; render(); };
    $('#plOpt').onclick = () => { P.opt = !P.opt; render(); };
    const setTo = () => { const ts = +$('#plTs').value, ta = +$('#plTa').value;
      P.to = ts ? {s: ts, a: Math.min(ta || META.surahs[ts - 1].ayat, META.surahs[ts - 1].ayat)} : null; };
    $('#plTs').onchange = setTo; $('#plTa').onchange = setTo;
    $('#plRep').onchange = e => { P.rep = +e.target.value; P.left = P.rep - 1; };
    $('#plLoop').onchange = e => { P.loop = e.target.checked; };
    $('#plRate').onchange = e => { P.rate = +e.target.value; audio.playbackRate = P.rate; wa.playbackRate = P.rate; };
    $('#plGo').onclick = () => {
      const fs = +$('#plFs').value, fa = Math.min(Math.max(1, +$('#plFa').value || 1), META.surahs[fs - 1].ayat);
      setTo(); P.lk = null; P.from = `${fs}:${fa}:1`; goAyah(fs, fa); playKey(P.from);
    };
    const sel = $('#plRec');
    if (sel) sel.onchange = () => {
      const was = !audio.paused, at = P.s && P.n ? keyAt(P.n) : null;
      P.cur = +sel.value; P.lk = null; localStorage.setItem('maknaz.rec', P.cur);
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
    // الفاتحة عند بعض قراء حفص: العنصر 0 للبسملة (وهي الآية الأولى في الكوفي) والبقية من الثانية، فتُزاح
    if (t && s === 1 && t.length === 7) t = [null, ...t];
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
    P.follow = true; P.left = P.rep - 1; audio.playbackRate = P.rate;
    if (!P.from || +P.from.split(':')[0] !== s) P.from = k;
    if (!P.c) { P.n = 0; seek(0); render(); return; }
    const n = Math.max(1, ayahOfKey(k));
    seek(n === 1 || !P.t[n] ? 0 : P.t[n][0] / 1000);
    paint(n); render();
  }
  async function goAyah(s, a) {
    if (S.view !== 'mushaf') return;
    const ay = await ayatOf(s), x = ay?.a.find(v => v.n === a);
    if (x) go(x.p);
  }
  function start() {
    if (P.s && audio.getAttribute('src') && audio.currentTime > 0) { audio.play().catch(fail); render(); return; }
    P.from = null;
    // من الكلمة المختارة، وإلا من أول ما يظهر من الصفحة
    const k = S.sel || document.querySelector(S.view === 'ayah' ? '#ayah .atext .w[data-k]' : '#mushaf .w[data-k]')?.dataset.k;
    if (k) { P.lk = null; playKey(k); }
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
    if (P.lk && P.c && P.n && !audio.paused) LK.at(P.lk, keyAt(P.n));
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
    if (n !== P.n) {
      const prev = P.n;
      // تكرار الآية: يعود إلى أولها حتى يتم العدد
      if (prev >= 1 && n === prev + 1 && P.left > 0 && P.t[prev]) { P.left--; audio.currentTime = P.t[prev][0] / 1000; return; }
      P.left = P.rep - 1;
      // نهاية المقطع: الآية بعد «إلى»
      if (P.to && P.to.s === P.s && n >= 1 && pastTo(n)) { endRange(); return; }
      paint(n);
    }
    follow(ms);
  });
  // هل بلغت الآية n (على عدّ القارئ) ما بعد آية النهاية (بالكوفي)
  function pastTo(n) {
    const i = P.ay.keys.indexOf(`${P.to.s}:${P.to.a}:1`);
    if (i < 0) return false;
    const endN = ayahOfKey(P.ay.keys[i]);   // الآية التي تبدأ فيها آية النهاية
    // آخر كلمات آية النهاية الكوفية
    let j = i; while (j + 1 < P.ay.keys.length && P.ay.keys[j + 1].split(':')[1] === String(P.to.a)) j++;
    return n > ayahOfKey(P.ay.keys[j]) && n > endN;
  }
  function endRange() {
    if (P.loop && P.from) { playKey(P.from); return; }
    audio.pause(); paint(0); toast('تمّ المقطع');
  }
  audio.addEventListener('play', render);
  audio.addEventListener('pause', render);
  audio.addEventListener('ended', async () => {
    // إلى السورة التالية في المصحف نفسه
    const it = item(P.cur);
    if (P.to && P.to.s <= P.s) { endRange(); return; }
    let s = P.s + 1;
    while (s <= 114 && !hasSurah(it, s)) s++;
    if (s > 114) { if (P.lk) LK.finish(P.lk); paint(0); render(); return; }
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
      <div class="rc-d">${esc([it.rw, it.note].filter(Boolean).join(' · ') || 'مرتل')}</div>
      <div class="rc-b">${badges}</div>
      <div class="lkb"><button type="button" class="btn o rc-go" data-rec="${it.id}">استمع</button>
      <button type="button" class="lnk" data-lkn="${it.id}" title="يُحفظ هذا المصحف ويُتابع من حيث توقفت">اختم به استماعًا</button></div></div>`;
  }
  function bindLk(el, again) {
    el.querySelectorAll('[data-lkn]').forEach(b => b.onclick = () => resume(LK.add(+b.dataset.lkn)));
    el.querySelectorAll('[data-lk]').forEach(b => b.onclick = () => resume(b.dataset.lk));
    el.querySelectorAll('[data-lk0]').forEach(b => b.onclick = () => { LK.set(b.dataset.lk0, y => { y.pos = '1:1'; }); resume(b.dataset.lk0); });
    el.querySelectorAll('[data-lkx]').forEach(b => b.onclick = () => {
      if (!confirm('أتحذف ختمة الاستماع هذه؟')) return;
      LK.save(LK.raw().filter(x => x.id !== b.dataset.lkx)); again();
    });
  }
  // «ختمات الاستماع» في أعلى المصاحف المرتلة: ابدأ ختمتك بمصحف تختاره، ثم ختماتك بموضعها وملاحظاتها.
  // الرابط القديم #r/k يفتح المصاحف المرتلة عند هذه الخانة.
  function khatmaBlock() {
    const groups = new Map();
    for (const it of P.items) {
      const g = it.jam ? 'مصاحف الجمع' : it.rawi ? rwOf(it) : it.qari;
      if (!groups.has(g)) groups.set(g, []);
      groups.get(g).push(it);
    }
    const opts = [...groups].map(([g, xs]) => `<optgroup label="${esc(g)}">${xs.map(it => `<option value="${it.id}">${esc(label(it))}</option>`).join('')}</optgroup>`).join('');
    return `<section class="lk-hero" id="khatamat"><h2>ختمات الاستماع</h2>
      <p>اختر مصحفًا مرتلًا تختم به القرآن استماعًا. يبدأ من أوله، ثم يبدأ كل مرة من حيث توقفت. وإن استمعت في مكان آخر فعدّل موضعك، وأضف ملاحظاتك.</p>
      <div class="ix-f"><select id="lkNew" aria-label="المصحف">${opts}</select><button type="button" class="btn" id="lkGo">ابدأ ختمتك</button></div>
      ${samaHTML() || '<div class="none">لا ختمة استماع بعد.</div>'}</section>`;
  }
  function bindKhatma(el, again) {
    const cur = $('#lkNew'); if (cur && P.cur) cur.value = P.cur;
    if (cur) $('#lkGo').onclick = () => resume(LK.add(+cur.value));
    bindLk(el, again);
    // تعديل الموضع: سورة وآية، ويُحفظ فورًا
    el.querySelectorAll('[data-lkpos]').forEach(f => {
      const id = f.dataset.lkpos, ss = f.querySelector('select'), an = f.querySelector('input');
      const fix = () => { const n = META.surahs[+ss.value - 1].ayat; an.max = n; if (+an.value > n) an.value = n; };
      ss.onchange = fix;
      f.onsubmit = e => {
        e.preventDefault(); fix();
        LK.set(id, y => { y.pos = `${+ss.value}:${Math.max(1, +an.value || 1)}`; y.at = Date.now(); });
        toast('حُفظ موضعك في الختمة.'); again();
      };
    });
    el.querySelectorAll('[data-lknote]').forEach(t => t.onchange = () => LK.set(t.dataset.lknote, y => { y.note = t.value.trim(); }));
  }
  function renderIndex() {
    const el = $('#tilawat');
    document.title = 'المصاحف المرتلة — مكنز';
    if (!P.ok) { el.innerHTML = '<div class="loading">لم يُحمَّل فهرس المصاحف المرتلة.</div>'; return; }
    const q = IX.q.trim();
    const ok = it => (!IX.timed || it.timing) && (!q || it.reciter.includes(q) || it.name.includes(q));
    const items = P.items.filter(ok);
    let h = `<div class="ix"><h1>المصاحف المرتلة</h1>${khatmaBlock()}<h2 class="ix-all">المصاحف</h2>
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
      ${jam.length ? `<div class="rgrid">${jam.map(it => card({...it, rw: it.rawi ? rwOf(it) : `رواة ${it.qari}`})).join('')}</div>` : '<div class="none">لا شيء.</div>'}</section></div>`;
    el.innerHTML = h;
    const qi = $('#ixQ');
    qi.oninput = () => { IX.q = qi.value; const pos = qi.selectionStart; renderIndex(); const n = $('#ixQ'); n.focus(); n.setSelectionRange(pos, pos); };
    $('#ixT').onchange = e => { IX.timed = e.target.checked; renderIndex(); };
    el.querySelectorAll('[data-rec]').forEach(b => b.onclick = () => listen(+b.dataset.rec));
    bindKhatma(el, renderIndex);
    if (/^#r\/k/.test(location.hash)) $('#khatamat')?.scrollIntoView();
  }
  // ——— ختمة الاستماع: مصحف مرتل واحد يُختم به القرآن استماعًا، ويُحفظ موضع التوقف (maknaz.sama) ———
  // {id، rec: رقم المصحف، start: تاريخ البدء، pos: «سورة:آية» على الكوفي حيث توقف، at: وقت آخر استماع، n: الختمات التامة}
  const LK = {
    all: () => { try { return (JSON.parse(localStorage.getItem('maknaz.sama')) || []).filter(x => item(x.rec)).sort((a, b) => b.at - a.at); } catch (e) { return []; } },
    raw: () => { try { return JSON.parse(localStorage.getItem('maknaz.sama')) || []; } catch (e) { return []; } },
    save: L => localStorage.setItem('maknaz.sama', JSON.stringify(L)),
    get: id => LK.raw().find(x => x.id === id),
    set(id, f) { const L = LK.raw(), x = L.find(y => y.id === id); if (x) { f(x); LK.save(L); } },
    title: x => { const it = item(x.rec); return it ? label(it) : ''; },
    at(id, k) {
      const [s, a] = k.split(':').map(Number), x = LK.get(id);
      if (!x || x.pos === `${s}:${a}`) return;
      LK.set(id, y => { y.pos = `${s}:${a}`; y.at = Date.now(); });
    },
    finish(id) { LK.set(id, y => { y.n = (y.n || 0) + 1; y.pos = '1:1'; y.at = Date.now(); }); toast('ختمت القرآن استماعًا، تقبّل الله.'); },
    add(rec) {
      const L = LK.raw(), old = L.find(x => x.rec === rec);
      if (old) return old.id;
      const id = Math.random().toString(36).slice(2, 9);
      L.push({id, rec, start: ymd(), pos: '1:1', at: Date.now(), n: 0}); LK.save(L); return id;
    },
  };
  async function resume(id) {
    const x = LK.get(id), it = x && item(x.rec);
    if (!it) return;
    let [s, a] = x.pos.split(':').map(Number);
    if (!hasSurah(it, s)) { s = (it.surahs || []).find(n => n > s) || (it.surahs || [1])[0]; a = 1; }
    audio.pause(); P.s = null; P.to = null; P.from = null;
    P.cur = it.id; localStorage.setItem('maknaz.rec', it.id);
    if (!shown().includes(it)) P.all = true;
    const ay = await ayatOf(s), v = ay?.a.find(y => y.n === a) || ay?.a[0];
    location.hash = `#p/${v?.p || 1}`;
    LK.set(id, y => { y.at = Date.now(); });
    P.lk = id;
    render();
    await playKey(`${s}:${v?.n || 1}:1`);
  }
  function samaHTML() {
    const L = LK.all();
    if (!L.length) return '';
    const sopts = sel => META.surahs.map(x => `<option value="${x.n}"${x.n === sel ? ' selected' : ''}>${ar(x.n)} ${esc(x.name)}</option>`).join('');
    return `<div class="lkgrid">${L.map(x => {
        const [s, a] = x.pos.split(':').map(Number), pct = (ayIdx(s, a) - 1) / AY_ALL * 100;
        return `<div class="lkc"><div class="rc-n">${esc(LK.title(x))}</div>
          <div class="tbar"><i style="width:${pct.toFixed(1)}%"></i></div>
          <div class="rc-d">${ar(Math.round(pct))}٪ · وقفت عند سورة ${esc(surahName(s))}، الآية ${ar(a)}${x.n ? ` · ختمات تامة: ${ar(x.n)}` : ''}</div>
          <div class="rc-d muted">بدأتها ${esc(new Date(x.start).toLocaleDateString('ar'))}، وآخر استماع ${esc(new Date(x.at).toLocaleDateString('ar'))}</div>
          <div class="lkb"><button type="button" class="btn rc-go" data-lk="${x.id}">أكمل</button>
          <button type="button" class="lnk" data-lk0="${x.id}">من أول المصحف</button>
          <button type="button" class="lnk" data-lkx="${x.id}">احذفها</button></div>
          <details class="lk-edit"><summary>عدّل موضعك</summary>
            <form data-lkpos="${x.id}" class="lk-pos"><select aria-label="السورة">${sopts(s)}</select>
            <label>الآية <input type="number" min="1" max="${META.surahs[s - 1].ayat}" value="${a}" inputmode="numeric"></label>
            <button type="submit" class="btn o">احفظ</button></form></details>
          <details class="lk-edit"${x.note ? ' open' : ''}><summary>ملاحظاتي</summary>
            <textarea data-lknote="${x.id}" rows="3" placeholder="اكتب ملاحظتك على هذه الختمة">${esc(x.note || '')}</textarea></details></div>`;
      }).join('')}</div>`;
  }

  // يختار المصحف ويشغّله من أول السورة الأولى التي فيه، على المصحف
  async function listen(id) {
    const it = item(id);
    if (!it) return;
    audio.pause(); P.s = null; P.lk = null;
    P.cur = id; localStorage.setItem('maknaz.rec', id);
    if (!shown().includes(it)) P.all = true;
    const s = it.surahs ? it.surahs[0] : 1;
    const ay = await ayatOf(s);
    location.hash = `#p/${ay?.a[0]?.p || 1}`;
    render();
    playKey(`${s}:1:1`);
  }

  // ——— صوت الكلمة في لوحة الكلمة: مقطع الكلمة نفسها بكل رواية (توقيت بالمحاذاة الآلية، تجربة) ———
  const wa = new Audio(); wa.preload = 'none';
  let waEnd = null, waDone = null;
  const waStop = () => { wa.pause(); waEnd = null; const d = waDone; waDone = null; if (d) d(); };
  wa.addEventListener('timeupdate', () => { if (waEnd !== null && wa.currentTime >= waEnd) waStop(); });
  wa.addEventListener('ended', waStop);
  async function wordAudio(k, el) {
    const s = +k.split(':')[0];
    const d = await getJSON(`data/word_timings/${sss(s)}.json`);
    const rows = d ? Object.entries(d).filter(([, x]) => x.words[k]) : [];
    if (!rows.length || !el.isConnected) return;
    const rid = x => META.riwayat.find(r => r.qari === x.qari && r.rawi === x.rawi)?.id;
    // رواية واحدة في كل سطر، ومعها كل الشيوخ الذين وُقّتت تلاوتهم لها؛ والمختار: ما اختاره القارئ لهذه الرواية،
    // ثم شيخ المصحف المختار في المشغّل، ثم الحصري، ثم الأول
    const groups = new Map();
    for (const [id, x] of rows) { const g = `${x.qari}|${x.rawi}`; if (!groups.has(g)) groups.set(g, []); groups.get(g).push([id, x]); }
    const list = [...groups.values()].sort((a, b) => (rid(a[0][1]) || 99) - (rid(b[0][1]) || 99));
    const curRec = item(P.cur)?.reciter;
    const pick = g => {
      const x0 = g[0][1], saved = localStorage.getItem(`maknaz.wa.${x0.qari}|${x0.rawi}`);
      return (g.find(([id]) => id === saved) || g.find(([, x]) => curRec && x.reciter === curRec)
        || g.find(([, x]) => x.reciter.includes('الحصري')) || g[0])[0];
    };
    const play = '<svg viewBox="0 0 16 16" width="12" height="12" aria-hidden="true"><path d="M12 8 4 3v10z" fill="currentColor" transform="matrix(-1 0 0 1 16 0)"/></svg>';
    el.innerHTML = `<div class="lay"><h3>الصوت</h3><div class="wau">${list.map(g => {
      const x0 = g[0][1], sel = pick(g), key = `${x0.qari}|${x0.rawi}`;
      const opts = g.slice().sort((a, b) => a[1].reciter.localeCompare(b[1].reciter, 'ar'))
        .map(([id, x]) => `<option value="${id}"${id === sel ? ' selected' : ''}>${esc(item(+id) ? named(item(+id)) : x.reciter)}</option>`).join('');
      return `<div class="wa-r"><button type="button" class="btn o wa-b" data-wg="${esc(key)}">${play} ${esc(x0.rawi)}</button>${g.length > 1
        ? `<select class="wa-s" data-ws="${esc(key)}" aria-label="الشيخ في رواية ${esc(x0.rawi)}">${opts}</select>` : `<small class="muted">${esc(x0.reciter)}</small>`}</div>`;
    }).join('')}</div>
      <div class="src">مقطع الكلمة من مصاحف mp3quran المرتلة، وحدوده بالمحاذاة الآلية، فقد يزيد أو ينقص قليلًا. اختر الشيخ لكل رواية، ويُحفظ اختيارك. تجربة على سورة الفاتحة.</div></div>`;
    const idOf = key => { const s2 = el.querySelector(`[data-ws="${CSS.escape(key)}"]`); return s2 ? s2.value : groups.get(key)[0][0]; };
    el.querySelectorAll('[data-ws]').forEach(s2 => s2.onchange = () => {
      localStorage.setItem(`maknaz.wa.${s2.dataset.ws}`, s2.value);
      el.querySelector(`[data-wg="${CSS.escape(s2.dataset.ws)}"]`)?.click();
    });
    el.querySelectorAll('[data-wg]').forEach(b => b.onclick = () => {
      const x = d[idOf(b.dataset.wg)], [t0, t1] = x.words[k];
      clip(`${x.server}${sss(s)}.mp3`, t0 - 40, t1 + 60);
    });
  }

  // ——— المقارنة: الآية نفسها بالروايات، متتابعة أو واحدة واحدة (صفحة الآية) ———
  function clip(src, t0, t1) {
    return new Promise(res => {
      audio.pause();
      if (wa.getAttribute('src') !== src) wa.src = src;
      wa.playbackRate = P.rate;
      waEnd = t1 / 1000; waDone = res;
      const go = () => { wa.currentTime = Math.max(0, t0) / 1000; wa.play().catch(() => { toast('تعذّر التشغيل'); res(); }); };
      if (wa.readyState >= 1 && wa.getAttribute('src') === src) go(); else { wa.addEventListener('loadedmetadata', go, {once: true}); wa.load(); }
    });
  }
  // حدود الآية الكوفية (s:a) في توقيت المصحف it: من آية أول كلمة فيها إلى آية آخر كلمة على عدّ القارئ
  async function ayahSpan(it, s, a) {
    const ay = await loadSurah(s), t = await loadTiming(it, s), c = pickCount(it, t, ay.starts);
    if (!c) return null;
    const st = ay.starts[c], ks = ay.keys.map((k, i) => [k, i]).filter(([k]) => k.split(':')[1] === String(a));
    if (!ks.length) return null;
    const nOf = i => { let n = 0; while (n < st.length && st[n] <= i) n++; return n; };
    const n0 = nOf(ks[0][1]), n1 = nOf(ks[ks.length - 1][1]);
    if (!t[n0] || !t[n1]) return null;
    return [n0 ? t[n0][0] : 0, t[n1][1]];
  }
  // نوعان: «بين الروايات» (مصحف واحد لكل رواية) و«بين القراء» (قرّاء الرواية الواحدة)، يُحفظ آخرهما (maknaz.cmp)
  async function compare(s, a, el) {
    if (!P.ok || !el) return;
    const timed = P.items.filter(it => !it.jam && it.timing && it.rid && hasSurah(it, s));
    // مصحف واحد لكل رواية فيها توقيت: المصحف المختار إن كان منها، وإلا الأول
    const by = new Map();
    for (const it of timed) {
      const cur = by.get(it.rid);
      if (!cur || (it.id === P.cur) || (cur.reciter !== item(P.cur)?.reciter && it.reciter === item(P.cur)?.reciter)) by.set(it.rid, it);
    }
    const list = META.riwayat.filter(r => by.has(r.id)).map(r => ({r, it: by.get(r.id)}));
    if (!list.length) { el.innerHTML = '<div class="none">لا تلاوات بتوقيت للآيات في هذه السورة بعد.</div>'; return; }
    const mine = new Set(RIDS());
    // الروايات التي لها أكثر من قارئ بتوقيت في هذه السورة
    const many = META.riwayat.filter(r => timed.filter(it => it.rid === r.id).length > 1);
    let mode = localStorage.getItem('maknaz.cmp') === 'q' && many.length ? 'q' : 'r';
    let rq = [item(P.cur)?.rid, ...RIDS()].find(id => many.some(r => r.id === id)) || many.find(r => r.rawi === 'حفص')?.id || many[0]?.id;
    let run = 0;
    const one = async (it, my) => {
      const sp = await ayahSpan(it, s, a);
      if (my !== run) return;
      el.querySelectorAll('.cmp-r').forEach(e => e.classList.toggle('on', e.dataset.it === String(it.id)));
      if (!sp) { toast('لم يطابق التوقيت عدّ الآي'); return; }
      await clip(`${it.server}${sss(s)}.mp3`, sp[0], sp[1]);
    };
    const row = (it, name, sub, on) => `<div class="cmp-r" data-it="${it.id}"><label><input type="checkbox" data-ci="${it.id}"${on ? ' checked' : ''}> ${esc(name)}</label>
        <span class="muted">${esc(sub)}</span><button type="button" class="btn o" data-c1="${it.id}">استمع</button></div>`;
    function draw() {
      run++;
      const rows = mode === 'r'
        ? list.map(({r, it}) => row(it, rwOf(r), named(it), mine.has(r.id) || (!mine.size && list.length <= 3))).join('')
        : timed.filter(it => it.rid === rq).map((it, i) => row(it, it.reciter, it.note || '', i < 3)).join('');
      el.innerHTML = `<div class="cmp-m" role="tablist"><button type="button" class="chip" data-cm="r" aria-pressed="${mode === 'r'}">بين الروايات</button>` +
        (many.length ? `<button type="button" class="chip" data-cm="q" aria-pressed="${mode === 'q'}">بين القراء</button>` : '') +
        (mode === 'q' ? `<select id="cmpR" aria-label="الرواية">${many.map(r => `<option value="${r.id}"${r.id === rq ? ' selected' : ''}>${esc(rwOf(r))}</option>`).join('')}</select>` : '') + '</div>' +
        `<p class="muted">${mode === 'r' ? 'اختر الروايات ثم «استمع متتابعًا»، أو استمع لكل رواية وحدها. المختار في العدسة مؤشَّر عليه.'
          : 'الآية نفسها بأصوات قرّاء الرواية الواحدة: اختر القراء ثم «استمع متتابعًا»، أو استمع لكل قارئ وحده.'}</p>
        <div class="cmp">${rows}</div>
        <div class="acts"><button type="button" class="btn" id="cmpGo">استمع متتابعًا</button><button type="button" class="btn o" id="cmpStop">إيقاف</button></div>`;
      el.querySelectorAll('[data-cm]').forEach(b => b.onclick = () => { mode = b.dataset.cm; localStorage.setItem('maknaz.cmp', mode); stop(); draw(); });
      const sel = el.querySelector('#cmpR'); if (sel) sel.onchange = () => { rq = +sel.value; stop(); draw(); };
      el.querySelectorAll('[data-c1]').forEach(b => b.onclick = () => one(item(+b.dataset.c1), ++run));
      $('#cmpStop').onclick = stop;
      $('#cmpGo').onclick = async () => {
        const my = ++run;
        for (const c of el.querySelectorAll('[data-ci]:checked')) { if (my !== run) return; await one(item(+c.dataset.ci), my); }
        el.querySelectorAll('.cmp-r.on').forEach(e => e.classList.remove('on'));
      };
    }
    function stop() { run++; wa.pause(); waEnd = null; el.querySelectorAll('.cmp-r.on').forEach(e => e.classList.remove('on')); }
    draw();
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
  // للمشغّل الثابت في مثابة (public/player-shell.js): عنوان التلاوة الجارية وأزرار الآية في شريطه
  window.MSH_CTL = {info: () => ({t: item(P.cur) ? label(item(P.cur)) : 'المصحف المرتل', s: status()}), step};
  return {init, render, renderIndex, wordAudio, compare, paint: () => paint(), playKey: k => { P.lk = null; return playKey(k); }, has: () => P.ok && !!P.cur};
})();
