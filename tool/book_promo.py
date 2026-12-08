"""The square pictures for the shop listing of a printed book
(docs/features/Books.md, "The two targets"), made from the pages of its
finished Etsy download, in the book's language. Split from
tool/make_book.py on 2026-12-08 (test/architecture_test.dart: no Python tool
past 2000 lines); [kit] is that module, whose faces and Word helpers it
uses.
"""

import os

from docx import Document
from docx.shared import Inches
from PIL import Image, ImageDraw, ImageFont


def promo(kit, book, etsy_pdf, out_docx, out_png, work):
    """Square pictures for the shop listing, made from the pages of the
    finished download."""
    import fitz
    words = kit.BOOKS[book.book]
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
        return book.at[case['id']] - 1

    def shown(case):
        """The page that shows a case's grid: its own page for a one-page
        case, the facing page for a two-page one."""
        return find_case(case) + (0 if kit.one_page(case) else 1)

    size = 2000
    back = tuple(int(words['colour'][i:i + 2], 16) for i in (0, 2, 4))
    gold = tuple(int(words['accent'][i:i + 2], 16) for i in (0, 2, 4))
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
        text = kit.printable(text)
        draw.text(at, text, fill=fill, font=face(path, points, text, room),
                  anchor=anchor)

    def sheet(title, sub):
        image = Image.new('RGB', (size, size), back)
        draw = ImageDraw.Draw(image)
        draw.rectangle((40, 40, size - 40, size - 40), outline=gold, width=5)
        if title:
            say(draw, (size / 2, 150), title, kit.BOLD_FILE, 92, size - 200,
                'white')
        say(draw, (size / 2, size - 130), sub, kit.TEXT_FILE, 70, size - 200,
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
                   if not kit.one_page(c)), book.cases[-1])
    spread = find_case(middle)
    hard = book.cases[-2]
    late = find_case(hard)
    words_at = find(lines['wordsTitle'], 3)
    solutions = find(lines['solutions'], len(texts) - 12)
    out = []

    # 1. The cover of the listing.
    image, draw = sheet('', book.text['promoCover'])
    say(draw, (size / 2, 190), book.text['title'], kit.BOLD_FILE, 150,
        size - 200, 'white')
    say(draw, (size / 2, 320), lines['sub'], kit.BOLD_FILE, 92, size - 200, gold)
    paste(image, page(late), (520, 1130), 760, turn=7)
    paste(image, page(spread + 1), (1500, 1130), 760, turn=-7)
    paste(image, page(spread), (1010, 1120), 800)
    out.append(image)

    # 2. A case is two pages.
    image, _ = sheet(lines['promoSpread'], lines['promoSpreadSub'])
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
        say(draw, (400, 520 + i * 210), text, kit.BOLD_FILE, 92, size - 480,
            'white', anchor='lm')
    out.append(image)

    os.makedirs(out_png, exist_ok=True)
    promo_doc = Document()
    kit.normal_face(promo_doc.styles['Normal'])
    section = promo_doc.sections[0]
    section.page_width = section.page_height = Inches(8)
    for side in ('left', 'right', 'top', 'bottom'):
        setattr(section, side + '_margin', Inches(0))
    for i, image in enumerate(out):
        path = os.path.join(out_png, '%s_%s_vol1_%02d.jpg' % (
            book.book, kit.file_code(book.lang), i + 1))
        image.save(path, quality=90)
        p = promo_doc.add_paragraph()
        kit.tight(p)
        p.paragraph_format.line_spacing = 1.0
        kit.picture(p, path, 8)
    promo_doc.save(out_docx)
    return len(out)
