#!/usr/bin/env python3
"""تجربة: توقيت كل كلمة في تلاوات mp3quran بالمحاذاة الآلية (ctc-forced-aligner، نموذج MMS متعدد اللغات).

لكل رواية من الروايات السبع التي نصها في «مرقوم» تُحاذى كل المصاحف المرتلة لها في mp3quran (ويُقدَّم الحصري)،
ويُنزَّل ملف السورة، ويُحاذى بنص الرواية نفسها كلمةً كلمة (البسملة داخلة)، ونجمة في الطرفين تبتلع
الاستعاذة وما بعد الختم. النتيجة data/word_timings/<sss>.json:
  {read: {reciter, qari, rawi, words: {س:آ:ك: [بداية، نهاية] بالمللي ثانية}}}

الاستعمال: python3 scripts/align_words.py <مجلد مرقوم> <رقم السورة>
يحتاج شبكة وffmpeg وtorch؛ يُشغَّل في GitHub Actions (.github/workflows/align.yml).
"""
import json, os, re, subprocess, sys, tempfile, urllib.request

API = 'https://www.mp3quran.net/api/v3'
LIMIT = int(os.environ.get('ALIGN_LIMIT', '400'))  # أقصى عدد مصاحف لكل رواية
# الرواية: (القارئ، الراوي، رقم مصحفها في مرقوم، رقم الرواية في mp3quran)
RIWAYAT = [('عاصم', 'حفص', 1, [1]), ('نافع', 'قالون', 2, [5]), ('نافع', 'ورش', 5, [2, 18]),
           ('ابن كثير', 'البزي', 3, [4]), ('أبو عمرو', 'الدوري', 4, [13]), ('أبو عمرو', 'السوسي', 7, [7]),
           ('عاصم', 'شعبة', 6, [15])]


def get(url):
    req = urllib.request.Request(url, headers={'User-Agent': 'maknaz-build'})
    with urllib.request.urlopen(req, timeout=60) as r:
        return r.read()


def bare(t):
    # حروف الكلمة وحدها: صور ألف الوصل ألف، وتُحذف علامات الضبط والوقف
    t = re.sub('[ࡰ-ࢇٱ]', 'ا', t)
    t = t.replace('ى', 'ي').replace('ۥ', '').replace('ۦ', '')
    return re.sub('[^ء-ي]', '', t)


def words_of(marqum, s):
    """كلمات السورة بمعرّفها (العدّ الكوفي) ونصها في كل مصحف."""
    out, a, w, cur = [], 1, 0, 0
    for n in range(1, 605):
        d = json.load(open(os.path.join(marqum, 'web', 'data', 'v2', f'{n}.json'), encoding='utf-8'))
        for L in d['l']:
            if L['t'] == 's': cur = L['s']; continue
            if L['t'] != 'a' or cur != s: continue
            for x in L['k']:
                if 'm' in x or not x.get('h'): continue
                w += 1
                out.append({'k': f'{s}:{a}:{w}', 'h': x['h'], 't': x.get('t') or {}})
                if '6' in (x.get('e') or {}): a += 1; w = 0
        if cur > s: break
    return out


def main():
    marqum, s = sys.argv[1], int(sys.argv[2])
    from ctc_forced_aligner import (load_audio, load_alignment_model, generate_emissions, preprocess_text,
                                    get_alignments, get_spans, postprocess_results)
    import torch
    words = words_of(marqum, s)
    print(f'السورة {s}: {len(words)} كلمة')
    reciters = json.loads(get(f'{API}/reciters?language=ar'))['reciters']
    model, tok = load_alignment_model('cpu', dtype=torch.float32)
    result = {}
    for qari, rawi, ed, rws in RIWAYAT:
        cands = [(rc, m) for rc in reciters for m in rc['moshaf']
                 if m.get('rewaya_id') in rws and str(s) in str(m.get('surah_list', '')).split(',') and 'مرتل' in m['name']]
        cands.sort(key=lambda x: ('الحصري' not in x[0]['name'], x[1]['id']))
        if not cands: print(f'لا مصحف لرواية {rawi}'); continue
        text = ' '.join(bare(x['t'].get(str(ed), x['h']) if ed != 1 else x['h']) or 'ا' for x in words)
        toks, text_st = preprocess_text(text, romanize=True, language='ara')
        # كل المصاحف المرتلة لهذه الرواية، ليسمع القارئ الكلمة بصوت الشيخ الذي يختاره
        for rc, m in cands[:LIMIT]:
            try:
                with tempfile.TemporaryDirectory() as tmp:
                    mp3 = os.path.join(tmp, 'a.mp3')
                    open(mp3, 'wb').write(get(f"{m['server']}{s:03d}.mp3"))
                    wav = os.path.join(tmp, 'a.wav')
                    subprocess.run(['ffmpeg', '-loglevel', 'error', '-y', '-i', mp3, '-ac', '1', '-ar', '16000', wav], check=True)
                    audio = load_audio(wav, model.dtype, model.device)
                    em, stride = generate_emissions(model, audio, batch_size=4)
                    segs, scores, blank = get_alignments(em, toks, tok)
                    spans = get_spans(toks, segs, blank)
                    ts = postprocess_results(text_st, spans, stride, scores)
            except Exception as e:
                print(f"{rawi} ({rc['name'].strip()}، {m['id']}): تعذّر ({e})"); continue
            ts = [x for x in ts if x['text'] != '<star>']
            if len(ts) != len(words):
                print(f"{rawi} ({rc['name'].strip()}): عدد الكلمات {len(ts)} لا {len(words)}، يُترك"); continue
            result[str(m['id'])] = {'reciter': rc['name'].strip(), 'qari': qari, 'rawi': rawi, 'server': m['server'],
                                    'words': {x['k']: [round(t['start'] * 1000), round(t['end'] * 1000)] for x, t in zip(words, ts)}}
            print(f"{rawi} ({rc['name'].strip()}، {m['id']}): تمت")
    os.makedirs('data/word_timings', exist_ok=True)
    with open(f'data/word_timings/{s:03d}.json', 'w', encoding='utf-8') as f:
        json.dump(result, f, ensure_ascii=False, separators=(',', ':'))
    print(f'المجموع: {len(result)} مصحفًا')


if __name__ == '__main__':
    main()
