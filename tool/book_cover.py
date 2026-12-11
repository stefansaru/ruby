"""The paperback cover of a printed book for KDP, and the sheet of KDP's
settings for it (owner, 2026-12-10, TODO 307 and 308: "a pdf with the
exact sizes for KDP containing the cover", "generated together with the
books"; "a txt with the book settings, fields required, and what to fill
in").

The numbers are KDP's own, read from kdp.amazon.com on 2026-12-10
(output/kdp/kdp_facts_2026-12-10.md; docs/features/Books.md, "The cover"):

    cover width  = bleed + trim width + spine + trim width + bleed
    cover height = bleed + trim height + bleed
    bleed        = 0.125 in
    spine        = pages x 0.002347 in   (premium colour on white paper)

The books print in colour, and KDP offers A4 in premium colour only
(standard colour "is not available for the A4 paper size"), so the spine
is premium colour's; the US Letter cover (TRIM_IN['letter'], made when
make_book.py is asked for KDP Letter, TODO 202, 2026-12-10) keeps premium
colour so that both trims print alike. The cover is one PDF page of exactly that size, laid
out in HTML and printed by the same headless Chrome as the pages
(make_book.py): the back cover on the left, the spine, the front cover on
the right, the book's colours and fonts, the title page's picture. KDP's
own rules kept: text at least 0.25 in inside the trim (KDP asks 0.125),
spine text 0.0625 in from the spine's edges and only from 79 pages up, a
white box 2 x 1.2 in for KDP's barcode in the lower right of the back
cover, 0.25 in from the spine and the trim, nothing else in it; no crop
marks, no template, no colour profile, fonts embedded by Chrome. A second
file, the guide PNG, draws the trim, the spine, the safe margins and the
barcode box over the same cover for the eye; it is not for upload.

Proposed design, not approved: there is no cover and no final title yet
(TODO 49; the name "Ruby Detective Sudoku" is a working title).
"""

import os

IN = 25.4

# KDP's numbers (inches). The trim sizes as KDP states them, in inches,
# not the paper sizes the pages are laid out on (A4 is 8.27 x 11.69 in at
# KDP, 210.06 x 296.93 mm; ChatGPT and Gemini, 2026-12-10: compute the
# cover from KDP's inches so that it matches KDP's calculator exactly).
TRIM_IN = {'a4': (8.27, 11.69), 'letter': (8.5, 11.0)}
BLEED_IN = 0.125
SPINE_PER_PAGE_IN = {
    'premium_colour': 0.002347,
    'standard_colour': 0.002252,
    'bw_white': 0.002252,
    'bw_cream': 0.0025,
}
PAPER = 'premium_colour'
SPINE_TEXT_MIN_PAGES = 79
SPINE_TEXT_GAP_IN = 0.0625
# Our own margin for text inside the trim; KDP asks for 0.125 in.
SAFE_IN = 0.25
BARCODE_IN = (2.0, 1.2)
BARCODE_GAP_IN = 0.25
# KDP's limit for a cover file, and its advice.
COVER_MAX_MB = 650
COVER_ADVISED_MB = 40


def geometry(size, pages, paper=PAPER):
    """The cover's sizes in millimetres for a book of [pages] pages at the
    trim of [size] ('a4', 'letter'), on [paper]. KDP prints an odd count
    with a blank page at the end, so the spine is that of the even count
    (`pages_kdp`; ChatGPT and Gemini, 2026-12-10)."""
    trim_w_mm, trim_h_mm = (x * IN for x in TRIM_IN[size])
    pages_kdp = pages + pages % 2
    bleed = BLEED_IN * IN
    spine = pages_kdp * SPINE_PER_PAGE_IN[paper] * IN
    return {
        'trim_w': trim_w_mm, 'trim_h': trim_h_mm, 'pages': pages,
        'pages_kdp': pages_kdp, 'paper': paper, 'bleed': bleed,
        'spine': spine,
        'width': 2 * bleed + 2 * trim_w_mm + spine,
        'height': 2 * bleed + trim_h_mm,
        'spine_text': pages_kdp >= SPINE_TEXT_MIN_PAGES,
    }


def _mm(x):
    return '%.3fmm' % x


# The QR code on the back cover, bottom left above the website line
# (owner, 2026-12-10, TODO 316: "a QR code on the book cover bottom left
# corner above the link ... https://jini.solutions/ the URL in the QR").
QR_URL = 'https://jini.solutions/'
QR_MM = 24.0


