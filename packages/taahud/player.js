// تعاهد: الاستماع والمصحف المعلم لورد اليوم.
// المصاحف المرتلة من فهرس مكنز (/مكنز/data/recitations.json، يولّده sites/maknaz/scripts/fetch_recitations.py من mp3quran)،
// والصوت يُشغَّل من خوادم mp3quran، وتوقيت الآيات من واجهته (ayat_timing). نقتصر على رواية حفص بتوقيت، فعدّها الكوفي هو عدّ المصحف.
// الاستماع: يقرأ القارئ الورد آيةً آية، بتكرار الآية والورد.
// المصحف المعلم: يقرأ القارئ الآية ثم يسكت بقدر طولها (أو أكثر) ليرددها الطالب، ويكرر ذلك.
const AR = '٠١٢٣٤٥٦٧٨٩';
const ar = (n) => String(n).replace(/\d/g, (d) => AR[+d]);
const esc = (s) => String(s ?? '').replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));
const sss = (s) => String(s).padStart(3, '0');
const load = (k, d) => { try { return JSON.parse(localStorage.getItem(k)) ?? d; } catch { return d; } };
const save = (k, v) => localStorage.setItem(k, JSON.stringify(v));

export function createPlayer(box, { base, names, onAyah }) {
  const audio = new Audio();
  audio.preload = 'auto';
  const cfg = { rec: 0, mode: 'listen', each: 1, all: 1, speed: 1, gap: 1, ...load('taahud.play', {}) };
  const P = { list: [], label: '', i: 0, rep: 1, round: 1, playing: false, phase: '', timing: new Map(), recs: null, tick: 0, gapT: 0 };

  async function recs() {
    if (P.recs) return P.recs;
    try {
      const d = await (await fetch(`${base}مكنز/data/recitations.json`)).json();
      P.recs = (d.items || []).filter((x) => x.rawi === 'حفص' && x.timing && !x.jam);
    } catch { P.recs = []; }
    // المفضّل أولًا: الحصري مرتلًا إن وُجد
    if (!cfg.rec && P.recs.length) cfg.rec = (P.recs.find((x) => /الحصري/.test(x.reciter) && /مرتل/.test(x.style || x.name)) || P.recs[0]).id;
    return P.recs;
  }
  const rec = () => (P.recs || []).find((x) => x.id === cfg.rec);
  async function timing(it, s) {
    const k = `${it.id}:${s}`;
    if (!P.timing.has(k)) P.timing.set(k, fetch(`https://www.mp3quran.net/api/v3/ayat_timing?surah=${s}&read=${it.id}`)
      .then((r) => (r.ok ? r.json() : null)).then((rows) => {
        if (!rows || !rows.length) return null;
        const a = []; for (const x of rows) a[x.ayah] = [x.start_time, x.end_time];
        return a;
      }).catch(() => null));
    return P.timing.get(k);
  }
  const has = (it, s) => !it.surahs || it.surahs.includes(s);

  // ——— التشغيل ———
  const stop = (msg) => {
    P.playing = false; P.phase = ''; audio.pause(); clearTimeout(P.gapT); cancelAnimationFrame(P.tick);
    onAyah(null); draw(msg);
  };
  async function playAyah() {
    const it = rec(), x = P.list[P.i];
    if (!it || !x) return stop();
    if (!has(it, x[0])) return stop(`هذا القارئ ليس له سورة ${names[x[0]]}. اختر قارئًا آخر.`);
    const t = await timing(it, x[0]);
    if (!P.playing) return;
    if (!t || !t[x[1]]) return stop('تعذّر جلب توقيت الآيات لهذا القارئ. جرّب قارئًا آخر أو تحقق من الاتصال.');
    const [a, b] = t[x[1]];
    const src = `${it.server}${sss(x[0])}.mp3`;
    if (audio.src !== src) { audio.src = src; await new Promise((r) => audio.addEventListener('loadedmetadata', r, { once: true })); }
    if (!P.playing) return;
    audio.playbackRate = cfg.speed;
    audio.currentTime = a / 1000;
    P.phase = 'read'; onAyah(x); draw();
    try { await audio.play(); } catch { return stop('اضغط تشغيل مرة أخرى للسماح بالصوت.'); }
    const end = b / 1000;
    const watch = () => {
      if (!P.playing) return;
      if (audio.currentTime >= end - 0.03 || audio.ended) { audio.pause(); return after((b - a) / cfg.speed); }
      P.tick = requestAnimationFrame(watch);
    };
    watch();
  }
  // بعد قراءة الآية: سكتة الترديد في المصحف المعلم، ثم تكرار الآية أو التالية أو إعادة الورد
  function after(ms) {
    const next = () => {
      if (!P.playing) return;
      if (P.rep < cfg.each) { P.rep++; return playAyah(); }
      P.rep = 1;
      if (P.i < P.list.length - 1) { P.i++; return playAyah(); }
      if (cfg.all === 0 || P.round < cfg.all) { P.round++; P.i = 0; return playAyah(); }
      stop('انتهى الورد، بارك الله فيك.');
    };
    if (cfg.mode === 'teach') { P.phase = 'gap'; draw(); P.gapT = setTimeout(next, ms * cfg.gap + 400); }
    else next();
  }

  // ——— الواجهة ———
  const seg = (f, opts) => `<span class="tp-seg" data-f="${f}">${opts.map(([v, t]) => `<button type="button" data-v="${v}" aria-pressed="${String(cfg[f]) === String(v)}">${t}</button>`).join('')}</span>`;
  async function draw(msg = '') {
    const list = await recs();
    if (!list.length) { box.innerHTML = '<p class="meta">التلاوات تُجلب مع قسم مكنز عند النشر، ولم تتوفر الآن.</p>'; return; }
    const x = P.list[P.i];
    const where = !P.list.length ? 'لا ورد' : x ? `${names[x[0]]} ${ar(x[1])}${cfg.each > 1 ? ` · المرة ${ar(P.rep)} من ${ar(cfg.each)}` : ''}${cfg.all !== 1 ? ` · الدور ${ar(P.round)}${cfg.all ? ' من ' + ar(cfg.all) : ''}` : ''}` : '';
    const st = P.phase === 'gap' ? 'ردّد الآن' : P.phase === 'read' ? 'يقرأ' : '';
    box.innerHTML = `
      <div class="tp-main">
        <button type="button" class="tp-btn" data-p="prev" aria-label="الآية السابقة">›</button>
        <button type="button" class="tp-play" data-p="toggle" aria-label="${P.playing ? 'إيقاف' : 'تشغيل'}">${P.playing ? '⏸' : '▶'}</button>
        <button type="button" class="tp-btn" data-p="next" aria-label="الآية التالية">‹</button>
        <div class="tp-now"><b>${esc(P.label)}</b><small>${esc(where)}${st ? ` · <span class="tp-st">${st}</span>` : ''}</small></div>
        <button type="button" class="tp-btn" data-p="opts" aria-label="الإعدادات">⚙</button>
      </div>
      ${msg ? `<p class="tp-msg">${esc(msg)}</p>` : ''}
      <div class="tp-opts"${P.open ? '' : ' hidden'}>
        <label>القارئ <select data-f="rec">${list.map((r) => `<option value="${r.id}"${r.id === cfg.rec ? ' selected' : ''}>${esc(r.reciter)}${r.style && r.style !== 'مرتل' ? ` (${esc(r.style)})` : ''}</option>`).join('')}</select></label>
        <div>الطريقة ${seg('mode', [['listen', 'استماع'], ['teach', 'المصحف المعلم']])}</div>
        ${cfg.mode === 'teach' ? `<div>سكتة الترديد ${seg('gap', [[1, 'بقدر الآية'], [1.5, 'مرة ونصف'], [2, 'ضعفها']])}</div>` : ''}
        <div>تكرار الآية ${seg('each', [[1, '١'], [2, '٢'], [3, '٣'], [5, '٥'], [10, '١٠']])}</div>
        <div>تكرار الورد ${seg('all', [[1, '١'], [2, '٢'], [3, '٣'], [0, 'بلا حد']])}</div>
        <div>السرعة ${seg('speed', [[0.75, 'أبطأ'], [1, 'عادية'], [1.25, 'أسرع']])}</div>
        <p class="meta">الصوت من موقع mp3quran، ويحتاج اتصالًا بالإنترنت.</p>
      </div>`;
  }
  box.addEventListener('click', (e) => {
    const b = e.target.closest('[data-p]');
    if (b) {
      const p = b.dataset.p;
      if (p === 'opts') { P.open = !P.open; return draw(); }
      if (p === 'toggle') { if (P.playing) return stop(); if (!P.list.length) return; P.playing = true; P.rep = 1; return playAyah(); }
      if (p === 'next' || p === 'prev') {
        P.i = Math.min(Math.max(0, P.i + (p === 'next' ? 1 : -1)), P.list.length - 1); P.rep = 1;
        clearTimeout(P.gapT); cancelAnimationFrame(P.tick);
        if (P.playing) return playAyah();
        onAyah(P.list[P.i]); return draw();
      }
    }
    const sb = e.target.closest('.tp-seg button');
    if (sb) { const f = sb.parentElement.dataset.f; cfg[f] = isNaN(+sb.dataset.v) ? sb.dataset.v : +sb.dataset.v; save('taahud.play', cfg); draw(); }
  });
  box.addEventListener('change', (e) => {
    if (e.target.dataset.f === 'rec') { const was = P.playing; stop(); cfg.rec = +e.target.value; save('taahud.play', cfg); if (was) { P.playing = true; playAyah(); } }
  });

  return {
    // الورد: [[سورة، آية]...]، ويبدأ من أوله
    set(list, label) { const was = P.playing; if (was) stop(); P.list = list; P.label = label; P.i = 0; P.rep = 1; P.round = 1; draw(); },
    // يبدأ التشغيل من آية بعينها (بالضغط عليها في المصحف)
    from(s, a) { const i = P.list.findIndex((x) => x[0] === s && x[1] === a); if (i < 0) return; P.i = i; P.rep = 1; clearTimeout(P.gapT); cancelAnimationFrame(P.tick); if (!P.playing) P.playing = true; playAyah(); },
    stop: () => stop(),
  };
}
