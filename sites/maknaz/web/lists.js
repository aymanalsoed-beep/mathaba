// قائمتان في مكنز: القراءات الشاذة (#sh) والاعتراضات الواردة على القراءات المتواترة (#x).
// كلتاهما فهرس بالسور، ثم مسائل السورة مرتبة على الآيات، وكل مسألة ترجع إلى كلمتها في المصحف.
// تستعمل بيانات اللوح نفسه: data/shadh/{s}.json وdata/radd/{s}.json، ومُصيّراته shItem وraddItem في app.js.
const Lists = (() => {
  const KIND = {
    sh: { title: 'القراءات الشاذة', surahs: () => META.shadh_surahs || [], load: s => shadhOf(s),
      intro: 'القراءات الشاذة وما وافق المتواتر من قراءة غير العشرة، من «معجم القراءات» لعبد اللطيف الخطيب. الشاذ: ما لم يرد في النشر والطيبة والشاطبية والدرة ولو نُسب إلى أحد العشرة.',
      item: (it, d) => shItem(it, d) },
    x: { title: 'الاعتراضات الواردة على القراءات المتواترة', surahs: () => META.radd_surahs || [], load: s => raddOf(s),
      intro: 'ما اعتُرض به على قراءة متواترة أو استُشكل منها، ومن ردّ الاعتراض ووجّه القراءة، بنصوص المصادر. مسودة لم يراجعها مختص بعد.',
      item: (it, d) => raddItem(it, d) },
  };
  const ayahOf = k => +k.split(':')[1];
  const tabs = cur => `<nav class="lst-tabs">${Object.entries(KIND).map(([id, x]) => `<a href="#${id}" class="${id === cur ? 'on' : ''}">${x.title}</a>`).join('')}</nav>`;
  async function render(kind, s) {
    const K = KIND[kind], box = $('#lists');
    document.title = `${K.title} — مكنز`;
    const list = K.surahs();
    let h = tabs(kind) + `<h2>${K.title}</h2><p class="muted">${K.intro}</p>`;
    h += `<div class="lst-surahs">${list.map(n => `<a href="#${kind}/${n}" class="${n === s ? 'on' : ''}">${ar(n)} ${esc(surahName(n))}</a>`).join('')}</div>`;
    if (!s) { box.innerHTML = h + `<p class="muted">اختر سورة.</p>`; return; }
    box.innerHTML = h + '<p class="muted">جارٍ التحميل…</p>';
    const d = await K.load(s);
    const its = (d?.items || []).slice().sort((a, b) => ayahOf(a.keys[0]) - ayahOf(b.keys[0]) || +a.keys[0].split(':')[2] - +b.keys[0].split(':')[2]);
    if (!its.length) { box.innerHTML = h + '<p class="none">لا مسائل مدخلة في هذه السورة بعد.</p>'; return; }
    let last = 0, body = `<h3 class="lst-s">سورة ${esc(surahName(s))} <small class="muted">(${arS(its.length)})</small></h3>`;
    for (const it of its) {
      const a = ayahOf(it.keys[0]);
      if (a !== last) { body += `<h4 class="lst-a"><a href="#w/${it.keys[0]}">الآية ${ar(a)}</a></h4>`; last = a; }
      body += K.item(it, d);
    }
    box.innerHTML = h + body;
  }
  // «تحرير النشر» كاملًا على ترتيبه: 0 المقدمة، و1–10 قراءات القراء، و11 الفوائد
  async function book(n) {
    const box = $('#lists');
    document.title = 'تحرير النشر — مكنز';
    box.innerHTML = '<p class="muted">جارٍ التحميل…</p>';
    const d = await getJSON('data/tahrir-nashr/book.json');
    const secs = ['m', ...d.qurra.map((_, i) => i), 'f'], name = i => i === 0 ? 'مقدمة المؤلف' : i === 11 ? 'فوائد في الرواة' : d.qurra[i - 1];
    n = Math.min(n, secs.length - 1);
    const its = d.items.filter(it => it.sec === secs[n]);
    box.innerHTML = `<h2>تحرير النشر <span class="tag draft" title="لم يراجعه مختص بعد">مسودة</span></h2>
      <p class="muted">بيّن فيه الإزميري من أي كتب «النشر» وطرقه يُؤخذ كل وجه، مما سكت عنه ابن الجزري أو أجمله. وهو من طريق الطيبة. النص متن الكتاب بلا حواشي المحقق، وما بين معقوفين في أول الفقرة إضافة منا تبيّن صاحب الرواية.</p>
      <p class="src">${izwSrc(d.source)}</p>
      <div class="lst-surahs">${secs.map((_, i) => `<a href="#tn/${i}" class="${i === n ? 'on' : ''}">${esc(name(i))}</a>`).join('')}</div>
      <h3 class="lst-s">${esc(n > 0 && n < 11 ? 'قراءة ' + (GEN_Q[name(n)] || name(n)) : name(n))} <small class="muted">(${arS(its.length)})</small></h3>
      ${its.map(it => `<div class="th">${izwItem(it, d, true)}</div>`).join('')}`;
  }
  // «غيث النفع» كاملًا: 0 ما قبل الفاتحة، و1–114 السور، و115 تكميل الختم
  async function ghayth(n) {
    const box = $('#lists');
    document.title = 'غيث النفع — مكنز';
    box.innerHTML = '<p class="muted">جارٍ التحميل…</p>';
    n = Math.min(n, 115);
    const d = await getJSON(`data/ghayth/${n}.json`);
    const name = i => i === 0 ? 'المقدمة والاستعاذة والبسملة' : i === 115 ? 'تكميل في مسائل الختم' : surahName(i);
    const go = i => i >= 0 && i <= 115 ? `<a class="btn o" href="#gn/${i}">${esc(name(i))}</a>` : '<span></span>';
    let body = '';
    for (const sec of d.secs) {
      body += `<h3 class="lst-s">${esc(sec.t)}</h3>`;
      let last = '';
      for (const it of sec.items) {
        if ((it.h || '') !== last && it.h) body += `<h4>${esc(it.h)}</h4>`;
        last = it.h || '';
        body += `<div class="th">${ghItem(it, true)}</div>`;
      }
    }
    box.innerHTML = `<h2>غيث النفع <span class="tag draft" title="لم يراجعه مختص بعد">مسودة</span></h2>
      <p class="muted">كتاب في القراءات السبع من طريق الشاطبية، مرتب على آيات القرآن: يبيّن في كل موضع وجوه القراءة والوقف، ثم يجمع آخر كل ربع الممال والمدغم. النص متن الكتاب بلا حواشي المحقق.</p>
      <p class="src">${ghSrc(d.source)}</p>
      <p><select id="gnS" aria-label="موضع في الكتاب">${Array.from({ length: 116 }, (_, i) => `<option value="${i}"${i === n ? ' selected' : ''}>${i > 0 && i < 115 ? ar(i) + '. ' : ''}${esc(name(i))}</option>`).join('')}</select></p>
      ${body}<div class="mt-pn">${go(n - 1)}${go(n + 1)}</div>`;
    $('#gnS').onchange = e => { location.hash = 'gn/' + e.target.value; };
  }
  // كتب التحريرات: بلا id قائمتها، ومعه الكتاب مقسومًا على أقسامه (n)، وat موضع يُفتح عليه. يرجع true إن مرّر إلى موضع
  async function tahrirat(id, n, at) {
    const box = $('#lists'), b = thBook(id);
    document.title = `${b ? b.title : 'كتب التحريرات'} — مكنز`;
    if (!b) {
      const card = (href, t, x) => `<a class="mt-bab" href="${href}"><b>${esc(t)}</b><span class="muted">${esc(x)}</span></a>`;
      const of = m => (META.tahrirat_kutub || []).filter(x => x.marja === m).map(x => card(`#th/${x.id}`, x.title, x.about)).join('');
      box.innerHTML = `<h2>كتب التحريرات</h2><p class="muted">التحريرات تبيّن ما يصح من الأوجه إذا اجتمعت، وما يمتنع لأنه لم يأتِ من طريق واحد. وتجد كلام هذه الكتب أيضًا في لوح كل آية.</p>
        <h3 class="lst-s">من طريق الطيبة</h3><div class="mt-babs">${of('tayyiba')}${card('#tn', 'تحرير النشر', 'بيّن فيه الإزميري من أي كتب «النشر» وطرقه يُؤخذ كل وجه.')}</div>
        <h3 class="lst-s">من طريق الشاطبية</h3><div class="mt-babs">${of('sd')}${card('#gn', 'غيث النفع', 'للصفاقسي في القراءات السبع، على ترتيب الآيات.')}</div>`;
      return;
    }
    n = Math.min(n, b.secs.length - 1);
    const d = await thSec(id, n), name = s => typeof s === 'number' ? (s ? surahName(s) : 'المقدمة') : s;
    if (!d) { box.innerHTML = '<div class="loading">تعذّر التحميل.</div>'; return; }
    const go = i => i >= 0 && i < b.secs.length ? `<a class="btn o" href="#th/${id}/${i}">${esc(name(b.secs[i]))}</a>` : '<span></span>';
    box.innerHTML = `<p><a href="#th">كتب التحريرات</a></p><h2>${esc(b.title)}</h2><p class="muted">${esc(b.about)}</p><p class="src">${thBookSrc(b)}</p>
      <p><select id="thS" aria-label="موضع في الكتاب">${b.secs.map((s, i) => `<option value="${i}"${i === n ? ' selected' : ''}>${esc(name(s))}</option>`).join('')}</select></p>
      <h3 class="lst-s">${esc(name(b.secs[n]))} <small class="muted">(${arS(d.items.length)})</small></h3>
      ${d.items.map((it, i) => `<details class="th" id="th-${i}"${i === at || d.items.length === 1 ? ' open' : ''}><summary><b>${esc(it.t)}</b></summary>
        ${it.r.length ? `<p class="src">${thRefs(it.r)}</p>` : ''}${thText(it.x)}${b.page_note ? '' : `<small class="muted">ص${esc(it.p)}</small>`}</details>`).join('')}
      <div class="mt-pn">${go(n - 1)}${go(n + 1)}</div>`;
    $('#thS').onchange = e => { location.hash = `th/${id}/${e.target.value}`; };
    const e = at >= 0 && document.getElementById(`th-${at}`);
    if (e) { e.scrollIntoView(); return true; }
  }
  // «أثر القراءات»: ثلاثة أبواب (قصص الأنبياء، والسيرة، والأسرة)، وفي الباب مواضعه على مباحث البحث. at: رتبة موضع يُفتح عليه
  const ATH = { anbiya: 'مشاهد القصة التي تعرضها كل قراءة، من آدم إلى عيسى عليهم السلام', sira: 'العناية بالنبي ﷺ، ومكائد الكفار، والغزوات، والعبادة، وسير الصحابة', usra: 'الوالدان، والزوجان، والأولاد، والإخوة والأرحام' };
  async function athar(id, at) {
    const box = $('#lists'), doors = META.athar?.doors || [];
    document.title = 'أثر القراءات — مكنز';
    const head = `<h2>أثر القراءات <span class="tag draft" title="لم يراجعه مختص بعد">مسودة</span></h2>
      <p class="muted">ما تزيده القراءتان المتواترتان معًا في معنى الآية، من أبحاث معاصرة بنص أصحابها. والآيات برواية حفص، واضغط الكلمة لترى خلاف القراء فيها.</p>`;
    if (!id) {
      box.innerHTML = head + `<div class="mt-babs ath-doors">${doors.map(x => `<a class="mt-bab" href="#ath/${x.id}"><b>${esc(x.name)}</b><span class="muted">${ATH[x.id]}</span><small class="muted">${arS(x.n)} موضعًا</small></a>`).join('')}</div>`;
      return;
    }
    box.innerHTML = head + '<p class="muted">جارٍ التحميل…</p>';
    const d = await atharOf(id);
    await Promise.all([...new Set(d.items.flatMap(it => it.keys.map(surahOfKey)))].map(ayatOf));
    let topic = '', body = '';
    for (const [i, it] of d.items.entries()) {
      if (it.topic !== topic) { topic = it.topic; body += `<h3 class="lst-s">${esc(topic.replace(/^أثر القراءات (المتواترة )?في /, ''))}</h3>`; }
      const [s, a] = it.keys[0].split(':').map(Number), ws = (await ayatOf(s))?.a.find(v => v.n === a)?.w || [];
      const rest = [...new Set(it.keys.map(k => k.split(':').slice(0, 2).join(':')))].slice(1).map(x => x.split(':'));
      body += `<article class="th ath-i" id="ath-${i + 1}">
        <p class="qv">﴿${ws.map(w => it.keys.includes(w[0]) ? `<a href="#w/${w[0]}">${esc(w[1])}</a>` : esc(w[1])).join(' ')}﴾</p>
        <p class="muted">${esc(surahName(s))} ${ar(a)}${rest.map(([s2, a2]) => ` · <a href="#w/${it.keys.find(k => k.startsWith(`${s2}:${a2}:`))}">${esc(surahName(+s2))} ${ar(a2)}</a>`).join('')}</p>
        ${atharItem(it)}</article>`;
    }
    box.innerHTML = head + `<div class="lst-surahs">${doors.map(x => `<a href="#ath/${x.id}" class="${x.id === id ? 'on' : ''}">${esc(x.name)} (${arS(x.n)})</a>`).join('')}</div>
      <p class="src">${atharSrc(d.source)}</p>${body}`;
    if (at) { const e = $(`#ath-${at}`); if (e) { e.scrollIntoView(); e.classList.add('cur'); } }
  }
  // «التكبير عند الختم»: جدول العمل من الشاطبية والطيبة، ثم كلام القراء والمحدثين والفقهاء بنصوصهم، ثم رأي الباحث منسوبًا إليه
  const MTN = { 2: 'الطيبة', 3: 'الشاطبية' };
  async function takbir(at) {
    const box = $('#lists'), d = await getJSON('data/takbir.json');
    document.title = 'التكبير عند الختم — مكنز';
    if (!d) { box.innerHTML = '<div class="loading">تعذّر التحميل.</div>'; return; }
    const beyt = (m, n) => { const v = d.abyat.find(x => x.m === m && x.n === n); return `<a class="tkb-b" href="#m/${m}/${n}"><span>${esc(v.s)}</span> <span>${esc(v.a)}</span> <small class="muted">${MTN[m]} ${ar(n)}</small></a>`; };
    const amal = d.amal.map(g => `<h4>${esc(g.t)}</h4>${g.rows.map(r => `<article class="th tkb-r"><b>${esc(r.who)}</b>
      <dl><dt>الصيغة</dt><dd>${esc(r.lafz)}</dd><dt>يبدأ</dt><dd>${esc(r.bad)}</dd><dt>ينتهي</dt><dd>${esc(r.end)}</dd></dl>
      <details class="rdx"><summary>الدليل من ${MTN[g.m]}</summary>${r.dal.map(n => beyt(g.m, n)).join('')}</details></article>`).join('')}`).join('');
    const item = it => it.g ? `<h4>${esc(it.g)}</h4>` : `<div class="th tkb-q"><b>${esc(it.who)}</b><p>«${esc(it.x)}»</p>${it.src ? `<div class="src">${esc(it.src)}</div>` : ''}</div>`;
    box.innerHTML = `<h2>التكبير عند الختم <span class="tag draft" title="لم يراجعه مختص بعد">مسودة</span></h2>
      <p class="muted">ذكر يقوله القارئ بين سور آخر القرآن في رواية من رواه، وليس من القرآن. هنا من رواه وكيف يُؤدّى، ثم كلام القراء والمحدثين والفقهاء فيه بنصوصهم.</p>
      <div class="lst-surahs"><a href="#takbir/amal">جدول العمل</a>${d.sections.map(s => `<a href="#takbir/${s.id}">${esc(s.t)}</a>`).join('')}<a href="#takbir/ray">رأي الباحث</a></div>
      <h3 class="lst-s" id="tkb-amal">جدول العمل</h3>${amal}
      <h4>كيف يوصل بالسورة والبسملة</h4>${d.wujuh.map(w => `<div class="th tkb-q"><p>${esc(w.x)}</p>${beyt(w.m, w.n)}</div>`).join('')}
      ${d.sections.map(s => `<h3 class="lst-s" id="tkb-${s.id}">${esc(s.t)}</h3>${s.sum ? `<p>${esc(s.sum)}</p>` : ''}${s.items.map(item).join('')}`).join('')}
      <h3 class="lst-s" id="tkb-ray">رأي الباحث</h3><p class="muted">خلاصة ${esc(d.source.author)} في بحثه، وليست ترجيحًا من مثابة.</p>
      <div class="th tkb-q"><ul>${d.tarjih.map(t => `<li>${esc(t)}</li>`).join('')}</ul></div>
      <p class="src">النقول وعزوها من ${atharSrc(d.source)}، وجدول العمل من متني الشاطبية والطيبة.</p>`;
    if (at) document.getElementById(`tkb-${at}`)?.scrollIntoView();
  }
  return { render, book, ghayth, tahrirat, athar, takbir };
})();
