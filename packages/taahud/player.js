// تعاهد: الصوت. المصاحف المرتلة من فهرس مكنز (/مكنز/data/recitations.json، يولّده sites/maknaz/scripts/fetch_recitations.py
// من mp3quran)، والصوت يُشغَّل من خوادم mp3quran، وتوقيت الآيات من واجهته (ayat_timing).
// نقتصر على رواية حفص بتوقيت، فعدّها الكوفي هو عدّ المصحف.
//
// audioEngine: يقرأ آية (أو جزءًا منها) ويعود حين تنتهي؛ يستعمله شريط مصحف تعاهد وعدّاد التكرار.
// createPlayer: شريط المصحف بطرقه الثلاث:
//   الاستماع: يقرأ القارئ الورد آيةً آية، بتكرار الآية والورد.
//   المصحف المعلم: يقرأ الآية ثم يسكت بقدر طولها (أو أكثر) ليرددها الطالب.
//   اختبرني: يقرأ أول الآية ثم يسكت لتكملها، ثم يقرأ تمامها لتتحقق.
const AR = '٠١٢٣٤٥٦٧٨٩';
const ar = (n) => String(n).replace(/\d/g, (d) => AR[+d]);
const esc = (s) => String(s ?? '').replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));
const sss = (s) => String(s).padStart(3, '0');
const load = (k, d) => { try { return JSON.parse(localStorage.getItem(k)) ?? d; } catch { return d; } };
const save = (k, v) => localStorage.setItem(k, JSON.stringify(v));
export const playCfg = () => ({ rec: 0, mode: 'listen', each: 1, all: 1, speed: 1, gap: 1, ...load('taahud.play', {}) });
export const savePlayCfg = (c) => save('taahud.play', c);
// تعديل توقيت كل قارئ بالملّي ثانية {رقم التلاوة: ms}، يشترك فيه المصحف وعدّاد التكرار
export const offOf = (id) => +(load('taahud.off', {})[id] || 0);
export const setOff = (id, ms) => { const o = load('taahud.off', {}); if (ms) o[id] = ms; else delete o[id]; save('taahud.off', o); };
const TEST_CUT = 0.3; // «اختبرني»: يقرأ القارئ هذا القدر من أول الآية

export function audioEngine(base, names) {
  const audio = new Audio();
  audio.preload = 'auto';
  const E = { recs: null, timing: new Map(), tick: 0, wait: 0, run: 0 };
  async function recs() {
    if (E.recs) return E.recs;
    try {
      const d = await (await fetch(`${base}مكنز/data/recitations.json`)).json();
      E.recs = (d.items || []).filter((x) => x.rawi === 'حفص' && x.timing && !x.jam);
    } catch { E.recs = []; }
    return E.recs;
  }
  // القارئ المختار، وإلا الحصري مرتلًا، وإلا أول القائمة
  const pick = (id) => (E.recs || []).find((x) => x.id === id)
    || (E.recs || []).find((x) => /الحصري/.test(x.reciter) && /مرتل/.test(x.style || x.name)) || (E.recs || [])[0];
  function timing(it, s) {
    const k = `${it.id}:${s}`;
    if (!E.timing.has(k)) E.timing.set(k, fetch(`https://www.mp3quran.net/api/v3/ayat_timing?surah=${s}&read=${it.id}`)
      .then((r) => (r.ok ? r.json() : null)).then((rows) => {
        if (!rows || !rows.length) return null;
        const a = []; for (const x of rows) a[x.ayah] = [x.start_time, x.end_time];
        return a;
      }).catch(() => null));
    return E.timing.get(k);
  }
  const stop = () => { E.run++; audio.pause(); cancelAnimationFrame(E.tick); clearTimeout(E.wait); };
  // انتظار يُقطع بالإيقاف: يرجع false إن أُوقف
  const sleep = (ms) => { const r = E.run; return new Promise((res) => { E.wait = setTimeout(() => res(r === E.run), ms); }); };
  // يقرأ من الآية [s، a] ما بين النسبتين from وto من طولها؛ يرجع {ok، ms المدة} أو {err} أو {stopped}
  async function play(recId, s, a, { from = 0, to = 1, rate = 1 } = {}) {
    const r = ++E.run;
    await recs();
    const it = pick(recId);
    if (!it) return { err: 'لا تلاوات متاحة الآن.' };
    if (it.surahs && !it.surahs.includes(s)) return { err: `هذا القارئ ليس له سورة ${names[s]}. اختر قارئًا آخر.` };
    const t = await timing(it, s);
    if (r !== E.run) return { stopped: true };
    if (!t || !t[a]) return { err: 'تعذّر جلب توقيت الآيات لهذا القارئ. جرّب قارئًا آخر أو تحقق من الاتصال.' };
    // تعديل التوقيت لهذا القارئ (ms): بعض التلاوات توقيتها في mp3quran يسبق الصوت أو يتأخر عنه
    const off = offOf(it.id);
    const [A, B] = t[a], st = Math.max(0, A + off + (B - A) * from), en = B + off - (B - A) * (1 - to);
    const src = `${it.server}${sss(s)}.mp3`;
    if (audio.src !== src) {
      audio.src = src;
      const ok = await new Promise((res) => {
        const t = setTimeout(() => res(false), 20000);
        audio.addEventListener('loadedmetadata', () => { clearTimeout(t); res(true); }, { once: true });
        audio.addEventListener('error', () => { clearTimeout(t); res(false); }, { once: true });
      });
      if (!ok) { audio.removeAttribute('src'); return { err: 'تعذّر تحميل التلاوة. تحقق من الاتصال وجرّب مرة أخرى.' }; }
    }
    if (r !== E.run) return { stopped: true };
    audio.playbackRate = rate;
    audio.currentTime = st / 1000;
    try { await audio.play(); } catch { return { err: 'اضغط تشغيل مرة أخرى للسماح بالصوت.' }; }
    await new Promise((res) => {
      const watch = () => {
        if (r !== E.run) return res();
        if (audio.currentTime >= en / 1000 - 0.03 || audio.ended) { audio.pause(); return res(); }
        E.tick = requestAnimationFrame(watch);
      };
      watch();
    });
    if (r !== E.run) return { stopped: true };
    return { ok: true, ms: (en - st) / rate };
  }
  return { recs, pick, play, stop, sleep };
}

