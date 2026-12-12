"""The check of a book PDF laid out in HTML (docs/features/Books.md, "The
layout in HTML"; APP-UX-034), and the pictures of its pages for a person to
look at: a PNG of each page and a contact sheet of the pages as spreads.

The check measures the PDF itself with PyMuPDF: every page has the target's
size; nothing (text, picture, drawing) lies outside the margins of its side,
the page number included, only the band at the top of a page reaching up
into the top margin to its own limit; every face is embedded and
is one of the game's four; every grid to solve on has squares of at least
the given millimetres. And every app code the book prints, on a case's
heading line and with its solution, is the one the code list
(lib/data/books/book_codes.json) gives that case: `check_codes` (owner,
2026-12-11, TODO 270 (b)).
"""

import json
import os
import re

from PIL import Image

PT = 25.4 / 72  # millimetres a point
FACES = ('VT323', 'Jersey15', 'GeistPixel', 'Tiny5')
SLACK = 0.3  # points, for pictures and drawings
TEXT_SLACK = 1.5  # points: a line's box stands past its letters' ink

_fractions = {}


def grid_fraction(path):
    """The share of a map picture's width its squares take: the map draws
    numbers and a wall round the grid. Measured on the picture: the first
    and last light opaque pixel across several rows."""
    if path not in _fractions:
        image = Image.open(path).convert('RGBA')
        w, h = image.size
        first, last = w, 0
        for k in range(1, 10):
            y = h * k // 10
            row = [image.getpixel((x, y)) for x in range(w)]
            light = [x for x, (r, g, b, a) in enumerate(row)
                     if a == 255 and r + g + b > 300]
            if light:
                first, last = min(first, light[0]), max(last, light[-1])
        _fractions[path] = (last - first + 1) / w
    return _fractions[path]


def text_area(geometry, n):
    """The text area of page [n] in points: (x0, y0, x1, y1)."""
    m = geometry['margins']
    # A left (even) page has its inside margin on the right.
    flip = geometry['mirror'] and n % 2 == 0
    left = m['outside'] if flip else m['inside']
    right = geometry['w'] - (m['inside'] if flip else m['outside'])
    return (left / PT, m['top'] / PT, right / PT,
            (geometry['h'] - m['bottom']) / PT)


def check_pdf(pdf, pages, geometry, least):
    """Problems of [pdf] (a list of lines; empty when it passes) and notes
    on what was measured. [pages] says, for each page of the PDF in order,
    its number in the book, its kind and the grids it shows to solve on as
    (columns, share of the picture's width the squares take)."""
    import fitz
    doc = fitz.open(pdf)
    problems, notes = [], []
    if len(doc) != len(pages):
        problems.append('%d pages, %d planned' % (len(doc), len(pages)))
    faces, links, smallest = set(), 0, []
    for page, meta in zip(doc, pages):
        n = meta['n']
        w, h = page.rect.width * PT, page.rect.height * PT
        if abs(w - geometry['w']) > 0.3 or abs(h - geometry['h']) > 0.3:
            problems.append('page %d is %.1f x %.1f mm, not %.1f x %.1f' % (
                n, w, h, geometry['w'], geometry['h']))
        x0, y0, x1, y1 = text_area(geometry, n)
        outside = []

        # A picture or drawing may reach up into the top margin to the
        # band's edge (since 2026-12-08: the place's strip over every page).
        band = geometry.get('banner_top', geometry['margins']['top']) / PT

        def out(box, what, slack=SLACK, top=None):
            if (box[0] < x0 - slack or box[1] < (y0 if top is None else top) - slack
                    or box[2] > x1 + slack or box[3] > y1 + slack):
                outside.append('%s at %.1f,%.1f-%.1f,%.1f mm' % (
                    what, box[0] * PT, box[1] * PT, box[2] * PT, box[3] * PT))

        for block in page.get_text('dict')['blocks']:
            for line in block.get('lines', []):
                for span in line['spans']:
                    if span['text'].strip():
                        out(span['bbox'], repr(span['text'][:20]), TEXT_SLACK)
        grids = []
        for info in page.get_image_info():
            out(info['bbox'], 'a picture', top=band)
            if info['width'] in geometry['grid_px']:
                grids.append(info['bbox'])
        for drawing in page.get_drawings():
            fill = drawing.get('fill')
            if fill and all(c > 0.99 for c in fill) and not drawing.get('color'):
                continue  # the white of the page
            out(drawing['rect'], 'a drawing', top=band)
        if outside:
            problems.append('page %d: %d things outside the margins, first %s'
                            % (n, len(outside), outside[0]))
        for font in page.get_fonts(full=True):
            faces.add(font[3])
            if font[1] in ('n/a', ''):
                problems.append('page %d: face %s not embedded' % (n, font[3]))
            if not any(f in font[3] for f in FACES):
                problems.append('page %d: face %s is not one of the game\'s'
                                % (n, font[3]))
        links += sum(1 for link in page.get_links()
                     if link['kind'] in (fitz.LINK_GOTO, fitz.LINK_NAMED))
        want = meta['grids']
        if want and len(grids) != len(want):
            problems.append('page %d: %d grids, %d planned' % (
                n, len(grids), len(want)))
        for box, (cols, share) in zip(grids, want):
            square = (box[2] - box[0]) * PT * share / cols
            smallest.append((square, n))
            if square < least:
                problems.append('page %d: a grid square is %.1f mm, under %g'
                                % (n, square, least))
    doc.close()
    faces = sorted({f.split('+')[-1] for f in faces})
    notes.append('faces: %s' % ', '.join(faces))
    notes.append('links inside the PDF: %d' % links)
    if smallest:
        notes.append('grid squares: ' + ', '.join(
            'p%d %.1f mm' % (n, s) for s, n in sorted(set(smallest),
                                                     key=lambda x: x[1])))
    return problems, notes