def qr_data_uri(url=QR_URL):
    """The QR code of [url] as an SVG data URI, or None when the `segno`
    package (pure Python, `py -3 -m pip install segno`) is not installed;
    the cover then prints without it and the run says so."""
    try:
        import segno
    except ImportError:
        return None
    import base64
    import io
    out = io.BytesIO()
    # Quiet zone of two modules; the cover's dark background stands round
    # the white box the code sits in.
    segno.make(url, error='m').save(out, kind='svg', xmldecl=False,
                                     svgns=True, border=2, dark='#000000',
                                     light='#ffffff', scale=10)
    return 'data:image/svg+xml;base64,' + base64.b64encode(
        out.getvalue()).decode('ascii')


def cover_html(book, g, guide=False):
    """The cover of [book] (a `Book` of make_book.py) at geometry [g] as an
    HTML document; with [guide] the lines of the trim, the spine, the safe
    margins and the barcode box drawn over it."""
    from make_book import esc, linked, WEBSITE
    bleed, spine, tw, th = g['bleed'], g['spine'], g['trim_w'], g['trim_h']
    safe = SAFE_IN * IN
    gap = SPINE_TEXT_GAP_IN * IN
    bw, bh = BARCODE_IN[0] * IN, BARCODE_IN[1] * IN
    bgap = BARCODE_GAP_IN * IN
    back_left, spine_left, front_left = 0, bleed + tw, bleed + tw + spine
    # The spine's type: as large as its width less the gaps allows, and
    # never over 24 points.
    spine_pt = min(24.0, (spine - 2 * gap) * 0.62 * 72 / IN)
    case = book.cases[len(book.cases) * 2 // 3]
    picture = book.pics.map(case['maps'][0])
    name = ' · '.join((book.text['mode'], book.text['volume'],
                            book.text['language']))
    style = '''
:root{--pw:%(w)s;--ph:%(h)s}
@page{size:%(w)s %(h)s;margin:0}
html,body{margin:0;padding:0}
.kcover{position:relative;width:%(w)s;height:%(h)s;overflow:hidden;
  background:var(--brand);color:#fff;font-family:var(--f-text)}
.kcover .panel{position:absolute;top:0;height:%(h)s}
.kcover .back{left:%(back)s;width:%(backw)s}
.kcover .spine{left:%(spinel)s;width:%(spine)s}
.kcover .front{left:%(frontl)s;width:%(frontw)s}
.kcover .safe{position:absolute;display:flex;flex-direction:column;
  align-items:center;text-align:center}
.kcover .front .safe{top:%(vsafe)s;bottom:%(vsafe)s;left:%(safe)s;right:%(vsafe)s;
  justify-content:space-between}
.kcover .back .safe{top:%(vsafe)s;bottom:%(backbottom)s;left:%(vsafe)s;right:%(safe)s;
  justify-content:flex-start;gap:9mm;overflow:hidden}
.kcover h1{color:#fff;font-size:60pt;line-height:1;margin:0;padding:0 2mm}
.kcover .name{font-family:var(--f-bold);font-size:20pt;color:var(--accent);
  margin-top:4mm}
.kcover .sub{font-size:24pt;color:#eef1f7;margin-top:6mm}
.kcover .picture{width:66%%;border:1.6mm solid var(--accent);border-radius:2.5mm;
  padding:1.6mm;background:var(--accent)}
.kcover .picture img{width:100%%;display:block;image-rendering:pixelated;
  border-radius:1.2mm}
.kcover .counts{font-family:var(--f-bold);font-size:19pt;color:var(--accent)}
.kcover .web{font-family:var(--f-bold);font-size:18pt;color:#fff}
.kcover .web a{color:#fff;text-decoration:none}
.kcover .back h2{color:var(--accent);font-size:30pt;margin:6mm 0 0}
.kcover .back .story{font-size:22pt;line-height:1.25;max-width:88%%}
.kcover .back .blurb{font-size:20pt;line-height:1.25;max-width:88%%;color:#eef1f7}
.kcover .back .counts{margin-top:2mm}
.kcover .back .web{position:absolute;left:%(vsafe)s;bottom:%(vsafe)s;
  width:%(webw)s;text-align:left}
.kcover .back .qr{position:absolute;left:%(vsafe)s;bottom:%(qrbottom)s;
  width:%(qr)s;height:%(qr)s;background:#fff;border-radius:1mm;padding:1mm}
.kcover .back .qr img{width:100%%;height:100%%;display:block}
.kcover .barcode{position:absolute;right:%(bgap)s;bottom:%(bbottom)s;
  width:%(bw)s;height:%(bh)s;background:#fff}
.kcover .spine .text{position:absolute;top:%(vsafe)s;bottom:%(vsafe)s;
  left:%(gap)s;right:%(gap)s;display:flex;align-items:center;justify-content:center;
  writing-mode:vertical-rl;font-family:var(--f-bold);font-size:%(spinept).1fpt;
  color:#fff;white-space:nowrap;overflow:hidden}
.kcover .spine .text .vol{color:var(--accent);margin-top:6mm}
.guide{position:absolute;inset:0;pointer-events:none}
.guide div{position:absolute;box-sizing:border-box}
.guide .trim{border:0.35mm dashed #ff2d55}
.guide .fold{border-left:0.35mm dashed #ffd60a}
.guide .safebox{border:0.3mm dotted #34c759}
.guide .bar{border:0.35mm solid #0a84ff}
.guide .label{font:9pt sans-serif;color:#111;background:rgba(255,255,255,.85);
  padding:.5mm 1mm}
''' % {
        'w': _mm(g['width']), 'h': _mm(g['height']),
        'back': _mm(back_left), 'backw': _mm(bleed + tw),
        'spinel': _mm(spine_left), 'spine': _mm(spine),
        'frontl': _mm(front_left), 'frontw': _mm(tw + bleed),
        'safe': _mm(safe), 'vsafe': _mm(bleed + safe), 'gap': _mm(gap),
        # The back's text stops above the website line and the barcode box
        # (Gemini, 2026-12-10: a long translation could run into them).
        'backbottom': _mm(bleed + bgap + bh + 8),
        # The QR code stands above the website line, 3 mm clear of it.
        'qr': _mm(QR_MM), 'qrbottom': _mm(bleed + safe + 9),
        'bgap': _mm(bgap), 'bbottom': _mm(bleed + bgap),
        'bw': _mm(bw), 'bh': _mm(bh),
        'webw': _mm(tw - 2 * safe - bw - bgap),
        'spinept': spine_pt,
    }
    front = (
        '<div class="panel front"><div class="safe">'
        '<div><h1>%s</h1><div class="name">%s</div><div class="sub">%s</div></div>'
        '<div class="picture"><img src="%s"></div>'
        '<div><div class="counts">%s</div><div class="web">%s</div></div>'
        '</div></div>' % (
            esc(book.text['title']), esc(name), esc(book.lines['sub']),
            picture, esc(book.text['titleCounts']), esc(WEBSITE)))
    qr = qr_data_uri()
    back = (
        '<div class="panel back"><div class="safe">'
        '<h2>%s</h2><div class="story">%s</div><div class="blurb">%s</div>'
        '<div class="counts">%s</div>'
        '</div>%s<div class="web">%s</div><div class="barcode"></div></div>' % (
            esc(book.text['title']), esc(book.lines['story']),
            esc(book.lines['sub']), esc(book.text['titleCounts']),
            '<div class="qr"><img src="%s"></div>' % qr if qr else '',
            esc(WEBSITE)))
    spine_html = '<div class="panel spine">%s</div>' % (
        '<div class="text">%s<span class="vol">%s</span></div>' % (
            esc(book.text['title']), esc(book.text['volume']))
        if g['spine_text'] else '')
    overlay = ''
    if guide:
        overlay = (
            '<div class="guide">'
            '<div class="trim" style="left:%s;top:%s;width:%s;height:%s"></div>'
            '<div class="trim" style="left:%s;top:%s;width:%s;height:%s"></div>'
            '<div class="fold" style="left:%s;top:0;height:%s"></div>'
            '<div class="fold" style="left:%s;top:0;height:%s"></div>'
            '<div class="safebox" style="left:%s;top:%s;width:%s;height:%s"></div>'
            '<div class="safebox" style="left:%s;top:%s;width:%s;height:%s"></div>'
            '<div class="bar" style="left:%s;top:%s;width:%s;height:%s"></div>'
            '<div class="label" style="left:%s;top:2mm">%s</div>'
            '</div>' % (
                _mm(bleed), _mm(bleed), _mm(tw), _mm(th),
                _mm(front_left), _mm(bleed), _mm(tw), _mm(th),
                _mm(spine_left), _mm(g['height']),
                _mm(front_left), _mm(g['height']),
                _mm(bleed + safe), _mm(bleed + safe), _mm(tw - 2 * safe),
                _mm(th - 2 * safe),
                _mm(front_left + safe), _mm(bleed + safe), _mm(tw - 2 * safe),
                _mm(th - 2 * safe),
                _mm(spine_left - bgap - bw), _mm(g['height'] - bleed - bgap - bh),
                _mm(bw), _mm(bh),
                _mm(bleed + 2), esc(
                    'GUIDE, not for upload: trim (red), spine folds (yellow), '
                    'safe area (green), barcode box (blue). %d pages (%d at '
                    'KDP), spine %.2f mm, cover %.2f x %.2f mm' % (
                        g['pages'], g['pages_kdp'], spine, g['width'],
                        g['height']))))
    body = '<section class="kcover">%s%s%s%s</section>' % (
        back, spine_html, front, overlay)
    return book.document([body], style=style)


def make_cover(book, pages, work, out_pdf, out_guide_png, size):
    """The cover PDF of [book] for a book of [pages] pages at the trim of
    [size], and its guide PNG. Returns (geometry, problems)."""
    import fitz
    from make_book import print_pdf
    g = geometry(size, pages)
    os.makedirs(os.path.dirname(out_pdf), exist_ok=True)
    os.makedirs(work, exist_ok=True)
    source = os.path.join(work, 'cover.html')
    with open(source, 'w', encoding='utf-8') as f:
        f.write(cover_html(book, g))
    print_pdf(source, out_pdf)
    guide = os.path.join(work, 'cover_guide.html')
    with open(guide, 'w', encoding='utf-8') as f:
        f.write(cover_html(book, g, guide=True))
    guide_pdf = os.path.join(work, 'cover_guide.pdf')
    print_pdf(guide, guide_pdf)
    problems = []
    doc = fitz.open(out_pdf)
    if len(doc) != 1:
        problems.append('the cover PDF has %d pages, not 1' % len(doc))
    w_mm, h_mm = doc[0].rect.width * IN / 72, doc[0].rect.height * IN / 72
    if abs(w_mm - g['width']) > 0.3 or abs(h_mm - g['height']) > 0.3:
        problems.append('the cover PDF is %.2f x %.2f mm, not %.2f x %.2f' % (
            w_mm, h_mm, g['width'], g['height']))
    doc.close()
    mb = os.path.getsize(out_pdf) / 1e6
    if qr_data_uri() is None:
        problems.append('no QR code on the cover: the segno package is not '
                        'installed (py -3 -m pip install segno)')
    if mb > COVER_ADVISED_MB:
        problems.append('the cover is %.1f MB, over KDP\'s advised %d' % (
            mb, COVER_ADVISED_MB))
    gdoc = fitz.open(guide_pdf)
    zoom = 1800 / gdoc[0].rect.width
    gdoc[0].get_pixmap(matrix=fitz.Matrix(zoom, zoom)).save(out_guide_png)
    gdoc.close()
    g['mb'] = mb
    return g, problems


# --------------------------------------------------------------- settings

# What KDP asks on its three tabs for a paperback, in its order
# (kdp.amazon.com, "Paperback Details", "Paperback Content", "Paperback
# Rights & Pricing"; 2026-12-10). Proposed answers; the owner decides.

BLURB = {
    'detective': (
        'Cosy logic puzzles with a detective story and no crime: in every '
        'case something is lost, the people on the grid each say where they '
        'were, and exactly one of them found it. Place everyone from their '
        'statements, one per row and column, and the lost thing is on the '
        'square left over.'),
    'cat': (
        'Cosy logic puzzles with cats: in every case something is hidden, '
        'the cats on the grid each say where they were, and exactly one of '
        'them found it. Place every cat from their statements, one per row '
        'and column, and the hidden thing is on the square left over.'),
    'christmas': (
        'Cosy logic puzzles for the holidays: in every case something is '
        'lost around Christmas, the characters on the grid each say where '
        'they were, and exactly one of them found it. Place everyone from '
        'their statements, one per row and column, and the lost thing is on '
        'the square left over.'),
}

KEYWORDS = {
    'detective': ['logic puzzle book', 'detective puzzles', 'deduction puzzles',
                  'grid logic puzzles for adults', 'puzzle book for kids 8-12',
                  'brain teasers', 'cozy mystery puzzles'],
    'cat': ['cat puzzle book', 'logic puzzles', 'deduction puzzles',
            'grid logic puzzles for adults', 'puzzle book for kids 8-12',
            'brain teasers', 'gifts for cat lovers'],
    'christmas': ['christmas puzzle book', 'holiday logic puzzles',
                  'deduction puzzles', 'stocking stuffer puzzle book',
                  'puzzle book for kids 8-12', 'brain teasers',
                  'advent activity book'],
}

CATEGORIES = [
    'Games & Activities > Logic & Brain Teasers',
    'Games & Activities > Puzzles',
    'Games & Activities > Sudoku',
]


def settings_text(book, g, cover_pdf, interior_pdf):
    """The sheet of KDP's settings for [book] with cover geometry [g]: every
    field of the three tabs, what to fill in, and the sizes."""
    from make_book import WEBSITE, YEAR
    name = book.book
    pages = g['pages']
    in_ = lambda mm: mm / IN  # noqa: E731
    # Printing cost on amazon.com: premium colour on a large trim (wider
    # than 6.12 in or taller than 9 in, so A4 and Letter) is 1.00 USD a
    # copy and 0.080 USD a page (ChatGPT and Gemini, 2026-12-10; the help
    # page's 0.065 example is the regular trim's). KDP's own calculator
    # has the last word, and the other marketplaces their own tables.
    cost = 1.00 + 0.080 * g['pages_kdp']
    least = cost / 0.6
    # The trim by its width: A4 (210 mm) or US Letter (215.9 mm, TODO 202).
    a4 = abs(g['trim_w'] - 210) < 1
    letter = abs(g['trim_w'] - 8.5 * IN) < 1
    lines = [
        'KDP PAPERBACK SETTINGS: %s, %s, %s' % (
            book.text['title'], book.text['mode'], book.text['language']),
        'Made by tool/book_cover.py on %s from the built book; proposed values' % (
            __import__('datetime').date.today().isoformat()),
        'until the owner approves them (docs/features/Books.md, "The cover").',
        'KDP numbers read from kdp.amazon.com on 2026-12-10',
        '(output/kdp/kdp_facts_2026-12-10.md).',
        '',
        'FILES',
        '  Interior (manuscript): %s' % interior_pdf,
        '  Cover:                 %s' % cover_pdf,
        '  Pages:                 %d (%d at KDP, which adds a blank page to '
        'an odd count)' % (pages, g['pages_kdp']),
        '',
        'SIZES',
        '  Trim:        %.2f x %.2f in (%.2f x %.2f mm)%s' % (
            in_(g['trim_w']), in_(g['trim_h']), g['trim_w'], g['trim_h'],
            '  = A4' if a4 else ('  = US Letter' if letter else '')),
        '  Bleed:       %.3f in (%.1f mm) on the cover only; the interior '
        'PDF is the trim size and has no bleed (nothing reaches its edge)' % (
            BLEED_IN, BLEED_IN * IN),
        '  Paper:       premium colour, white (%s)' % (
            'standard colour is not offered for A4' if a4 else
            'KDP offers standard colour for this trim too, but the books '
            'are made for premium colour as the A4 paperback is, and the '
            'spine below is premium colour\'s'),
        '  Spine:       %d pages x %.6f in = %.4f in (%.2f mm)' % (
            g['pages_kdp'], SPINE_PER_PAGE_IN[g['paper']], in_(g['spine']),
            g['spine']),
        '  Cover:       %.4f x %.4f in (%.2f x %.2f mm) = bleed + back + spine '
        '+ front + bleed, bleed + height + bleed' % (
            in_(g['width']), in_(g['height']), g['width'], g['height']),
        '  Spine text:  %s (KDP allows it from %d pages)' % (
            'yes' if g['spine_text'] else 'no', SPINE_TEXT_MIN_PAGES),
        '  Barcode:     left blank for KDP, a white box %.1f x %.1f in at '
        '%.2f in from the spine and the bottom trim of the back cover' % (
            BARCODE_IN[0], BARCODE_IN[1], BARCODE_GAP_IN),
        '  Cover file:  %.1f MB (KDP: under %d MB; %d advised)' % (
            g.get('mb', 0), COVER_MAX_MB, COVER_ADVISED_MB),
        '',
        'TAB 1, PAPERBACK DETAILS',
        '  Language:            %s' % book.text['language'],
        '  Book title:          %s' % book.text['title'],
        '  Subtitle:            %s (the cover says it under the name line)' % (
            printable_sub(book)),
        '  Series:              %s, %s; set up once in KDP so that the '
        'listing says the volume as the cover and the spine do (KDP checks '
        'that the cover\'s words match the details)' % (
            book.text['title'], book.text['volume']),
        '  Low-content book:    leave UNCHECKED (every page is its own; '
        'checked, it forfeits the free KDP ISBN)',
        '  Edition number:      1',
        '  Author:              OWNER DECIDES (the copyright page says Jini '
        'Solutions; KDP wants a person or a pen name as primary author)',
        '  Contributors:        none',
        '  Description:         (proposed, English; the other languages need '
        'their own, TODO 142)',
        '    ' + BLURB[name],
        '    %s. Every case has exactly one solution, checked by the engine '
        'that made it. Solutions at the back. More at %s.' % (
            printable_levels(book), WEBSITE),
        '  Publishing rights:   I own the copyright and I hold the necessary '
        'publishing rights',
        '  Primary audience:    sexually explicit: No; reading age: 8 to 18+ '
        '(optional; OWNER DECIDES)',
        '  Primary marketplace: Amazon.com (or Amazon.de for Europe; OWNER '
        'DECIDES)',
        '  Categories (3):      ' + '; '.join(CATEGORIES),
        '  Keywords (7, 50 characters each):',
    ] + ['    %d. %s' % (i + 1, k) for i, k in enumerate(KEYWORDS[name])] + [
        '  Publication date:    leave blank (the day it goes live)',
        '  Release option:      release now (pre-order is not offered for '
        'paperbacks)',
        '',
        'TAB 2, PAPERBACK CONTENT',
        '  Print ISBN:          Get a free KDP ISBN (then it goes on the '
        'copyright page: rebuild the book once KDP gives it; the imprint '
        'then reads "Independently published", not Jini Solutions; an own '
        'ISBN from the national agency keeps the imprint)',
        '  Ink and paper:       Premium color interior with white paper',
        '  Trim size:           %.2f x %.2f in (%.0f x %.1f cm)' % (
            in_(g['trim_w']), in_(g['trim_h']), g['trim_w'] / 10, g['trim_h'] / 10),
        '  Bleed settings:      No bleed (the interior is the trim size; its '
        'margins are 15 to 24 mm, over KDP\'s 0.5 in gutter at this count)',
        '  Cover finish:        Matte (OWNER DECIDES; glossy is the other)',
        '  Manuscript:          upload the interior PDF above',
        '  Book cover:          "Upload a cover you already have (print-ready '
        'PDF only)", the cover PDF above; let KDP add the barcode',
        '  AI-generated content: OWNER DECIDES, read KDP\'s question. The '
        'cases are made by a deterministic engine, not an AI; but the art '
        'was drawn from prompts and the nine translations are AI drafts, '
        'which KDP asks to be declared as AI-generated images and text',
        '  Launch previewer:    check every page; the previewer shows the '
        'cover with the spine',
        '  Summary:             KDP shows the printing cost here',
        '',
        'TAB 3, PAPERBACK RIGHTS & PRICING',
        '  Territories:         All territories (worldwide rights)',
        '  Primary marketplace: as on tab 1',
        '  Printing cost (amazon.com, premium colour, large trim): 1.00 + '
        '0.080 x %d = %.2f USD a copy' % (g['pages_kdp'], cost),
        '  Lowest list price at 60%% royalty: %.2f USD (60%% from 9.99 USD '
        'up); other marketplaces have their own cost tables, KDP\'s '
        'calculator shows them' % least,
        '  List price:          OWNER DECIDES (at %.2f USD the royalty is '
        '%.2f USD a copy)' % (least + 5, (least + 5) * 0.6 - cost),
        '  Expanded distribution: %s' % (
            'not offered for A4 premium colour' if a4 else
            'the 8.5 x 11 in trim is on KDP\'s list as far as summaries '
            'say (TODO 202; check in the Console, which may exclude premium '
            'colour); OWNER DECIDES, No at first (bookshops and libraries, '
            '40% royalty, a higher lowest price)'),
        '  Request printed proofs: Yes, one, before publishing',
        '',
        'BEFORE UPLOAD',
        '  The codes are printed: the cases and their codes must be frozen '
        'first (at the release, owner 2026-12-11; no freeze tool yet).',
        '  The copyright page is proposed copy; ISBN line once KDP assigns one.',
        '  Native readers for every language but English (TODO 142).',
        '  (c) %d Jini Solutions.' % YEAR,
    ]
    return '\n'.join(lines) + '\n'


def printable_sub(book):
    from make_book import printable
    return printable(book.lines['sub'])


def printable_levels(book):
    """The book's own counts line, "120 cases · 12 places · from Very easy
    to Very hard", with single spaces."""
    from make_book import printable
    return ' '.join(printable(book.text['titleCounts']).split())
