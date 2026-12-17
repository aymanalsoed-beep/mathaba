// بطاقة الآية المصوّرة: نص الآية بخط حفص (مجمع الملك فهد) على خلفية من ثلاث، مع اسم السورة ورقم الآية واسم «مثابة».
// النص من ملفات أجزاء تعاهد (/تعاهد/ج/{j}.json: {صفحة: [[سورة، آية، نص]]})، والجزء من فهرس المصحف (/fihris.json).
// تُرسم في canvas وتُنزَّل PNG أو تُشارك.
export const THEMES = [
  { bg: ['#0F172A', '#1E293B'], ink: '#F8FAFC', sub: '#CBD5E1', line: '#C8A96B' },
  { bg: ['#FBF7EE', '#F3EAD7'], ink: '#1F2937', sub: '#6B7280', line: '#B08D57' },
  { bg: ['#0F766E', '#115E59'], ink: '#F0FDFA', sub: '#CCFBF1', line: '#F0FDFA' },
];
const AR = '٠١٢٣٤٥٦٧٨٩';
const ar = (n) => String(n).replace(/\d/g, (d) => AR[+d]);

let FX = null;
export async function ayahText(base, s, a, p) {
  FX ??= fetch(`${base}fihris.json`).then((r) => r.json()).catch(() => null);
  const fx = await FX;
  let j = 1; for (const x of fx?.j || []) if (x[1] <= p) j = x[0];
  const d = await fetch(`${base}تعاهد/ج/${j}.json`).then((r) => r.json()).catch(() => null);
  for (const rows of Object.values(d || {})) for (const r of rows) if (r[0] === s && r[1] === a) return r[2];
  return '';
}

let fontReady = null;
const loadFont = (url) => (fontReady ??= new FontFace('hafs-card', `url(${url})`).load().then((f) => { document.fonts.add(f); }).catch(() => {}));

// يقسم النص أسطرًا لا يزيد عرض الواحد منها على w
function wrap(ctx, text, w) {
  const out = []; let line = '';
  for (const word of text.split(/\s+/)) {
    const t = line ? `${line} ${word}` : word;
    if (ctx.measureText(t).width > w && line) { out.push(line); line = word; } else line = t;
  }
  if (line) out.push(line);
  return out;
}

export async function draw(canvas, { text, s, a, surah, theme = 0, fontUrl }) {
  await loadFont(fontUrl);
  const T = THEMES[theme] || THEMES[0], W = 1080, pad = 110, ctx = canvas.getContext('2d');
  const body = `${text} ﴿${ar(a)}﴾`;
  // أكبر خط تسعه البطاقة (من ٧٢ إلى ٣٤)، والطول يزيد إلى ١٩٢٠ للآيات الطوال
  let fs = 72, lines, lh;
  for (; fs >= 34; fs -= 2) {
    ctx.font = `${fs}px hafs-card, "Amiri Quran", serif`; ctx.direction = 'rtl';
    lines = wrap(ctx, body, W - pad * 2); lh = fs * 1.95;
    if (lines.length * lh + 420 <= 1920) break;
  }
  const H = Math.max(1080, Math.min(1920, Math.ceil(lines.length * lh + 420)));
  canvas.width = W; canvas.height = H;
  const g = ctx.createLinearGradient(0, 0, 0, H); g.addColorStop(0, T.bg[0]); g.addColorStop(1, T.bg[1]);
  ctx.fillStyle = g; ctx.fillRect(0, 0, W, H);
  ctx.strokeStyle = T.line; ctx.lineWidth = 3; ctx.strokeRect(40, 40, W - 80, H - 80);
  ctx.lineWidth = 1; ctx.strokeRect(54, 54, W - 108, H - 108);
  ctx.direction = 'rtl'; ctx.textAlign = 'center'; ctx.textBaseline = 'middle';
  ctx.fillStyle = T.sub; ctx.font = '600 38px Zain, "Noto Naskh Arabic", system-ui, sans-serif';
  ctx.fillText(`سورة ${surah}`, W / 2, 140);
  ctx.fillStyle = T.ink; ctx.font = `${fs}px hafs-card, "Amiri Quran", serif`;
  const top = (H - lines.length * lh) / 2 + lh / 2 + 20;
  lines.forEach((l, i) => ctx.fillText(l, W / 2, top + i * lh));
  ctx.fillStyle = T.sub; ctx.font = '700 40px "Noto Nastaliq Urdu", serif';
  ctx.fillText('مثابة', W / 2, H - 150);
  ctx.font = '28px Zain, system-ui, sans-serif';
  ctx.direction = 'ltr'; ctx.fillText(`${location.host}/${s}/${a}/`, W / 2, H - 95);
  return canvas;
}

export const toBlob = (canvas) => new Promise((r) => canvas.toBlob(r, 'image/png'));
