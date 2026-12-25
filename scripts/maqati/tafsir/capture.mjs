// لقطات صفحات فسر للمقطع: node capture.mjs  (NODE_USE_ENV_PROXY=1 خلف وسيط)
import { createRequire } from 'node:module';
const { chromium } = createRequire(import.meta.url)('playwright');
const OUT = new URL('./shots/', import.meta.url).pathname, SITE = 'https://mathaba.aaas.sa/فسر/';
const b = await chromium.launch();
const ctx = async (w, h, mobile) => {
  const c = await b.newContext({ viewport: { width: w, height: h }, deviceScaleFactor: 2, isMobile: mobile, hasTouch: mobile, locale: 'ar' });
  // نصوص التفاسير تُجلب من jsDelivr؛ وحيث حُجب تُجلب النسخة نفسها من المستودع
  await c.route(/cdn\.jsdelivr\.net\/gh\/spa5k\/tafsir_api@/, async (r) => {
    const m = r.request().url().match(/tafsir_api@([^/]+)\/(.*)/);
    const x = await fetch(`https://raw.githubusercontent.com/spa5k/tafsir_api/${m[1]}/${m[2]}`).catch(() => null);
    return x?.ok ? r.fulfill({ status: 200, contentType: 'application/json', headers: { 'access-control-allow-origin': '*' }, body: await x.text() }) : r.abort();
  });
  return c;
};
const wait = (p, ms) => p.waitForTimeout(ms);
const jobs = {
  async ayah() {
    const p = await (await ctx(390, 800, true)).newPage();
    await p.goto(SITE + 'آية/108/1/'); await wait(p, 2500);
    await p.getByText('كتب التفسير', { exact: true }).last().click(); await wait(p, 2500);
    await p.screenshot({ path: OUT + 'ayah.png' });
  },
  async compare() {
    const p = await (await ctx(901, 1100, false)).newPage();
    await p.goto(SITE + 'آية/108/1/?k=ar-tafsir-al-tabari'); await wait(p, 2500);
    await p.getByText('كتب التفسير', { exact: true }).last().click(); await wait(p, 2000);
    await p.locator('[data-act="compare"]').first().click(); await wait(p, 2000);
    await p.locator('.ku-books [data-book="tafsir-al-mawardi"]').first().click(); await wait(p, 2000);
    const y = (await p.locator('.kutub').boundingBox()).y + (await p.evaluate(() => scrollY));
    await p.screenshot({ path: OUT + 'compare.png', fullPage: true, clip: { x: 0, y: y - 14, width: 901, height: 1000 } });
  },
  async library() {
    const c = await ctx(390, 800, true), p = await c.newPage();
    await p.goto(SITE + 'تفسير/ar-tafsir-as-saadi/#108/1'); await wait(p, 4000);
    await p.screenshot({ path: OUT + 'read.png', fullPage: true, clip: { x: 0, y: 0, width: 390, height: 1500 } });
    await p.goto(SITE + 'المكتبة/'); await wait(p, 2500);
    await p.screenshot({ path: OUT + 'library.png', fullPage: true, clip: { x: 0, y: 0, width: 390, height: 2400 } });
    console.log('last', await p.locator('#tf-last').innerText(), '|', (await p.locator('.tf-shelf h3').allInnerTexts()).join(' / '));
  },
};
await Promise.all(Object.entries(jobs).map(([k, f]) => f().catch((e) => console.log(k, e.message.slice(0, 300)))));
await b.close();
