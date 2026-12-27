'use strict';
// مصاحف الرواة الذين ليس لروايتهم مصحف مطبوع من مصاحف المجمع: نصها مركّب من نص حفص ومواضع الفرش والأصول في مكنز.
// لكل موضع وجهُ الراوي من مرجعه (الشاطبية أو الدرة)، ويُقابل نصُّه بنص حفص حرفًا حرفًا، وتُجمع الفروق كلها على الكلمة،
// فتجتمع في الكلمة الواحدة فروق الفرش والأصول. وما لا يُكتب فرقه في نص الوجه (التسهيل والإشمام وقصر المنفصل...) تُوضع علامته بـOPS،
// والعلامات كلها كما في مصاحف المجمع للبزي وشعبة والسوسي، وخطها خط مصحف البزي.
// ويُكتب النص على الوصل، فلا تدخله أبواب الوقف.
const Tarkib = (() => {
  const FONT = 'bazzi';
  const fontOf = t => /\u06ea/.test(t) ? 'susi' : FONT;  // علامة التقليل لا يرسمها إلا خط السوسي على هذا الضبط
  const fontStyle = t => fontOf(t) === FONT ? '' : ` style="font-family:'rw-${fontOf(t)}'"`;
  const SIGNS = /[\u06d6-\u06db\u06de\u06e9]/g;  // علامات الوقف والحزب والسجدة: تبقى على ما في مصحف حفص
  const isSign = c => c >= '\u06d6' && c <= '\u06db' || c === '\u06de' || c === '\u06e9';
  const SKIP = /وقف|الراءات|اللامات|ميم طسم/;  // أبواب لا تدخل النص الموصول، ولا يُكتب إظهار «طسم» (ولورش مصحفه بترقيقه وتغليظه)
  const WAQF_ONLY = /^(بالوقف|وقفًا|الوقف|وقف )/;
  const IMALA = '\u065c', TAQLIL = '\u06ea', ISHMAM = '\u06ec';

  // ——— ما لا يظهر في نص الوجه: [القاعدة، الوصف، ما يُصنع بكلمات الموضع] ———
  const tashil = (t, idkhal) => {
    const alif = idkhal ? '\u0670' : '';
    return t.replace(/ءَأَٰ/, 'ءَ\u0876\u0670').replace(/ءَأَ/, `ءَ${alif}\u0876`).replace(/أَئِ/, `أَ${alif}ى${IMALA}`)
      .replace(/أَء[ُِ]/, `أَ${alif}\u0887`).replace(/أَؤُ/, `أَ${alif}و${ISHMAM}`);
  };
  const tahqiqIdkhal = t => t.replace(/([ءأ]َ)(?=[أئءؤ])/, '$1\u0670');
  // أول الكلمة الثانية من الهمزتين: ألف بنقطة في موضع الهمزة، وتبقى الحركة في الإبدال وحده
  const second = (t, ibdal) => t.replace(/^ءَا/, '\u0876\u0670').replace(/^أ([َُ])/, (m, v) => '\u0876' + (ibdal ? v : ''))
    .replace(/^إِ/, '\u0879' + (ibdal ? 'ِ' : ''));
  const ALIF = /^إمالة «(يوحى إليهم|توفاه رسلنا|ويرى فرعون)»/;  // ألف ليست في نص حفص («يوحى إليهم»، «ويرى فرعون»): صورتها من الفرش، ولا يُزاد من الأصول إلا الإمالة
  const OPS = [
    [/^(مراتب المد المنفصل)/, /بقصر المنفصل/, w => { w[0] = w[0].replace(/ٓ(?=[^ٓ]*$)/, ''); }],
    [/^المنفصل /, /بقصر المنفصل/, w => { w[0] = w[0].replace('ٓ', ''); }],
    [ALIF, /بالإمالة الكبرى/, w => { w[0] = w[0].replace(/\u064e(?=ى\u0670)/, IMALA); }],
    [/^الهمزتان من كلمة/, /بتسهيل الثانية/, (w, d) => { w[0] = tashil(w[0], /مع الإدخال/.test(d)); }],
    [/^الهمزتان من كلمة/, /بتحقيق الهمزتين مع الإدخال/, w => { w[0] = tahqiqIdkhal(w[0]); }],
    [null, /بتسهيل الهمزة الثانية/, w => { w[0] = w[0].replace('رَءَيۡ', 'رَ\u0670' + ISHMAM + 'يۡ'); }],  // أرأيت
    [null, /بالاستفهام وتسهيل الثانية|بإبدال الأولى واوًا وتسهيل الثانية/, w => { w[0] = w[0].replace(/^([ءو]َ)أَٰ/, '$1\u0876\u0670'); }],  // ءآمنتم: لا إدخال فيه
    [/«ءأمنتم» في الملك/, /بإبدال الأولى واوًا/, w => { w[0] = w[0].replace(/^وَأَ/, 'وَ\u0876'); }],
    [null, /بإثبات الألف وتسهيل الهمزة/, w => { w[0] = w[0].replace(/^(هَٰٓ?)أَ/, '$1\u0876'); }],  // ها أنتم
    [/^تسهيل همزة «/, /بتسهيل الهمزة/, w => { w[0] = w[0].replace('ءِ', '\u0887').replace('ئِ', 'ى' + IMALA); }],  // إسرائيل وكائن
    [null, /بتسهيل الهمزة بين بين/, w => { w[0] = w[0].replace(/ءِ$/, '\u0887'); }],  // اللائي
    [/من كلمتين$|^«(هؤلاء|بالسوء) إ/, /بتسهيل الثانية|بإبدال الثانية [وي]/, (w, d) => { w[1] = second(w[1], /بإبدال/.test(d)); }],
    [/^إدغام النون الساكنة والتنوين/, /بلا غنة/, w => { w[1] = w[1].replace(/^([وي])(?!ّ)/, '$1ّ'); }],
    [null, /بإشمام.*الصاد|بالصاد مشم/, w => { w.forEach((t, i) => { w[i] = t.replace(/ص(\u06e3|\u06ec)?ۡ?/, 'ص' + ISHMAM); }); }],
    [null, /بإشمام (الضم كسر|الكسرة|كسرة (?!التاء))/, w => { w[0] = w[0].replace(/ِ(?=ي)/, ISHMAM); }],
    [null, /بإشمام كسرة التاء/, w => { w[0] = w[0].replace(/ِ$/, ISHMAM + 'ِ'); }],
    [null, /بإثبات الألف (وصل|في الحالين)/, w => { w[0] = w[0].replace('\u06e0', ''); }],
  ];
  const opsFor = (title, desc) => OPS.filter(([t, d]) => (t ? title && t.test(title) : !title) && d.test(desc || ''));

  // ——— اختيار الوجه ———
  // إن كان للراوي في الموضع أكثر من وجه كُتب ما وافق حفصًا منها، وإلا فأولها في مرجعه، والباقي في لوحة الكلمة
  function pick(sp, title, r) {
    const all = wajhOf(sp, r);
    if (!all.length) return null;
    // ما كان وجهًا في الوقف وحده فالراوي فيه وصلًا على ما في مصحف حفص
    const mine = all.filter(x => !WAQF_ONLY.test(x.desc || ''));
    if (!mine.length) return {w: {hafs: true}, khulf: false};
    const w = /المضمومة ثم المكسورة/.test(title || '') && mine.find(x => /بإبدال/.test(x.desc))
      || mine.find(x => x.hafs) || mine[0];
    return {w, khulf: mine.length > 1};
  }
  // نص الوجه برسم مصاحف المجمع: صلة ميم الجمع واو صغيرة، والإمالة نقطة معيّنة تحت الحرف مكان الفتحة، والتقليل نقطة مطموسة
  function textFor(sp, w, title) {
    let t = w.text;
    if (/^صلة ميم الجمع/.test(title || '')) t = t.replace(/مُو(?= |$)/, 'م\u064f\u06e5');
    if (/بإثبات الياء/.test(w.desc || '') && !/ي[َۡ]?$/.test(sp.wujuh.find(x => x.hafs)?.text || 'ي')) t = t.replace(/ي$/, '\u06e6');
    t = t.replace(/ه\u06eaا$/, 'هَا').replace(/نِ\u06eaا$/, 'نَا');
    let mark = IMALA;
    if (/بالتقليل/.test(w.desc || '')) {  // موضع التقليل هو موضع الإمالة الكبرى في القاعدة نفسها
      const kubra = sp.wujuh.find(x => /بالإمالة الكبرى/.test(x.desc || ''));
      if (kubra) { t = kubra.text; mark = TAQLIL; }
    }
    // الشدة قبل الحركة كما في نص المصحف، وبعض وجوه الفرش مدخلة بالعكس
    return t.replace(/([\u064b-\u0650])\u0651/g, '\u0651$1').replace(/\u0670\u06ea/g, mark + 'ـ\u0670').replace(/\u06ea/g, mark);
  }

  // ——— المقابلة: فروق النص عن الأصل، لكل موضع من حروف الأصل ما يُزاد قبله وما يُبدل به ———
  function diff(a, b) {
    const n = a.length, m = b.length, D = Array.from({length: n + 1}, () => new Uint16Array(m + 1));
    for (let i = 0; i <= n; i++) for (let j = 0; j <= m; j++)
      D[i][j] = !i ? j : !j ? i : Math.min(D[i - 1][j] + 1, D[i][j - 1] + 1, D[i - 1][j - 1] + (a[i - 1] === b[j - 1] ? 0 : same(a[i - 1], b[j - 1]) ? 1 : 3));
    const ins = {}, sub = {};
    let i = n, j = m;
    while (i || j) {
      if (i && j && D[i][j] === D[i - 1][j - 1] + (a[i - 1] === b[j - 1] ? 0 : same(a[i - 1], b[j - 1]) ? 1 : 3)) {
        if (a[i - 1] !== b[j - 1]) sub[i - 1] = b[j - 1];
        i--; j--;
      } else if (j && D[i][j] === D[i][j - 1] + 1) { ins[i] = b[j - 1] + (ins[i] || ''); j--; }
      else { sub[i - 1] = ''; i--; }
    }
    return {ins, sub, cost: D[n][m]};
  }
  const isMark = c => /[\u064b-\u065e\u0670\u06d6-\u06ed\u08f0-\u08f2]/.test(c);
  const same = (x, y) => isMark(x) === isMark(y) && x !== ' ' && y !== ' ';

  // الموضع في كلمات الآية: كلماته إن وافق عددها، وإلا فأقرب نافذة إليها تحوي كلماته (نص الوجه قد يمتد على ما جاوره)
  function window_(ws, at, vs) {
    const lo = Math.min(...at), hi = Math.max(...at);
    if (vs.length === hi - lo + 1) return [lo, hi];
    let best = null;
    const v = vs.join(' ');
    for (let i = Math.max(0, hi - vs.length - 1); i <= lo; i++) for (let j = hi; j < Math.min(ws.length, i + vs.length + 1); j++) {
      const c = diff(ws.slice(i, j + 1).map(w => w.b).join(' '), v).cost;
      if (!best || c < best[2]) best = [i, j, c];
    }
    return best || [lo, hi];
  }

  // ضبط الكلمة بعد جمع الفروق على ما جرى عليه المجمع: التنوين والشدة وياء المد ونون الإخفاء، ورسم الهمزة المبدلة
  function tidy(t, base) {
    t = t.replace(/ٗ/g, 'ࣰ').replace(/ٖ/g, 'ࣲ').replace(/ٞ/g, 'ࣱ')
      .replace(/([\u064b-\u0650\u06e1\u065c\u06ea\u06ec])ّ/g, 'ّ$1').replace(/ّ([\u08f0-\u08f2\u064b-\u064d])/g, '$1ّ')
      .replace(/\u0670([\u065c\u06ea])/g, '$1ـ\u0670').replace(/ِيۡ$/, 'ِي').replace(/نۡ(?=[تثجدذزسشصضطظفقك])/g, 'ن')
      .replace(/ءُف/, 'ؤُف').replace(/زۡؤ/, 'زۡء').replace(/هِ\u0670/, 'هَ\u0670')
      .replace(/([^ىـ])([\u065c\u06ea])\u0670/g, '$1$2ـ\u0670');
    if (/ت[ࣰ-ًࣲ-ٍ]?$/.test(base)) t = t.replace(/ة(?=[ࣰ-ًࣲ-ٍ]?$)/, 'ت');
    if (/^ٱئۡ/.test(base)) t = t.replace(/^ٱ[او](?=ت|ذ)/, 'ٱي');
    if (/ٱؤۡ/.test(base)) t = t.replace(/^ٱي/, 'ٱو');
    return t;
  }
  // ما بين الكلمتين إذا تغيّرت إحداهما: صورة التنوين والنون الساكنة، وشدة الإدغام على أول الثانية
  const TANWIN = {'ً': 'ࣰ', 'ٌ': 'ࣱ', 'ٍ': 'ࣲ'}, IZHAR = {'ࣰ': 'ً', 'ࣱ': 'ٌ', 'ࣲ': 'ٍ'};
  const IQLAB = {'ً': 'َۢ', 'ٌ': 'ُۢ', 'ٍ': 'ِۭ'};
  function join(p, n, had, khalaf, ikhfaGh) {  // had: كانت على أول الثانية شدة إدغام في مصحف حفص
    const first = n[0], tan = p.match(/([\u064b-\u064d\u08f0-\u08f2])(ّ?[اى]?)$/), nun = /ن$/.test(p);
    if (!first || !p) return [p, n];
    const izhar = new RegExp(`^[ءأإؤئهعحٱ\u0876\u0879\u0887${ikhfaGh ? '' : 'غخ'}]`).test(n);
    if (tan) p = p.slice(0, tan.index) + (first === 'ب' ? IQLAB[IZHAR[tan[1]] || tan[1]] : (izhar ? IZHAR : TANWIN)[tan[1]] || tan[1]) + tan[2];
    const assim = (tan || nun) && /[لرمن]/.test(first) || /مۡ?$/.test(p) && first === 'م' || khalaf && (tan || nun) && /[وي]/.test(first);
    const other = /[^\u064b-\u0652\u0670\u06d6-\u06ed\u08f0-\u08f2اىوي]$/.test(p);  // حرف بلا علامة: مدغم في غير ما ذُكر
    if (/نۡ$/.test(p) && first === 'ٱ') p = p.replace(/ۡ$/, 'ِ');  // ﴿مِنِ ٱجۡلِ﴾ لأبي جعفر
    if (assim && n[1] !== 'ّ') n = first + 'ّ' + n.slice(1);
    if (!assim && !other && had && n[1] === 'ّ') n = first + n.slice(2);
    return [p, n];
  }

  // ما اطّرد من الأصول ولم يُدخل موضعه (رءوس الآي خاصة، وما اجتمع فيه موضعان): ابن كثير وأبو جعفر ورويس فيه على قاعدة واحدة
  // تظهر في مصحف البزي: صلة ميم الجمع، وتغيير الثانية من الهمزتين المختلفتين من كلمتين. والهمزتان من كلمة على قاعدة الراوي
  const HAMZ = new Set([4, 15, 16, 17]), IDKHAL = new Set([15, 16]), SILA = new Set([4, 15, 16]);
  const HISHAM = 7;
  function complete(t, x, all, i, r) {
    // ما كُرّر استفهامه ليس لهشام فيه إلا الإدخال، ومثله «أئذا ما مت» في مريم
    if (r.id === HISHAM) return /^أَ[ئء]ِ(ذَا|نَّا)/.test(t) && !x.k.startsWith('50:3:') ? tahqiqIdkhal(t) : t;
    const bz = x.t?.[3];
    if (bz && SILA.has(r.id) && /مُۥ/.test(bz) && /م(ۡ|ُ)?$/.test(t) && /مۡ?$/.test(x.b)) t = t.replace(/م(ۡ|ُ)?$/, 'مُۥ');
    const two = bz && bz.match(/^([\u0876\u0879])([َُِ]?)/);
    if (two && /^[أإ]/.test(t)) t = two[0] + t.slice(two[2] ? 2 : 1).replace(two[2] ? /^/ : /^[َُِ]/, '');
    return /^(ءَأَ|أَئِ|أَءِ|أَءُ|أَؤُ)/.test(t) ? tashil(t, IDKHAL.has(r.id)) : t;
  }

  const cache = {};
  // نص السورة للراوي: المعرّف -> نص الكلمة ('' لما ليس في قراءته)، وlog لما تعارض أو لم يُكتب فرقه (للفحص)
  function surah(s, r0) {
    return cache[`${s}:${r0.id}`] ||= r0.id === QUNBUL ? qunbul(s, r0) : build(s, {...r0, m: r0.matn});
  }
  // قنبل: ما اتفق فيه مع البزي (في الكلمة وما جاورها) فنصه نص مصحف البزي المطبوع، ويُركّب ما اختلفا فيه وحده
  const QUNBUL = 4, BAZZI = 3;
  async function qunbul(s, r0) {
    const bazzi = META.riwayat.find(x => x.id === BAZZI);
    const [q, b, ay] = await Promise.all([build(s, {...r0, m: r0.matn}), build(s, {...bazzi, m: bazzi.matn}), ayatOf(s)]);
    const ws = (ay?.a || []).flatMap(a => a.w), at = (o, w) => w ? o.out.get(w[0]) ?? w[1] : '', out = new Map();
    ws.forEach((w, i) => {
      const same = [i - 1, i, i + 1].every(j => plain(at(q, ws[j])) === plain(at(b, ws[j])));
      const t = same && w[3] && 3 in w[3] ? w[3][3] || '' : at(q, w);
      if (t !== w[1]) out.set(w[0], t);
    });
    return {out, log: q.log};
  }
  // ما يفترقان فيه من صورة الهمزة لا غير يُقابل بلا علامتها في البزي: لم تُركّب له علامة إسقاط الأولى وتسهيلها
  const plain = t => t.replace(SIGNS, '');
  async function build(s, r) {
    const [ay, kd] = await Promise.all([ayatOf(s), khilafOf(s)]);
    const out = new Map(), log = [];
    if (!ay) return {out, log};
    const byAyah = new Map();
    for (const sp of kd?.spans || []) {
      const title = sp.rule != null ? kd.rules[sp.rule].title : null, bab = sp.wujuh[0].bab || '';
      if (SKIP.test(bab) || SKIP.test(title || '') || !usulOk(sp, 'sd')) continue;
      const p = pick(sp, title, r);
      if (!p) { log.push(['بلا نسبة', sp.keys[0], title || 'فرش']); continue; }
      if (p.w.hafs) continue;
      const a = +sp.keys[0].split(':')[1];
      if (!byAyah.has(a)) byAyah.set(a, []);
      byAyah.get(a).push({sp, title, ...p});
    }
    const all = ay.a.flatMap(a => a.w.map(([k, h, , t]) => ({k, h, t, a: a.n})));
    all.forEach((w, i) => { w.i = i; w.b = w.h.replace(SIGNS, ''); });
    const idx = new Map(all.map(w => [w.k, w.i]));
    // الفروق على نص السورة كله: لكل كلمة ins وsub بمواضع حروفها
    const ed = all.map(() => ({ins: {}, sub: {}}));
    const put = (o, pos, v, sp, title) => {
      if (!(pos in o)) o[pos] = v;
      else if (o[pos] !== v) log.push(['تعارض', sp.keys[0], title || 'فرش', o[pos], v]);
    };
    const ops = [];
    for (const list of byAyah.values()) {
      list.sort((x, y) => (x.title ? 1 : 0) - (y.title ? 1 : 0));  // الفرش أولًا
      const done = new Set();
      for (const {sp, title, w} of list) {
        let at = sp.keys.map(k => idx.get(k)).filter(i => i != null);
        if (!at.length) continue;
        const text = textFor(sp, w, title).replace(SIGNS, '').trim(), vs = text.split(/\s+/), mine = opsFor(title, w.desc);
        if (ALIF.test(title || '')) { for (const o of mine) ops.push([o[2], at, w.desc]); continue; }
        // القراءة الممتدة مدخلة على كل كلمة من كلماتها بنصها كاملًا: تُقابل مرة واحدة بكلماتها كلها
        if (!title && vs.length > at.length) {
          if (done.has(text)) continue;
          done.add(text);
          at = [...new Set(list.filter(x => !x.title && textFor(x.sp, x.w, null).replace(SIGNS, '').trim() === text).flatMap(x => x.sp.keys.map(k => idx.get(k))))].sort((x, y) => x - y);
          // ما تكرر في الآية نفسها (﴿ولكن الله قتلهم﴾ و﴿ولكن الله رمى﴾) يُقابل كل موضع منه وحده
          const runs = at.reduce((r, i) => { if (r.length && r.at(-1).at(-1) === i - 1) r.at(-1).push(i); else r.push([i]); return r; }, []);
          if (runs.length > 1 && runs.every(r => r.length === vs.length)) {
            runs.forEach(r => r.forEach((i, n) => {
              const e = diff(all[i].b, vs[n]);
              for (const [p, v] of Object.entries(e.ins)) put(ed[i].ins, p, v, sp, title);
              for (const [p, v] of Object.entries(e.sub)) put(ed[i].sub, p, v, sp, title);
            }));
            continue;
          }
        }
        // ﴿فإن الله الغني﴾: نص الوجه ما بعد الكلمة المحذوفة
        if (!title && at.length === 1 && text === all[at[0] + 1]?.b) { ed[at[0]].drop = true; continue; }
        // ﴿ولأدراكم﴾ و﴿لأقسم﴾: كلمتان عند حفص وكلمة واحدة في الوجه، وهو مدخل على كلتيهما بنصه
        const next = !title && at.length === 1 && vs.length === 1 && list.find(x => !x.title && idx.get(x.sp.keys[0]) === at[0] + 1);
        if (next && next.w.text === w.text && next.w.desc === w.desc && all[at[0]].b !== all[at[0] + 1].b) { ed[at[0]].drop = true; continue; }
        const [i0, i1] = window_(all, at, vs), ws = all.slice(i0, i1 + 1);
        let changed = false;
        if (ws.length === vs.length) ws.forEach((x, n) => {
          const e = diff(x.b, vs[n]), t = ed[x.i];
          changed ||= e.cost > 0;
          for (const [p, v] of Object.entries(e.ins)) put(t.ins, p, v, sp, title);
          for (const [p, v] of Object.entries(e.sub)) put(t.sub, p, v, sp, title);
        });
        else {
          const e = diff(ws.map(x => x.b).join(' '), vs.join(' '));
          changed = true;
          let from = 0;
          for (const x of ws) {
            const to = from + x.b.length, t = ed[x.i];
            for (const [p, v] of Object.entries(e.ins)) if (+p >= from && +p <= to) put(t.ins, +p - from, v, sp, title);
            for (const [p, v] of Object.entries(e.sub)) if (+p >= from && +p < to) put(t.sub, +p - from, v, sp, title);
            if (e.sub[to] === '') t.glue = true;  // اتصلت بالتي بعدها (﴿أو أن﴾ و﴿وأن﴾)
            from = to + 1;
          }
        }
        for (const o of mine) ops.push([o[2], at, w.desc]);
        if (!changed && !mine.length) log.push(['لا فرق في النص', sp.keys[0], title || 'فرش', w.desc]);
      }
    }
    const res = all.map(x => {
      const {ins, sub} = ed[x.i];
      if (ed[x.i].drop) return '';
      let t = '';
      for (let i = 0; i <= x.b.length; i++) t += (ins[i] || '') + (i < x.b.length ? sub[i] ?? x.b[i] : '');
      return t === x.b ? t : tidy(t.trim(), x.b);
    });
    all.forEach((x, i) => { if (ed[i].glue && i + 1 < all.length) { res[i + 1] = res[i] + res[i + 1]; res[i] = ''; } });
    for (const [f, at, desc] of ops) {
      const w = at.map(i => res[i]);
      f(w, desc);
      at.forEach((i, n) => { res[i] = w[n]; });
    }
    if (HAMZ.has(r.id) || r.id === HISHAM) all.forEach((x, i) => { res[i] = complete(res[i], x, all, i, r); });
    // من قصر المنفصل لا مد عنده في آخر الكلمة قبل همز، ولو كانت رأس آية
    const qasr = ops.some(([, , d]) => /بقصر المنفصل/.test(d));
    if (qasr) all.forEach((x, i) => { if (/^[أإء\u0876\u0879]/.test(res[i + 1] || '') && !/[ؤئء]/.test(res[i].slice(-3))) res[i] = res[i].replace(/([\u06e5\u06e6اىٰوي])ٓ(اْ)?$/, '$1$2'); });
    const khalaf = r.rawi === 'خلف' && r.qari === 'حمزة', ikhfaGh = r.qari === 'أبو جعفر';
    for (let i = 0; i + 1 < all.length; i++) if (res[i] !== all[i].b || res[i + 1] !== all[i + 1].b) [res[i], res[i + 1]] = join(res[i], res[i + 1], all[i + 1].b[1] === 'ّ', khalaf, ikhfaGh);
    all.forEach((x, i) => {
      let t = res[i];
      if (t === x.b) return;
      if (t) { const signs = x.h.match(SIGNS); if (signs) t = x.h.startsWith('\u06de') ? signs.join('') + t : t + signs.join(''); }
      out.set(x.k, t);
    });
    return {out, log};
  }
  return {FONT, fontOf, fontStyle, surah};
})();
