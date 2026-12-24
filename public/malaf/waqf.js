// مقارنة الوقف والابتداء بطاقةً أو ملف PDF: أحكام كتب الوقف في كلمة أو آية أو نطاق من جدول مرقوم، بلفظها ومواضعها،
// ومعها إن شاء القارئ علامات المصاحف، ونصوص الكتب، والمصطلحات الواردة فيما اختاره بتعريف كل مؤلف لها من كتابه.
// يُستدعى بـ window.mathabaWaqf('5:2' أو '5:2:7' أو {rows, …}, 'card' أو 'pdf') (public/share.js).
// المصطلح الذي لم يُنقل تعريفه في مرقوم (data/waqf/books.json، guide) يُذكر أنه لم يُنقل، ولا يُعرَّف بتعريف غير صاحبه.
const DATA = new URL('../مرقوم/data/', import.meta.url), KIT = window.mathabaShareKit, { esc, ar } = KIT;
const got = {}, J = (f) => (got[f] ??= fetch(new URL(f, DATA)).then((r) => { if (!r.ok) throw new Error(f); return r.json(); }).catch((e) => { delete got[f]; throw e; }));
const RWN = { 1: 'حفص', 6: 'شعبة', 3: 'البزي', 4: 'الدوري', 7: 'السوسي', 2: 'قالون', 5: 'ورش' };
const MKN = { م: 'وقف لازم', لا: 'وقف ممنوع', ج: 'وقف جائز', صلى: 'الوصل أولى', قلى: 'الوقف أولى', '∴': 'تعانق الوقف', صه: 'وقف الهبطي' };
const num = (t) => String(t ?? '').replace(/\d/g, (d) => '٠١٢٣٤٥٦٧٨٩'[d]);
const died = (b) => (b.death ? ` (ت ${ar(b.death)}هـ)` : '');
const uniq = (xs) => [...new Set(xs)];
// مصطلح الكتاب الموافق للحكم المنقول، كما في صفحة الوقف في مرقوم (waqf.html)
const termOf = (b, g) => { const ts = b.guide?.terms || []; return ts.find((t) => t.m.includes(g)) || ts.find((t) => t.m.some((x) => x.length > 1 && g.includes(x))); };

/** صفوف آية أو كلمة: [{s, a, t, e: أحكام الكتب, m: علامات المصاحف, end}] */
async function rowsOf(key) {
  const [s, a, w] = key.split(':').map(Number), [d, T] = await Promise.all([J(`waqf/${s}.json`), J('waqf-table.json').catch(() => null)]);
  const ids = w ? [d.k?.[key]] : Object.keys(d.k || {}).filter((k) => k.startsWith(`${s}:${a}:`)).sort((x, y) => x.split(':')[2] - y.split(':')[2]).map((k) => d.k[k]);
  const at = new Map((T?.rows || []).filter((r) => r[1] === s && r[2] === a).map((r) => [r[0], r]));
  return ids.filter((i) => d.w[i]?.length).map((i) => { const m = at.get(i)?.[5] || []; return { s, a, t: d.ctx[i]?.[3] || at.get(i)?.[4] || '', e: d.w[i], m: m.map((v) => (v == null ? null : v.split(' ').filter((x) => x && x !== '۝'))), end: m.map((v) => (v || '').includes('۝')) }; });
}