export function createPlayer(box, { base, names, onAyah }) {
  const E = audioEngine(base, names);
  const cfg = playCfg();
  const P = { list: [], label: '', i: 0, rep: 1, round: 1, playing: false, phase: '', open: false };

  const stop = (msg) => { P.playing = false; P.phase = ''; E.stop(); onAyah(null); draw(msg); };
  const phase = (p) => { P.phase = p; draw(); };
  const play = async (x, o) => { const r = await E.play(cfg.rec, x[0], x[1], { rate: cfg.speed, ...o }); if (r.err) stop(r.err); return r.ok ? r : null; };
  // حلقة التشغيل: آية بعد آية، بتكرارها وتكرار الورد
  async function run() {
    while (P.playing) {
      const x = P.list[P.i];
      if (!x) return stop();
      onAyah(x);
      phase('read');
      if (cfg.mode === 'test') {
        const r1 = await play(x, { to: TEST_CUT }); if (!r1) return;
        phase('gap');
        if (!(await E.sleep(r1.ms / TEST_CUT * (1 - TEST_CUT) * cfg.gap + 600))) return;
        phase('check');
        if (!(await play(x, { from: TEST_CUT }))) return;
      } else {
        const r = await play(x); if (!r) return;
        if (cfg.mode === 'teach') { phase('gap'); if (!(await E.sleep(r.ms * cfg.gap + 400))) return; }
      }
      if (!P.playing) return;
      if (P.rep < cfg.each) { P.rep++; continue; }
      P.rep = 1;
      if (P.i < P.list.length - 1) { P.i++; continue; }
      if (cfg.all === 0 || P.round < cfg.all) { P.round++; P.i = 0; continue; }
      return stop('انتهى الورد، بارك الله فيك.');
    }
  }
  const start = () => { P.playing = true; run(); };

  const seg = (f, opts) => `<span class="tp-seg" data-f="${f}">${opts.map(([v, t]) => `<button type="button" data-v="${v}" aria-pressed="${String(cfg[f]) === String(v)}">${t}</button>`).join('')}</span>`;
  async function draw(msg = '') {
    const list = await E.recs();
    if (!list.length) { box.innerHTML = '<p class="meta">التلاوات تُجلب مع قسم مكنز عند النشر، ولم تتوفر الآن.</p>'; return; }
    const cur = E.pick(cfg.rec);
    const x = P.list[P.i];
    const where = !P.list.length ? 'لا ورد' : x ? `${names[x[0]]} ${ar(x[1])}${cfg.each > 1 ? ` · المرة ${ar(P.rep)} من ${ar(cfg.each)}` : ''}${cfg.all !== 1 ? ` · الدور ${ar(P.round)}${cfg.all ? ' من ' + ar(cfg.all) : ''}` : ''}` : '';
    const st = P.phase === 'gap' ? (cfg.mode === 'test' ? 'أكمل الآية' : 'ردّد الآن') : P.phase === 'check' ? 'تمام الآية' : P.phase === 'read' ? 'يقرأ' : '';
    box.innerHTML = `
      <div class="tp-main">
        <button type="button" class="tp-btn" data-p="prev" aria-label="الآية السابقة">›</button>
        <button type="button" class="tp-play" data-p="toggle" aria-label="${P.playing ? 'إيقاف' : 'تشغيل'}">${P.playing ? '⏸' : '▶'}</button>
        <button type="button" class="tp-btn" data-p="next" aria-label="الآية التالية">‹</button>
        <div class="tp-now"><b>${esc(P.label)}</b><small>${esc(where)}${st ? ` · <span class="tp-st">${st}</span>` : ''}</small></div>
        <button type="button" class="tp-btn" data-p="opts" aria-label="الإعدادات" aria-expanded="${P.open}">⚙</button>
      </div>
      ${msg ? `<p class="tp-msg">${esc(msg)}</p>` : ''}
      <div class="tp-opts"${P.open ? '' : ' hidden'}>
        <label>القارئ <select data-f="rec">${list.map((r) => `<option value="${r.id}"${r.id === cur?.id ? ' selected' : ''}>${esc(r.reciter)}${r.style && r.style !== 'مرتل' ? ` (${esc(r.style)})` : ''}</option>`).join('')}</select></label>
        <div>الطريقة ${seg('mode', [['listen', 'استماع'], ['teach', 'المصحف المعلم'], ['test', 'اختبرني']])}</div>
        ${cfg.mode === 'test' ? '<p class="meta">يقرأ القارئ أول الآية ثم يسكت لتكملها أنت، ثم يقرأ تمامها لتتحقق.</p>' : ''}
        ${cfg.mode !== 'listen' ? `<div>${cfg.mode === 'test' ? 'مهلة الإكمال' : 'سكتة الترديد'} ${seg('gap', [[1, 'بقدر الآية'], [1.5, 'مرة ونصف'], [2, 'ضعفها']])}</div>` : ''}
        <div>تكرار الآية ${seg('each', [[1, '١'], [2, '٢'], [3, '٣'], [5, '٥'], [10, '١٠']])}</div>
        <div>تكرار الورد ${seg('all', [[1, '١'], [2, '٢'], [3, '٣'], [0, 'بلا حد']])}</div>
        <div>ضبط التوقيت <span class="tp-seg"><button type="button" data-off="-250">قدّم البدء</button><button type="button" data-off="250">أخّر البدء</button>${offOf(cur?.id) ? `<button type="button" data-off="0">إعادة</button>` : ''}</span>
          <small class="meta">${offOf(cur?.id) ? `${offOf(cur.id) > 0 ? 'مؤخَّر' : 'مقدَّم'} ${ar(String(Math.abs(offOf(cur.id)) / 1000).replace('.', '٫'))} ث` : ''}</small>
          <p class="meta">إن سمعت آخر الآية السابقة فاضغط «أخّر البدء»، وإن فاتك أول الآية فاضغط «قدّم البدء». يُحفظ لكل قارئ وحده.</p></div>
        <div>السرعة ${seg('speed', [[0.75, 'أبطأ'], [1, 'عادية'], [1.25, 'أسرع']])}</div>
        <p class="meta">الصوت من موقع mp3quran، ويحتاج اتصالًا بالإنترنت.</p>
      </div>`;
  }
  box.addEventListener('click', (e) => {
    const b = e.target.closest('[data-p]');
    if (b) {
      const p = b.dataset.p;
      if (p === 'opts') { P.open = !P.open; return draw(); }
      if (p === 'toggle') { if (P.playing) return stop(); if (!P.list.length) return; P.rep = 1; return start(); }
      if (p === 'next' || p === 'prev') {
        P.i = Math.min(Math.max(0, P.i + (p === 'next' ? 1 : -1)), P.list.length - 1); P.rep = 1;
        if (P.playing) { E.stop(); return run(); }
        onAyah(P.list[P.i]); return draw();
      }
    }
    const ob = e.target.closest('[data-off]');
    if (ob) {
      const id = E.pick(cfg.rec)?.id; if (id == null) return;
      const d = +ob.dataset.off; setOff(id, d ? Math.max(-5000, Math.min(5000, offOf(id) + d)) : 0);
      if (P.playing) { E.stop(); run(); } else draw();
      return;
    }
    const sb = e.target.closest('.tp-seg button');
    if (sb) { const f = sb.parentElement.dataset.f; cfg[f] = isNaN(+sb.dataset.v) ? sb.dataset.v : +sb.dataset.v; savePlayCfg(cfg); draw(); }
  });
  box.addEventListener('change', (e) => {
    if (e.target.dataset.f === 'rec') { const was = P.playing; stop(); cfg.rec = +e.target.value; savePlayCfg(cfg); if (was) start(); }
  });

  return {
    // الورد: [[سورة، آية]...]، ويبدأ من أوله
    set(list, label) { if (P.playing) stop(); P.list = list; P.label = label; P.i = 0; P.rep = 1; P.round = 1; draw(); },
    // يبدأ التشغيل من آية بعينها (بالضغط عليها في المصحف)
    from(s, a) { const i = P.list.findIndex((x) => x[0] === s && x[1] === a); if (i < 0) return; P.i = i; P.rep = 1; E.stop(); if (P.playing) run(); else start(); },
    stop: () => stop(),
    // الورد من أوله (لمقارنة تسجيل الطالب بالقارئ)
    restart() { if (!P.list.length) return; P.i = 0; P.rep = 1; P.round = 1; E.stop(); start(); },
  };
}
