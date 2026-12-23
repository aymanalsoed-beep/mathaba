// تعاهد: المتشابه اللفظي لمصحف تعاهد في ملف واحد (يُجلب حين يشغّل القارئ عرض المتشابهات): /تعاهد/متشابه.json
// مادته وتركيبه في packages/mushaf/lib/mutashabih.ts، ويشاركه فيها فسر.
import { ayahText, surahs } from '../../../packages/mushaf/lib/data';
import { buildMutashabih } from '../../../packages/mushaf/lib/mutashabih';

export function GET() {
  const out = buildMutashabih({ root: process.cwd(), ayahText, surahs });
  return new Response(JSON.stringify(out), { headers: { 'Content-Type': 'application/json; charset=utf-8' } });
}
