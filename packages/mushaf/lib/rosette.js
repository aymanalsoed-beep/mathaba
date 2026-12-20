// شعار مثابة (رأس الآية المعتمد لمرقوم، public/brand/mathaba.svg) في استعمالاته الحية، بلا تغيير في شكله:
// - hizbRing(lit): الشعار وأسنانه الستون على عدد الأحزاب، يضيء منها ما قرأه القارئ (lit(i) لكل حزب ١–٦٠).
//   الأسنان بترتيبها في الملف: الأول (الذهبي) في الأعلى ثم مع عقارب الساعة.
// - loader(): مؤشر التحميل: الأسنان تضيء واحدًا بعد واحد (CSS في public/brand/yumn.css، .mth-load).
import ROS_RAW from '../../../public/brand/mathaba.svg?raw';

const ROS_GOLD = '#E9B44C';
let rosI = 0;

// الشعار وأحزابه: الحزب المقروء ذهبي، وغيره باهت
export function hizbRing(lit, { size = 96, label = '' } = {}) {
  rosI = 0;
  const svg = ROS_RAW.replace(/<line [^>]*><\/line>/g, (l) => {
    const h = ++rosI; // ١–٦٠
    return lit(h) ? l.replace(/stroke="#[0-9A-Fa-f]{6}"/, `stroke="${ROS_GOLD}"`)
      : l.replace('<line ', '<line opacity=".28" ');
  });
  return `<span class="mth-ring" role="img" aria-label="${label}" style="--s:${size}px">${svg.replace('<svg ', `<svg width="${size}" height="${size}" aria-hidden="true" `)}</span>`;
}

// مؤشر التحميل
export function loader(text = '') {
  rosI = 0;
  const svg = ROS_RAW.replace(/<line [^>]*><\/line>/g, (l) => l.replace('<line ', `<line style="--i:${rosI++}" `));
  return `<span class="mth-load" role="status">${svg.replace('<svg ', '<svg width="44" height="44" aria-hidden="true" ')}${text ? `<span>${text}</span>` : ''}</span>`;
}

// الأحزاب التي قُرئت كاملة من صفحات مقروءة (مجموعة أرقام صفحات)، بحسب بدايات الأحزاب في مصحف المدينة
export function hizbsRead(pagesDone, hizbStart) {
  const out = new Set();
  for (let h = 1; h <= 60; h++) {
    const a = hizbStart[h], b = h < 60 ? hizbStart[h + 1] - 1 : 604;
    let all = true;
    for (let p = a; p <= b; p++) if (!pagesDone.has(p)) { all = false; break; }
    if (all) out.add(h);
  }
  return out;
}