export async function open(q, kind) {
  const [W, M, T] = await Promise.all([J('waqf.json'), J('meta.json'), J('waqf-table.json').catch(() => ({ riwayat: [] }))]);
  const x = typeof q === 'string' ? { rows: await rowsOf(q), word: q.split(':').length > 2 } : q, rows = x.rows;
  if (!rows.length) throw new Error('empty');
  const S = (n) => M.surahs[n - 1].name, { s, a } = rows[0], one = rows.every((r) => r.s === s && r.a === a), ay = one ? { s, a } : null;
  const at = one ? `سورة ${S(s)}، الآية ${ar(a)}` : x.sub || '', has = new Set(rows.flatMap((r) => r.e.map((e) => e.b)));
  const books = W.books.filter((b) => has.has(b.key)).sort((p, r) => (p.death || 1e4) - (r.death || 1e4)), bk = Object.fromEntries(books.map((b) => [b.key, b]));
  const items = [
    ...books.map((b) => ({ g: 'الكتب', k: 'b', id: b.key, name: b.short, note: b.death ? `ت ${ar(b.death)}هـ` : '', on: !x.books || x.books.includes(b.key) })),
    ...T.riwayat.map((r, i) => ({ g: 'علامات المصاحف', k: 'm', id: r, i, name: `مصحف ${RWN[r]}`, on: (x.rw || [1]).includes(r) })),
    { g: 'يضاف إليها', k: 'x', id: 'terms', name: 'المصطلحات الواردة وتعريفها', on: true },
    { g: 'يضاف إليها', k: 'x', id: 'quotes', name: 'نصوص الكتب بلفظها', on: kind === 'pdf' && rows.length <= 12 },
  ];
  if (!items.some((i) => i.k === 'b' && i.on)) items.forEach((i) => { if (i.k === 'b') i.on = true; });
  const url = `${KIT.urlOf(null)}مرقوم/waqf.html${one ? `#${s}:${a}` : ''}`;
  // ما اختاره القارئ: الأحكام والعلامات والمصطلحات الواردة فيه وحده
  const chosen = () => {
    const on = (k) => items.filter((i) => i.k === k && i.on), bs = on('b').map((i) => bk[i.id]), ms = on('m'), add = new Set(on('x').map((i) => i.id));
    const list = rows.map((r) => ({ ...r, by: bs.map((b) => [b, r.e.filter((e) => e.b === b.key)]).filter(([, es]) => es.length), mk: ms.map((m) => [m, r.m[m.i], r.end[m.i]]).filter(([, v]) => v != null) }))
      .filter((r) => r.by.length || r.mk.some(([, v]) => v.length));
    const terms = [], lack = [];
    for (const b of bs) {
      const gs = uniq(list.flatMap((r) => r.by.filter(([y]) => y === b).flatMap(([, es]) => es.map((e) => e.g)))), ts = uniq(gs.map((g) => termOf(b, g)).filter(Boolean)), no = gs.filter((g) => !termOf(b, g));
      if (ts.length) terms.push([b, ts]); if (no.length) lack.push([b, no]);
    }
    return { list, bs: bs.filter((b) => list.some((r) => r.by.some(([y]) => y === b))), add, terms, lack, signs: uniq(list.flatMap((r) => r.mk.flatMap(([, v]) => v))) };
  };
  const lackOf = (l) => l.map(([b, gs]) => `${b.short} (${gs.join('، ')})`).join('، ');
  const name = x.word ? `الوقف على ﴿${rows[0].t}﴾` : 'مقارنة الوقف والابتداء';

  if (kind === 'pdf') {
    return window.mathabaMalaf({ pick: { items }, url, build: async () => {
      const c = chosen(), parts = [];
      const head = (r) => (x.word ? '' : `<h4><span class="q">﴿${esc(r.t)}﴾</span>${one ? '' : ` <small>${esc(S(r.s))} ${ar(r.a)}</small>`}</h4>`);
      const sign = (v, end) => (v.length ? `<td><b>${v.map(esc).join('، ')}</b></td><td class="muted">${[...v.map((k) => esc(MKN[k] || '')), ...(end ? ['رأس آية'] : [])].join('، ')}</td>` : `<td>لا علامة</td><td class="muted">${end ? 'رأس آية' : '—'}</td>`);
      parts.push({ t: 'الأحكام', html: c.list.map((r) => `${head(r)}<table>${r.by.map(([b, es]) => `<tr><td><b>${esc(b.short)}</b> <small>${died(b).trim()}</small></td><td>${uniq(es.map((e) => e.g)).map(esc).join('، ')}</td><td class="muted">${uniq(es.map((e) => num(e.l))).map(esc).join('، ')}</td></tr>`).join('')
        }${r.mk.map(([m, v, end]) => `<tr><td>${esc(m.name)}</td>${sign(v, end)}</tr>`).join('')}</table>`).join('') || '<p>لا أحكام فيما اخترته.</p>' });
      if (c.add.has('quotes') && c.bs.length) parts.push({ t: 'نصوص الكتب', html: c.list.filter((r) => r.by.length).map((r) => head(r) + r.by.map(([b, es]) => es.map((e) => `<p><b>${esc(b.short)}:</b> «${esc(e.q)}»</p><p class="muted">${esc(b.title)}، ${esc(num(e.l))}</p>`).join('')).join('')).join('') });
      if (c.add.has('terms') && (c.terms.length || c.lack.length || c.signs.length)) parts.push({ t: 'المصطلحات الواردة', html: c.terms.map(([b, ts]) => `<h4>عند ${esc(b.short)}</h4>${ts.map((t) => `<p><b>${esc(t.k)}${t.name ? ` (${esc(t.name)})` : ''}:</b> «${esc(t.q)}»</p><p class="muted">${esc(b.title)}، ${esc(num(t.l))}</p>`).join('')}`).join('')
        + (c.signs.length ? `<h4>علامات المصاحف</h4><p>${c.signs.map((k) => `${esc(k)}: ${esc(MKN[k] || '')}`).join('، ')}.</p>` : '')
        + (c.lack.length ? `<p class="muted">ألفاظ لم يُنقل بعدُ تعريفها من كتبها: ${esc(lackOf(c.lack))}.</p>` : '') });
      return { kicker: x.word ? 'مقارنة الوقف والابتداء' : '', title: name, cls: 'wq', sub: at, ay, url, parts, src: c.bs.map((b) => `${b.title}، ${b.author}${died(b)}`), file: `الوقف والابتداء ${one ? `${S(s)} ${ar(a)}` : at}` };
    } });
  }

  // البطاقة: لكل كلمة الأحكام مجموعةً، كل حكم ومن قال به
  const f = { ay, url, plain: true, text: '', groups: items };
  f.compose = () => {
    const c = chosen(), out = [];
    for (const r of c.list) {
      const g = new Map(); r.by.forEach(([b, es]) => uniq(es.map((e) => e.g)).forEach((v) => g.set(v, [...(g.get(v) || []), b.short])));
      r.mk.forEach(([m, v]) => v.forEach((k) => { const n = `علامة «${k}»`; g.set(n, [...(g.get(n) || []), m.name]); }));
      out.push([`الوقف على ﴿${r.t}﴾${one ? '' : ` ${S(r.s)} ${ar(r.a)}`}`, ...[...g].map(([v, bs]) => `${v}: ${bs.join('، ')}`)].join('\n'));
      if (c.add.has('quotes')) r.by.forEach(([b, es]) => es.forEach((e) => out.push(`${b.short}: «${e.q}»`)));
    }
    if (c.add.has('terms')) {
      const l = c.terms.flatMap(([b, ts]) => ts.map((t) => `${t.k} عند ${b.short}: «${t.q}»`));
      if (c.signs.length) l.push(`علامات المصاحف: ${c.signs.map((k) => `«${k}» ${MKN[k] || ''}`).join('، ')}`);
      if (c.lack.length) l.push(`لم يُنقل تعريفه بعد: ${lackOf(c.lack)}`);
      if (l.length) { l[0] = `المصطلحات الواردة\n${l[0]}`; out.push(...l); f.brk = out.length - l.length; } else f.brk = -1;
    } else f.brk = -1;
    f.cite = c.bs.map((b) => `${b.title}، ${b.short}، ${uniq(c.list.flatMap((r) => r.by.filter(([y]) => y === b).flatMap(([, es]) => es.map((e) => num(e.l).replace('/', '/\u2060'))))).slice(0, 3).join(' و')}`).join('؛ ');
    return out.length ? out : ['لا أحكام فيما اخترته.'];
  };
  f.toPDF = () => open(q, 'pdf');
  window.mathabaShareOpen(f);
  return null;
}
