// شجرة الأسانيد من «النشر» (data/isnad/nashr.json)، يقرؤها مكنز (#isnad) وصفحات أعلام.
import data from '../../../data/isnad/nashr.json';
export const GET = () => new Response(JSON.stringify(data), { headers: { 'content-type': 'application/json' } });
