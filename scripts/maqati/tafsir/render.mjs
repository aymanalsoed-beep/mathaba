// يصيّر المقطع: node render.mjs <ناتج.mp4> [صوت]   |  لقطات فحص: node render.mjs --stills <مجلد> <ثانية>...
import { createRequire } from 'node:module';
import { spawn } from 'node:child_process';
import http from 'node:http'; import fs from 'node:fs'; import path from 'node:path';
const { chromium } = createRequire(import.meta.url)('playwright');
const HERE = import.meta.dirname, ROOT = path.resolve(HERE, '../../..'), FPS = 30, N = 4;
const MIME = { '.html': 'text/html', '.svg': 'image/svg+xml', '.png': 'image/png', '.json': 'application/json' };
const srv = http.createServer((q, r) => {
  const f = path.join(ROOT, path.normalize(decodeURIComponent(q.url.split('?')[0])));
  fs.readFile(f, (e, d) => { r.writeHead(e ? 404 : 200, { 'content-type': MIME[path.extname(f)] ?? 'application/octet-stream' }); r.end(e ? '' : d); });
}).listen(0, '127.0.0.1');
await new Promise((r) => srv.on('listening', r));
const b = await chromium.launch();
const open = async () => {
  const p = await b.newPage({ viewport: { width: 720, height: 1280 }, deviceScaleFactor: 1.5 });
  p.on('pageerror', (e) => console.log('خطأ', e.message)); p.on('response', (r) => r.status() > 399 && !r.url().includes('favicon') && console.log(r.status(), r.url()));
  await p.goto(`http://127.0.0.1:${srv.address().port}/scripts/maqati/tafsir/index.html`);
  return [p, await p.evaluate(() => boot())];
};
const [out, ...rest] = process.argv.slice(2);
if (out === '--stills') {
  const [p, d] = await open(); console.log('المدة', d);
  for (const t of rest.slice(1)) { await p.evaluate((t) => seek(t), +t); await p.screenshot({ path: path.join(rest[0], `t${t.padStart(5, '0')}.png`) }); }
} else {
  const pages = await Promise.all(Array.from({ length: N }, open)), total = Math.round(pages[0][1] * FPS);
  const enc = (i) => { // كل صفحة تصيّر قطعة متصلة، ثم تُضم القطع
    const f = `${out}.${i}.mp4`, x = spawn('ffmpeg', ['-v', 'error', '-y', '-f', 'image2pipe', '-c:v', 'mjpeg', '-r', FPS, '-i', '-', '-vf', 'scale=out_color_matrix=bt709:out_range=tv', '-c:v', 'libx264', '-crf', '18', '-preset', 'veryfast', '-pix_fmt', 'yuv420p', '-colorspace', 'bt709', '-color_primaries', 'bt709', '-color_trc', 'bt709', f], { stdio: ['pipe', 'inherit', 'inherit'] });
    return [f, x, new Promise((r, j) => x.on('close', (c) => (c ? j(new Error('ffmpeg ' + c)) : r())))];
  };
  const parts = await Promise.all(pages.map(async ([p], i) => {
    const [f, x, done] = enc(i);
    for (let n = Math.floor(total * i / N); n < Math.floor(total * (i + 1) / N); n++) {
      await p.evaluate((t) => seek(t), n / FPS);
      const buf = await p.screenshot({ type: 'jpeg', quality: 95 });
      if (!x.stdin.write(buf)) await new Promise((r) => x.stdin.once('drain', r));
    }
    x.stdin.end(); await done; return f;
  }));
  fs.writeFileSync(out + '.txt', parts.map((f) => `file '${path.resolve(f)}'`).join('\n'));
  const audio = rest[0] ? ['-i', rest[0], '-c:a', 'aac', '-b:a', '160k'] : [];
  await new Promise((r, j) => spawn('ffmpeg', ['-v', 'error', '-y', '-f', 'concat', '-safe', '0', '-i', out + '.txt', ...audio, '-c:v', 'copy', '-movflags', '+faststart', out], { stdio: 'inherit' }).on('close', (c) => (c ? j(new Error('ffmpeg ' + c)) : r())));
  for (const f of [...parts, out + '.txt']) fs.unlinkSync(f);
  console.log(total, 'إطارًا', out);
}
await b.close(); srv.close();
