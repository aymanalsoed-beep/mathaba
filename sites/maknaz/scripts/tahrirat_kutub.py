#!/usr/bin/env python3
"""كتب التحريرات بنصوصها الكاملة (data/tahrirat/kutub/<id>.txt): يقرؤها build_site.py ويفرّقها أقسامًا، ويفحصها هذا الملف.
الصيغة:
  == القسم                       قسم من الكتاب؛ والكتاب بلا أقسام يُقسم على السور بأول موضع في كل فقرة
  @ مواضع | الصفحة | العنوان      المواضع «سورة:آية» أو «من-إلى» يفصل بينها «;»، أو «-» لما لا يخص آية
  ~ صدر *** عجز                  بيت          § عنوان داخل الفقرة          ⟦٧٨⟧ أول الصفحة المطبوعة
وسائر الأسطر فقرات بلفظ الكتاب.
  python3 -I scripts/tahrirat_kutub.py          يفحص"""
import pathlib, re, sys
here = pathlib.Path(__file__).resolve().parent.parent
D = here / 'data' / 'tahrirat' / 'kutub'
WORKS = [
    {'id': 'badai', 'marja': 'tayyiba', 'status': 'draft', 'title': 'بدائع البرهان', 'full': 'بدائع البرهان شرح عمدة العرفان في وجوه القرآن',
     'author': 'مصطفى بن عبد الرحمن الإزميري', 'death': 1156, 'url': 'https://goldenshamela.com/book/27000',
     'about': 'شرح الإزميري على كتابه «عمدة العرفان»: يعدّ في كل موضع ما يصح من الأوجه مركبًا، ويعزو كل وجه إلى كتبه وطرقه، ويذكر ما يمتنع وسببه.',
     'page_note': 'ترقيم النسخة الإلكترونية لا يوافق المطبوع، فالعزو بالسورة والموضع'},
    {'id': 'fath', 'marja': 'sd', 'status': 'draft', 'title': 'الفتح الرحماني', 'full': 'الفتح الرحماني شرح كنز المعاني بتحرير حرز الأماني',
     'author': 'سليمان الجمزوري', 'death_text': 'كان حيًّا ١٢٠٨هـ', 'editor': 'عبد الرازق علي إبراهيم موسى',
     'url': 'https://aljam3.com/ar/16326',
     'about': 'نظم الجمزوري «كنز المعاني» وشرحه عليه: ما قيّد به المحررون إطلاق الشاطبية من الأوجه. النص شرح المؤلف وحده بلا حواشي المحقق، والنظم كاملًا في آخره.'},
    {'id': 'dabba', 'marja': 'sd', 'status': 'draft', 'title': 'شرح إتحاف البرية', 'full': 'مختصر بلوغ الأمنية شرح إتحاف البرية بتحريرات الشاطبية',
     'author': 'علي بن محمد الضباع', 'death': 1380, 'editor': 'عمر بن مالم أبه بن حسن بن عبد القادر', 'url': 'https://aljam3.com/ar/16390',
     'about': 'شرح الضباع على نظم حسن خلف الحسيني «إتحاف البرية»: ما قيّد به المحررون إطلاق الشاطبية، على الأصول ثم الفرش. النص كلام الشارح بلا حواشي المحقق.',
     'page_note': 'ص طبعة أضواء السلف ١٤٢٨هـ/٢٠٠٧م'},
    {'id': 'khaliji', 'marja': 'sd', 'status': 'draft', 'title': 'حل المشكلات', 'full': 'حل المشكلات وتوضيح التحريرات في القراءات',
     'author': 'محمد بن عبد الرحمن الخليجي', 'death': 1389, 'editor': 'عمر بن مالم أبه المراطي', 'url': 'https://aljam3.com/ar/16253',
     'about': 'يتتبع الخليجي مواضع التحرير من طريق الشاطبية والدرة على السور، ثم التكبير وجمع سور الختم. النص كلام المؤلف بلا حواشي المحقق، ولم تُنقل فصوله في تاريخ المصحف والأحرف السبعة والرسم (ص٢٣–٣٢ وص٤٢–٤٥) لأنها خارج التحريرات.',
     'page_note': 'ص طبعة أضواء السلف ١٤٢٨هـ/٢٠٠٧م'},
    {'id': 'tanqih', 'marja': 'tayyiba', 'status': 'draft', 'title': 'شرح تنقيح فتح الكريم', 'full': 'شرح تنقيح فتح الكريم في تحرير أوجه القرآن العظيم',
     'author': 'أحمد عبد العزيز الزيات', 'death': 1424, 'url': 'https://aljam3.com/ar/16075',
     'about': 'نظم الزيات الذي نقّح به تحريرات شيخه المتولي في «فتح الكريم»، وشرحه عليه: قواعد الأزرق وحمزة، ثم ما يمتنع ويتعين من الأوجه على السور، وفي آخره تطبيقات للأزرق وحمزة.',
     'page_note': 'ص طبعة ١٤١٨هـ/١٩٩٧م'},
    {'id': 'rawd', 'marja': 'tayyiba', 'status': 'draft', 'title': 'الروض النضير', 'full': 'الروض النضير في تحرير أوجه الكتاب المنير',
     'author': 'محمد بن أحمد المتولي', 'death': 1313, 'editor': 'خالد حسن أبو الجود', 'url': 'https://aljam3.com/ar/16616',
     'about': 'شرح المتولي على نظمه «فتح الكريم»: يعدّ الأوجه في كل موضع ويعزوها إلى كتبها وطرقها. النص كلام المؤلف بلا حواشي المحقق، ولم تُنقل نبذة ختم القرآن في آخره (ص٥٩٢–٥٩٥) لأنها خارج التحريرات.'},
    {'id': 'azw', 'marja': 'tayyiba', 'status': 'draft', 'title': 'عزو الطرق', 'full': 'عزو الطرق',
     'author': 'محمد بن أحمد المتولي', 'death': 1313, 'url': 'https://goldenshamela.com/book/23491',
     'about': 'نظم المتولي في ١١٢٨ بيتًا: يعزو كل وجه من أوجه الطيبة إلى الكتب والطرق التي جاء منها، على الأبواب ثم السور.',
     'page_note': 'ترقيم النسخة الإلكترونية لا يوافق المطبوع، فالعزو بالباب والسورة'},
    {'id': 'mazzahi', 'marja': 'tayyiba', 'status': 'draft', 'title': 'رسالة المزاحي في أوجه آخر القرآن', 'full': 'رسالة في جميع الأوجه من طريق الطيبة من أول سورة والضحى إلى آخر القرآن',
     'author': 'سلطان بن أحمد المزاحي', 'death': 1075, 'url': 'https://goldenshamela.com/book/28709',
     'about': 'يجمع المزاحي الأوجه بين كل سورتين من آخر الليل إلى أول البقرة، مع التكبير والتهليل والتحميد، ويرتب الجمع بينها.',
     'page_note': 'ترقيم النسخة الإلكترونية، والأرقام بين القوسين أوراق المخطوط'},
    {'id': 'qawaid', 'marja': 'tayyiba', 'status': 'draft', 'title': 'شرح مختصر قواعد التحرير', 'full': 'شرح مختصر قواعد التحرير لطيبة النشر',
     'author': 'محمد بن محمد بن جابر المصري', 'url': 'https://goldenshamela.com/book/23446',
     'about': 'نظم في ٤٠٣ أبيات وشرحه لناظمه، يذكر الوجه الممنوع أو المتعين لكل قارئ وراوٍ، ويترك ما وافق إطلاق الطيبة.',
     'page_note': 'ترقيم النسخة الإلكترونية لا يوافق المطبوع، فالعزو بأرقام الأبيات'},
]


