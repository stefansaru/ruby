"""The square pictures for the shop listing of a printed book
(docs/features/Books.md, "The two targets"), made from the pages of its
finished Etsy download, in the book's language: seven JPG pictures of 2000
pixels and a PDF of them, 8 inches a page. Since 2026-12-08 for the books
laid out in HTML (tool/make_book.py, APP-UX-034); until then from the Word
books, and the PDF through Word.
"""

import os

from PIL import Image, ImageDraw, ImageFont

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
FONTS = os.path.join(ROOT, 'assets', 'fonts')
TEXT_FILE = os.path.join(FONTS, 'VT323-Regular.ttf')
BOLD_FILE = os.path.join(FONTS, 'Jersey15-Regular.ttf')


def promo(book, etsy_pdf, out_pdf, out_png):
    """Square pictures for the shop listing of [book] (a `Book` of
    tool/make_book.py), made from the pages of its finished download
    [etsy_pdf]. Returns how many."""
    import fitz
    from make_book import css_tokens, printable
    tokens = css_tokens()
    lines = book.lines
    doc = fitz.open(etsy_pdf)
    texts = [page.get_text() for page in doc]

    def page(i, width=900):
        pix = doc[i].get_pixmap(matrix=fitz.Matrix(width / doc[i].rect.width,
                                                   width / doc[i].rect.width))
        return Image.frombytes('RGB', (pix.width, pix.height), pix.samples)

    def find(text, start=0):
        for i in range(start, len(texts)):
            if text in texts[i]:
                return i
        return 0

    def find_case(case):
        """The index of a case's first page, from the plan of the book
        that `check_pdf` has checked."""
        return book.at['case-%s' % case['id']] - 1

    def shown(case):
        """The page that shows a case's grid: its own page for a one-page
        case, the facing page for a two-page one."""
        return find_case(case) + (0 if book.layout(case) == 'one' else 1)

    size = 2000
    # The book's colours, from tool/book_style.css.
    back, gold = (tuple(int(tokens[book.book + name][i:i + 2], 16)
                        for i in (1, 3, 5)) for name in ('--brand', '--accent'))
    def face(path, points, text, room):
        """The face at [points], or smaller until [text] fits [room]
        pixels: a line of another language may be longer than the English
        it was set for (2026-12-08)."""
        while True:
            font = ImageFont.truetype(path, points)
            if font.getlength(text) <= room or points <= 30:
                return font
            points -= 2

    def say(draw, at, text, path, points, room, fill, anchor='mm'):
        text = printable(text)
        draw.text(at, text, fill=fill, font=face(path, points, text, room),
                  anchor=anchor)

    def sheet(title, sub):
        image = Image.new('RGB', (size, size), back)
        draw = ImageDraw.Draw(image)
        draw.rectangle((40, 40, size - 40, size - 40), outline=gold, width=5)
        if title:
            say(draw, (size / 2, 150), title, BOLD_FILE, 92, size - 200,
                'white')
        say(draw, (size / 2, size - 130), sub, TEXT_FILE, 70, size - 200,
            gold)
        return image, draw

    def paste(image, picture, centre, width, turn=0):
        picture = picture.resize(
            (width, round(picture.height * width / picture.width)),
            Image.LANCZOS).convert('RGBA')
        edge = Image.new('RGBA', (picture.width + 8, picture.height + 8),
                         (0, 0, 0, 70))
        edge.paste(picture, (4, 4))
        if turn:
            edge = edge.rotate(turn, expand=True, resample=Image.BICUBIC)
        image.paste(edge, (round(centre[0] - edge.width / 2),
                           round(centre[1] - edge.height / 2)), edge)

    # A two-page case from the middle of the book (from 6x6).
    middle = next((c for c in book.cases[len(book.cases) // 2:]
                   if book.layout(c) != 'one'), book.cases[-1])
    spread = find_case(middle)
    words_at = find(lines['wordsTitle'], 3)
    solutions = find(lines['solutions'], len(texts) - 12)
    out = []

    # 1. The cover of the listing.
    image, draw = sheet('', book.text['promoCover'])
    say(draw, (size / 2, 190), book.text['title'], BOLD_FILE, 150,
        size - 200, 'white')
    say(draw, (size / 2, 320), lines['sub'], BOLD_FILE, 92, size - 200, gold)
    # A whole one-page case in front, cards and grids (owner, 2026-12-08,
    # after the design review: a page of cards alone led until then).
    one = next((c for c in book.cases if book.layout(c) == 'one'
                and max(c['rows'], c['cols']) == 5),
               next((c for c in book.cases if book.layout(c) == 'one'),
                    middle))
    paste(image, page(spread), (520, 1130), 760, turn=7)
    paste(image, page(spread + 1), (1500, 1130), 760, turn=-7)
    paste(image, page(find_case(one)), (1010, 1120), 800)
    out.append(image)

    def strip(image, case, centre, width):
        """The strip of a case's place, as the app shows it over the case
        (owner, 2026-12-08), pixel for pixel."""
        from make_book import place_strip
        art = Image.open(place_strip(
            book.data['chapters'][case['chapter'] - 1]['id'])).convert('RGBA')
        scale = max(1, width // art.width)
        art = art.resize((art.width * scale, art.height * scale), Image.NEAREST)
        if art.width != width:
            art = art.resize((width, round(art.height * width / art.width)),
                             Image.NEAREST)
        image.paste(art, (round(centre[0] - art.width / 2),
                          round(centre[1] - art.height / 2)), art)

    # 2. A case is two pages, under the strip of its place.
    image, _ = sheet(lines['promoSpread'], lines['promoSpreadSub'])
    strip(image, middle, (size / 2, 292), 1300)
    paste(image, page(spread), (530, 1010), 880)
    paste(image, page(spread + 1), (1470, 1010), 880)
    out.append(image)

    # 3. Learning it.
    image, _ = sheet(lines['promoLearn'], lines['promoLearnSub'])
    paste(image, page(find(lines['howToPlay'], 2)), (530, 1010), 880)
    paste(image, page(words_at), (1470, 1010), 880)
    out.append(image)

    # 4. The words.
    image, _ = sheet(lines['promoWords'], lines['promoWordsSub'])
    paste(image, page(words_at, 1300), (size / 2, 1010), 1180)
    out.append(image)

    # 5. The levels.
    image, _ = sheet(book.text['fromTo'], lines['promoLevelsSub'])
    picks = [book.cases[i * (len(book.cases) - 1) // 3] for i in range(4)]
    for i, case in enumerate(picks):
        paste(image, page(shown(case)), (300 + i * 467, 1010), 440,
              turn=(4, -3, 3, -4)[i])
    out.append(image)

    # 6. Solutions.
    image, _ = sheet(lines['promoSolutions'], lines['promoSolutionsSub'])
    paste(image, page(solutions, 1300), (size / 2, 1010), 1180)
    out.append(image)

    # 7. What is in the download.
    image, draw = sheet(lines['promoGet'], lines['promoGetSub'])
    got = [
        book.text['promoPages'][str(len(doc))],
        lines['promoFormats'],
        book.text['promoCases'],
        lines['promoHowTo'],
        lines['promoAtBack'],
    ]
    for i, text in enumerate(got):
        y = 520 + i * 210
        draw.line((250, y, 285, y + 35, 345, y - 40), fill=gold, width=14,
                  joint='curve')
        say(draw, (400, 520 + i * 210), text, BOLD_FILE, 92, size - 480,
            'white', anchor='lm')
    out.append(image)

    os.makedirs(out_png, exist_ok=True)
    side = 8 * 72  # points: 8 inches, as the promo pages since 2026-11-26
    pdf = fitz.open()
    for i, image in enumerate(out):
        path = os.path.join(out_png, '%s_%s_vol%d_%02d.jpg' % (
            book.book, book.lang.lower(),
            int(book.data['words'].get('volumeNumber', 1)), i + 1))
        image.save(path, quality=90)
        page = pdf.new_page(width=side, height=side)
        page.insert_image(page.rect, filename=path)
    pdf.set_metadata({'title': book.name(), 'author': ''})
    pdf.save(out_pdf, deflate=True)
    pdf.close()
    doc.close()
    return len(out)