# A printed app code, "482-913" (GEN-082): six digits, a hyphen in the middle.
CODE = re.compile(r'(?<![0-9])([0-9]{3})[-\u2010\u2011]([0-9]{3})(?![0-9])')


def code_list(path, volume):
    """The newest edition of [volume] in the code list at [path] and its
    cases as {number: (code, slot id)}, from the list's appearances and
    codes (docs/features/BookCodes.md). (None, {}) when the list holds no
    edition of the volume."""
    with open(path, encoding='utf-8') as f:
        data = json.load(f)
    editions = [b['edition'] for b in data['books'] if b['volume'] == volume]
    if not editions:
        return None, {}
    edition = max(editions)
    slot = {c['code']: c['id'] for c in data['codes']}
    return edition, {a['case']: (a['code'], slot.get(a['code']))
                     for a in data['appearances']
                     if a['volume'] == volume and a['edition'] == edition}


def check_codes(pdf, pages, listed, edition):
    """Problems and notes of the app codes [pdf] prints. [pages] says, for
    each page in order, the cases whose code it prints as (number, slot
    id) in reading order (`cases`); [listed] is `code_list`'s. A page must
    print exactly the codes the list gives its cases, in that order, and
    the list must give each code to the slot printed there: a code missing,
    another code, a case the list does not hold or a code of another slot
    are all problems."""
    import fitz
    doc = fitz.open(pdf)
    problems, printed, cases = [], 0, 0
    if edition is None:
        problems.append('the code list holds no edition of this volume')
    for page, meta in zip(doc, pages):
        want = meta.get('cases') or []
        if not want:
            continue
        n = meta['n']
        got = [a + b for a, b in CODE.findall(page.get_text(sort=True))]
        expected = []
        for number, slot in want:
            cases += 1
            if number not in listed:
                problems.append('page %d: case %d is not in the code list'
                                % (n, number))
                continue
            code, owner = listed[number]
            if owner != slot:
                problems.append('page %d: case %d is %s, the code list gives '
                                'its code %s to %s' % (n, number, slot, code,
                                                       owner))
            expected.append(code)
        if got != expected:
            problems.append('page %d: prints the codes %s, the code list says '
                            '%s' % (n, ', '.join(got) or 'none',
                                    ', '.join(expected) or 'none'))
        printed += len(got)
    doc.close()
    note = 'app codes: %d printed for %d case places, checked against the ' \
        'code list (edition %s)' % (printed, cases, edition)
    return problems, [note]


def contact_sheet(pdf, pages, folder, sheet, dpi=110, small=48):
    """A PNG of each page in [folder] (p003.png, ...) and one picture of
    them all as spreads, a left (even) page beside its right page, in
    [sheet]. Returns the paths of the page PNGs in order."""
    import fitz
    os.makedirs(folder, exist_ok=True)
    for old in os.listdir(folder):
        if old.endswith('.png'):
            os.remove(os.path.join(folder, old))
    doc = fitz.open(pdf)
    shots, thumbs = [], {}
    for page, meta in zip(doc, pages):
        path = os.path.join(folder, 'p%03d.png' % meta['n'])
        page.get_pixmap(dpi=dpi).save(path)
        shots.append(path)
        pix = page.get_pixmap(dpi=small)
        thumbs[meta['n']] = Image.frombytes('RGB', (pix.width, pix.height),
                                            pix.samples)
    doc.close()
    pw, ph = next(iter(thumbs.values())).size
    rows = []
    for n in sorted(thumbs):
        key = n // 2  # page 1 alone; then 2 and 3, 4 and 5 ...
        if not rows or rows[-1][0] != key:
            rows.append((key, {}))
        rows[-1][1][n] = thumbs[n]
    per_line = 3
    gap, label = 24, 0
    lines = [rows[i:i + per_line] for i in range(0, len(rows), per_line)]
    width = per_line * (2 * pw + gap) + gap
    height = len(lines) * (ph + gap) + gap
    out = Image.new('RGB', (width, height), (128, 132, 140))
    for li, line in enumerate(lines):
        for si, (key, spread) in enumerate(line):
            x = gap + si * (2 * pw + gap)
            y = gap + li * (ph + gap)
            for n, thumb in spread.items():
                out.paste(thumb, (x + (0 if n % 2 == 0 else pw), y + label))
    out.save(sheet)
    return shots