def refs(t):
    return [[[int(n) for n in x.split(':')] for x in (r.split('-') * 2)[:2]] for r in t.split(';')] if t != '-' else []


def parse(f):
    """أقسام الكتاب [{t, s?, items: [{r, p, t, x}]}]؛ s رقم السورة إن قُسم على السور."""
    secs, it, named = [], None, False
    for n, l in enumerate(f.read_text(encoding='utf-8').splitlines(), 1):
        l = l.strip()
        if not l or l.startswith('#'): continue
        if l.startswith('== '):
            named = True; secs.append({'t': l[3:], 'items': []})
        elif l.startswith('@'):
            ref, page, title = [x.strip() for x in l[1:].split('|')]
            it = {'r': refs(ref), 'p': page, 't': title, 'x': []}
            s = it['r'][0][0][0] if it['r'] else 0
            if named: sec = secs[-1]
            else:  # على السور: ما لا يخص آية يتبع ما قبله، وما رجع إلى سورة سابقة يلحق بها
                sec = (secs[-1] if secs and not s else next((x for x in secs if x['s'] == s), None))
                if not sec: secs.append(sec := {'s': s, 'items': []})
            sec['items'].append(it)
        elif it is None: raise SystemExit(f'{f.name}:{n}: نص قبل أول موضع')
        else: it['x'].append(l)
    return secs


def books():
    for w in WORKS:
        yield w, parse(D / f"{w['id']}.txt")


if __name__ == '__main__':
    ayat = {tuple(map(int, l.split('\t', 1)[0].split(':')[:2]))
            for l in (here.parent.parent / 'data/core/words.tsv').read_text(encoding='utf-8').splitlines()[1:]}
    err = []
    for w, secs in books():
        its = [it for x in secs for it in x['items']]
        for it in its:
            at = f"{w['id']} «{it['t']}» ص{it['p']}"
            if not it['x']: err.append(f'{at}: بلا نص')
            for a, b in it['r']:
                if tuple(a) not in ayat or tuple(b) not in ayat or a > b: err.append(f'{at}: موضع غير صحيح {a} {b}')
            for l in it['x']:
                if l[0] == '~' and l.count('***') > 1: err.append(f'{at}: بيت غير صحيح {l}')
        print(f"{w['id']}: {len(secs)} قسمًا، {len(its)} موضعًا، {sum(len(it['r']) for it in its)} مرجعًا إلى الآيات")
    print('\n'.join(err) or 'كتب التحريرات: لا أخطاء')
    sys.exit(1 if err else 0)
