"""Lays out the printed books (docs/features/Books.md).

Input: output/book/, written by
    dart run tool/make_book_cases.dart
    RUBY_BOOK=output/book flutter test test/book/book_test.dart
(or all three steps with `py -3 tool/make_books.py`).

Output: output/<yyyymmdd_hhmmss>/<language>/ with
    kdp_pdf/                paperback interiors, A4, mirrored margins, no bleed
    etsy_pdf/               downloads to print at home, A4 and US Letter
    etsy_promo_pdf/         square pages for the shop listing
and, with --docx, kdp_docx/, etsy_docx/ and etsy_promo_docx/. A file is
named <book>_<language>_vol1_<size>.pdf: christmas_ro_vol1_a4.pdf (owner,
2026-12-08). The PDFs are exported from the DOCX files by Word itself, so
the two always show the same pages. After a run that made every book, the
_work folder of the run and every older batch output/<yyyymmdd_hhmmss>/
are deleted (owner, 2026-12-08: "keep only the latest generated batch").

    py -3 tool/make_book.py [--lang ro,en-US] [--books detective,cat,christmas]
                            [--sample N] [--sizes a4,letter] [--docx]
                            [--no-pdf] [--keep]

Every word comes from the engine through book.json, in the book's own
language: the sentences of the game, and since 2026-12-08 the books' own
words too (headings, tips, the answer line, the promo squares: `Wording.book*`
in lib/engine/lang/, APP-L10N-004). This file holds no word a page prints.
"""

import argparse
import datetime
import io
import json
import os
import shutil
import sys

from docx import Document
from docx.enum.table import WD_CELL_VERTICAL_ALIGNMENT, WD_TABLE_ALIGNMENT
from docx.enum.text import WD_ALIGN_PARAGRAPH, WD_BREAK
from docx.oxml import OxmlElement
from docx.oxml.ns import qn
from docx.shared import Inches, Pt, RGBColor
from PIL import Image, ImageDraw, ImageFont

from book_files import (GameFonts, export_pdfs, folder_size, languages,
                        report_fonts, run_jobs, tidy)
from book_check import (CENTRE_LIMIT, check_pdf, one_page, ran_over,
                        size_of)
from book_promo import promo

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC = os.path.join(ROOT, 'output', 'book')
ART = os.path.join(ROOT, 'assets', 'art')

# The faces of the books are the four of the game, each in the job it has
# there (lib/theme/faces.dart; owner, 2026-12-01: "Use the game's pixel
# fonts"). All four are under the SIL Open Font License 1.1 and ship in
# assets/fonts with their licences in assets/licenses.
FONTS = os.path.join(ROOT, 'assets', 'fonts')
TEXT = 'VT323'            # all running text
BOLD = 'Jersey 15'        # everything bold: a face, not a weight
TEXT_FILE = os.path.join(FONTS, 'VT323-Regular.ttf')
BOLD_FILE = os.path.join(FONTS, 'Jersey15-Regular.ttf')
DISC_FILE = os.path.join(FONTS, 'GeistPixel-Square.ttf')  # a letter on a disc

# VT323 is drawn small for its size: text is set this much larger than the
# size a page asks for (the game's own factor is 1.3, `textFactor`; on paper
# 1.25 was chosen by looking at pages, 2026-12-01).
TEXT_FACTOR = 1.25
# Jersey 15 beside VT323 at the same nominal size (`boldRatio`).
BOLD_RATIO = 0.92
# VT323 gives a space the full width of a letter; the game draws a space
# 0.16 of the size narrower (`textWordGap`) and so do the books.
WORD_GAP = 0.16

# The colours of each book. Its words (title, sub, story, tips, who is
# counted) were written here until 2026-12-08 and are now said by the
# wording of the book's language (`Wording.bookLine`, `bookModeLine`;
# APP-L10N-004), English (UK) unchanged.
BOOKS = {
    'detective': {'colour': '1F3A5F', 'accent': 'E0A526'},
    'cat': {'colour': 'B5541C', 'accent': 'FFD98A'},
    'christmas': {'colour': '9B1B30', 'accent': 'F4E2B8'},
}

# The tips of the rules page, in order; the story's own last tip follows
# (`lastTip`).
TIPS = ['tip1', 'tip2', 'tip3', 'tip4', 'tip5', 'tip6']

# The line of page numbers under a case's grid: larger and darker since
# 2026-12-08 (owner, the review of the en-US book: 9 points of grey were
# hard to read; so were "2 squares" under an object, the solution captions,
# the contents' page numbers and what someone wears, set darker too).
FOOT_SIZE = 9.5
FOOT_COLOUR = '444444'

# The mark a line with a page number holds in book.json: the page puts a
# Word page field in its place.
PAGE_MARK = '{page}'


def around_page(text):
    """The words before and after the page number of a line of book.json:
    "page {page}" is ("page ", "")."""
    before, _, after = text.partition(PAGE_MARK)
    return before, after


def file_code(code):
    """A language as a file name has it: "ro", "en-gb", "pt-br"."""
    return code.lower()

SIZES = {'a4': (21 / 2.54, 29.7 / 2.54), 'letter': (8.5, 11.0)}

# The running head of every page after the title: the name, the story, and
# on a chapter's and a case's pages the place (owner, 2026-12-02: "Ruby
# Detective Sudoku · <mode name> · <place name>"); the name is the game's
# own (`appTitle`), the working title that changes with it (TODO 49).

# What heads a case's pages and its solution, in place of its title, is
# "Case 12" (`caseHeads` of book.json, `Wording.bookCase`): the titles left
# the game and the books on 2026-12-05 (owner: "please remove the level
# titles, they are nonsense anyway"; "The titles leave the books too";
# APP-UX-025).


CM = 1 / 2.54

# How much a portrait's tile is enlarged on a card (`Pictures.avatar`).
PORTRAIT_ZOOM = 1.22

# target: margins in inches (inside, outside, top, bottom), the page sizes
# it is made in, picture widths in pixels (map, solved map, glossary
# picture, practice grid, portrait on a card), JPEG quality. Etsy's
# practice grid and portrait are smaller (2026-12-02): with the practice
# grids at KDP's share the downloads came to 20.0 to 20.8 MB, over Etsy's
# 20 MB a file; at 480 pixels a practice grid of 3 inches still has the
# 160 dots an inch of Etsy's maps.
#
# KDP: the paperback is A4 only, with mirror margins of 2.4 cm inside, 1.7
# outside, 1.5 top and 1.8 bottom (owner, 2026-12-02, after advice). No
# bleed: the pages are white and nothing is printed to their edge, so the
# page is 21 x 29.7 cm as it is (with bleed it would be 21.32 x 30.33).
TARGETS = {
    'kdp': {'margins': (2.4 * CM, 1.7 * CM, 1.5 * CM, 1.8 * CM),
            'mirror': True, 'sizes': ('a4',),
            'px': (2200, 700, 640, 1210, 480), 'q': 92},
    'etsy': {'margins': (0.6, 0.6, 0.55, 0.65), 'mirror': False,
             'sizes': ('a4', 'letter'),
             # Maps 1050 pixels wide and JPEG quality 74 since 2026-12-08
             # (1150 and 80 until then): the Christmas downloads came to
             # 20.2-20.4 MB with the larger practice grids, over Etsy's 20 MB
             # a file (the coordinator's decision: under 20 MB with a margin,
             # Etsy only); quality alone took 0.2 MB off.
             'px': (1050, 420, 420, 480, 300), 'q': 74},
}

# The practice grid on the first page of a case (owner, 2026-12-02: "a
# smaller grid, grayed out for trying out ideas without messing the big
# design"): the case's own map in light grey, as wide as the page leaves
# room for between these two, in inches. The smallest is wider for a
# larger grid, so that a square still takes a pencilled letter (about
# 6.5 mm at 9x9). 0.34 a column at first: the 9x9 cases then set their
# cards at the smallest size to give the grid a whole card's width
# (looked at, 2026-12-02); 0.3 lets their statements stay larger.
PRACTICE_MAX = 3.4
# An 8x8 or 9x9 grid may grow to this where the page has the room (owner,
# 2026-12-08, the review of the en-US book: "a bigger practice grid on the
# 8x8/9x9 two-page cases"; case 54's was 0.32 inches a square).
PRACTICE_MAX_LARGE = 4.2


def practice_max(cols):
    return PRACTICE_MAX_LARGE if cols >= 8 else PRACTICE_MAX


def practice_min(cols):
    """The narrowest practice grid of a case [cols] wide: 0.3 inches a
    column, 0.34 from 8x8 since 2026-12-08 (owner: bigger on the largest
    grids; the cards are set smaller for it)."""
    return max(2.4, (0.34 if cols >= 8 else 0.3) * cols)



# ----------------------------------------------------------------- pictures

class Pictures:
    """Prepared pictures of one target, kept on disk between pages."""

    def __init__(self, work, target):
        self.dir = os.path.join(work, target)
        self.target = TARGETS[target]
        os.makedirs(self.dir, exist_ok=True)
        self.made = {}

    def _save(self, image, name, jpeg=True):
        path = os.path.join(self.dir, name + ('.jpg' if jpeg else '.png'))
        os.makedirs(os.path.dirname(path), exist_ok=True)
        if jpeg:
            image.convert('RGB').save(path, quality=self.target['q'],
                                      optimize=True)
        else:
            # Not optimised: it took half the time of a book (2026-12-02),
            # and the file is only read back into the DOCX.
            image.save(path, compress_level=3)
        return path

    @staticmethod
    def _flat(path):
        image = Image.open(path).convert('RGBA')
        white = Image.new('RGBA', image.size, 'white')
        return Image.alpha_composite(white, image).convert('RGB')

    def scaled(self, rel, kind):
        """A picture of output/book at the width its kind gets."""
        key = (rel, kind)
        if key not in self.made:
            width = self.target['px'][{'map': 0, 'solved': 1, 'term': 2}[kind]]
            image = self._flat(os.path.join(SRC, rel))
            if image.width > width:
                image = image.resize(
                    (width, round(image.height * width / image.width)),
                    Image.LANCZOS)
            self.made[key] = self._save(image, rel[:-4].replace('/', '_'))
        return self.made[key]

    def practice(self, rel):
        """The practice grid of a case: its map in light grey (owner,
        2026-12-02). Walls, area names and numbers stay a mid grey that
        reads; floors and objects go pale, so that a pencil shows on them
        and nobody takes it for the map to answer on."""
        key = (rel, 'practice')
        if key not in self.made:
            width = self.target['px'][3]
            image = self._flat(os.path.join(SRC, rel)).convert('L')
            if image.width > width:
                image = image.resize(
                    (width, round(image.height * width / image.width)),
                    Image.LANCZOS)
            # Lighter floors, darker walls, lines and numbers (owner,
            # 2026-12-08, the review of the en-US book): what is darker than
            # a floor (walls, lines, letters; up to 70) keeps 0.85 of its
            # ink, a floor (from 140) 0.22, between them a slope. Until then
            # everything kept 0.53 (a wall 120, a floor as dark as before).
            def ink(v):
                keep = 0.85 if v <= 70 else 0.22 if v >= 140 else (
                    0.85 - (v - 70) / 70 * 0.63)
                return round(255 - (255 - v) * keep)
            image = image.point(ink)
            self.made[key] = self._save(
                image, rel[:-4].replace('/', '_') + '_practice')
        return self.made[key]

    def avatar(self, person):
        """The picture on a person's card: what the game shows for them
        (their head with their looks, drawn by the game's own painter in
        test/book/book_test.dart) with no circle round it, as big as the
        circle was (owner, 2026-12-02), and at its lower right the letter
        the reader writes on the map, on a disc of the person's colour as
        the solved maps show it. A thing to find has no letter and no gold
        ring; whoever has no drawing is already a lettered disc."""
        key = ('avatar', person['face'], person['letter'], person['colour'],
               person['hasLetter'], person['lettered'])
        if key in self.made:
            return self.made[key]
        size = self.target['px'][4]
        face = Image.open(os.path.join(SRC, person['face'])).convert('RGBA')
        image = Image.new('RGBA', (size, size), (255, 255, 255, 0))
        if person['lettered']:
            face = face.resize((size, size), Image.LANCZOS)
            image.alpha_composite(face)
        else:
            # A head is drawn on about three fifths of its tile: the tile
            # is enlarged by PORTRAIT_ZOOM round the middle of the drawing,
            # so that a bare head comes out about as wide as the circle it
            # stood in until 2026-12-02, and a head whose hat or scarf
            # would leave the picture is enlarged only as far as it fits.
            box = face.getchannel('A').point(
                lambda v: 255 if v > 24 else 0).getbbox() or (
                0, 0, face.width, face.height)
            bw, bh = box[2] - box[0], box[3] - box[1]
            zoom = min(PORTRAIT_ZOOM, face.width / bw, face.height / bh)
            zoom *= size / face.width
            face = face.crop(box).resize(
                (round(bw * zoom), round(bh * zoom)), Image.LANCZOS)
            image.alpha_composite(face, ((size - face.width) // 2,
                                         (size - face.height) // 2))
        if not person['lettered'] and person['hasLetter']:
            # The letter at the lower right corner, where a round head
            # leaves the most room.
            colour = tuple(int(person['colour'][i:i + 2], 16)
                           for i in (1, 3, 5))
            r = size * 0.16
            x = y = size - r - 2
            draw = ImageDraw.Draw(image)
            draw.ellipse((x - r, y - r, x + r, y + r), fill=colour + (255,),
                         outline='white', width=round(size / 60))
            bold = ImageFont.truetype(DISC_FILE, round(r * 1.25))
            draw.text((x, y), person['letter'], fill='white', font=bold,
                      anchor='mm')
        name = 'avatar_%d' % len(self.made)
        self.made[key] = self._save(image, name, jpeg=False)
        return self.made[key]

    def thing(self, art):
        key = ('thing', art)
        if key not in self.made:
            image = Image.open(os.path.join(ART, art + '.png')).convert('RGBA')
            image.thumbnail((260, 260), Image.LANCZOS)
            self.made[key] = self._save(image, 'thing_' + art.replace('/', '_'),
                                        jpeg=False)
        return self.made[key]


# --------------------------------------------------------------- docx helpers

def hex_rgb(value):
    return RGBColor(int(value[0:2], 16), int(value[2:4], 16),
                    int(value[4:6], 16))


def tint(value, keep):
    """A colour mixed with white: keep 0.15 is a pale wash."""
    value = value.lstrip('#')
    return ''.join('%02X' % round(255 - (255 - int(value[i:i + 2], 16)) * keep)
                   for i in (0, 2, 4))


def shade(cell, fill):
    pr = cell._tc.get_or_add_tcPr()
    shd = OxmlElement('w:shd')
    shd.set(qn('w:val'), 'clear')
    shd.set(qn('w:color'), 'auto')
    shd.set(qn('w:fill'), fill)
    pr.append(shd)


def cell_margins(cell, top=60, bottom=60, left=90, right=90):
    pr = cell._tc.get_or_add_tcPr()
    mar = OxmlElement('w:tcMar')
    for side, value in (('top', top), ('left', left), ('bottom', bottom),
                        ('right', right)):
        node = OxmlElement('w:' + side)
        node.set(qn('w:w'), str(value))
        node.set(qn('w:type'), 'dxa')
        mar.append(node)
    pr.append(mar)


def cell_border(cell, colour='FFFFFF', size=0):
    pr = cell._tc.get_or_add_tcPr()
    borders = OxmlElement('w:tcBorders')
    for side in ('top', 'left', 'bottom', 'right'):
        node = OxmlElement('w:' + side)
        node.set(qn('w:val'), 'single' if size else 'nil')
        node.set(qn('w:sz'), str(size))
        node.set(qn('w:color'), colour)
        borders.append(node)
    pr.append(borders)


def plain_table(doc_or_cell, rows, cols, widths):
    """A table with no lines, fixed columns, rows that do not split."""
    table = doc_or_cell.add_table(rows=rows, cols=cols)
    table.alignment = WD_TABLE_ALIGNMENT.CENTER
    table.autofit = False
    pr = table._tbl.tblPr
    layout = OxmlElement('w:tblLayout')
    layout.set(qn('w:type'), 'fixed')
    pr.append(layout)
    for row in table.rows:
        tr = row._tr.get_or_add_trPr()
        tr.append(OxmlElement('w:cantSplit'))
        for i, cell in enumerate(row.cells):
            cell.width = Inches(widths[i])
            cell_border(cell)
    return table


def clear(cell):
    """The empty first paragraph of a cell, tightened."""
    p = cell.paragraphs[0]
    tight(p)
    return p


def tight(p, before=0, after=0, line=None):
    f = p.paragraph_format
    f.space_before = Pt(before)
    f.space_after = Pt(after)
    if line:
        f.line_spacing = line
    return p


def face(r, name):
    """The one face of a run, for every script Word may think it is."""
    fonts = r._element.get_or_add_rPr().get_or_add_rFonts()
    for kind in ('w:ascii', 'w:hAnsi', 'w:eastAsia', 'w:cs'):
        fonts.set(qn(kind), name)


def run(p, text, size=10, bold=False, italic=False, colour=None):
    """Text of the page. `bold` is the bold face at its own size, never a
    weight; `italic` is accepted and not drawn, because a pixel face has no
    italic and a slant laid on it is hard to read (as in the game)."""
    points = size * TEXT_FACTOR * (BOLD_RATIO if bold else 1)
    points = round(points * 2) / 2
    text = printable(text)
    first = None
    # A space of the text face is drawn narrower: each run of spaces is a
    # run of its own with its letters set closer.
    pieces = [text] if bold or ' ' not in text else _split_spaces(text)
    for piece in pieces:
        r = p.add_run(piece)
        face(r, BOLD if bold else TEXT)
        r.font.size = Pt(points)
        r.bold = False
        r.italic = False
        if colour:
            r.font.color.rgb = hex_rgb(colour)
        if not bold and piece.strip(' ') == '' and piece:
            spacing = OxmlElement('w:spacing')
            spacing.set(qn('w:val'), str(-round(points * WORD_GAP * 20)))
            r._element.rPr.append(spacing)
        first = first or r
    if first is None:
        first = p.add_run('')
        face(first, BOLD if bold else TEXT)
        first.font.size = Pt(points)
        if colour:
            first.font.color.rgb = hex_rgb(colour)
    return first


def printable(text):
    """[text] in letters the game's faces have: the narrow no-break space
    French puts before a colon or a question mark (`frTypo`) is in none of
    the four faces, and Word would set it in a face of its own; a no-break
    space keeps the line from breaking there just the same (2026-12-08,
    the French books)."""
    return text.replace(' ', ' ')


def _split_spaces(text):
    out, word = [], ''
    for ch in text:
        if (ch == ' ') != (word[-1:] == ' ') and word:
            out.append(word)
            word = ''
        word += ch
    if word:
        out.append(word)
    return out


# ------------------------------------------------------------ measuring text

# Line heights of the two faces as Word sets them (single spacing), as a
# share of the size in points: VT323 from its usWinAscent + usWinDescent
# (1040 + 240 of 1000), Jersey 15 (1054 + 300 of 1350).
TEXT_LINE = 1.28
BOLD_LINE = 1.003
_MEASURE = {}


def _measure_font(bold):
    if bold not in _MEASURE:
        _MEASURE[bold] = ImageFont.truetype(BOLD_FILE if bold else TEXT_FILE,
                                            200)
    return _MEASURE[bold]


def text_width(text, size, bold=False):
    """Inches that `text` takes when run() sets it at nominal `size`."""
    points = size * TEXT_FACTOR * (BOLD_RATIO if bold else 1)
    width = _measure_font(bold).getlength(text) / 200 * points
    if not bold:
        width -= text.count(' ') * points * WORD_GAP
    return width / 72


def count_lines(pieces, size, width):
    """How many lines a sentence of pieces ({'t', 'b', 'term'}, as in
    book.json) takes in a box `width` inches wide: greedy, word by word, as
    Word breaks a line. A piece that links to a word is bold."""
    words = [[0.0, 0.0]]          # [width of the word, width of the space]
    for piece in pieces:
        bold = bool(piece.get('b') or piece.get('term'))
        for i, part in enumerate(piece['t'].split(' ')):
            if i > 0:
                words[-1][1] = text_width(' ', size, bold)
                words.append([0.0, 0.0])
            words[-1][0] += text_width(part, size, bold)
    lines, used = 1, 0.0
    for i, (w, space) in enumerate(words):
        if used and used + w > width:
            lines += 1
            used = 0.0
        used += w + space
    return lines


def marked(p, text, size=10, italic=False, colour=None):
    """Text with ** around its bold words."""
    for i, part in enumerate(text.split('**')):
        if part:
            run(p, part, size, bold=i % 2 == 1, italic=italic, colour=colour)


_bookmark_id = [100]


def bookmark(p, name):
    start = OxmlElement('w:bookmarkStart')
    _bookmark_id[0] += 1
    start.set(qn('w:id'), str(_bookmark_id[0]))
    start.set(qn('w:name'), name)
    end = OxmlElement('w:bookmarkEnd')
    end.set(qn('w:id'), str(_bookmark_id[0]))
    p._p.insert(0, start)
    p._p.append(end)


def link(p, anchor, text, size=10, bold=True, italic=False, colour=None):
    """Words that jump to a bookmark. They look like the bold key words
    around them: no underline and no blue (owner, 2026-11-26)."""
    node = OxmlElement('w:hyperlink')
    node.set(qn('w:anchor'), anchor)
    node.set(qn('w:history'), '1')
    before = len(p.runs)
    run(p, text, size, bold=bold, italic=italic, colour=colour)
    for r in p.runs[before:]:
        p._p.remove(r._element)
        node.append(r._element)
    p._p.append(node)


def spans(p, pieces, size, links):
    for piece in pieces:
        if piece['term'] and piece['term'] in links:
            link(p, 'term_' + piece['term'], piece['t'], size)
        else:
            run(p, piece['t'], size, bold=piece['b'])


def field(p, code, shown, size=10, bold=False, colour=None):
    """A Word field (PAGE, PAGEREF): Word fills it in when it opens the file
    to export the PDF."""
    for kind, text in (('begin', None), (None, code), ('separate', None),
                       (None, shown), ('end', None)):
        r = run(p, '', size, bold=bold, colour=colour)
        if kind:
            char = OxmlElement('w:fldChar')
            char.set(qn('w:fldCharType'), kind)
            r._element.append(char)
        elif text is code:
            instr = OxmlElement('w:instrText')
            instr.set(qn('xml:space'), 'preserve')
            instr.text = ' %s ' % code
            r._element.append(instr)
        else:
            r.text = text


def hairline(p):
    """An empty paragraph one point high: exact spacing, and a mark of one
    point, so that the line does not grow to the size of the Normal face."""
    tight(p)
    p.paragraph_format.line_spacing = Pt(1)
    p.paragraph_format.line_spacing_rule = 4      # WD_LINE_SPACING.EXACTLY
    rpr = p._p.get_or_add_pPr().find(qn('w:rPr'))
    if rpr is None:
        rpr = OxmlElement('w:rPr')
        p._p.get_or_add_pPr().append(rpr)
    for tag in ('w:sz', 'w:szCs'):
        node = OxmlElement(tag)
        node.set(qn('w:val'), '2')
        rpr.append(node)
    return p


def page_break(doc):
    p = doc.add_paragraph()
    tight(p)
    p.add_run().add_break(WD_BREAK.PAGE)
    return p


def normal_face(style):
    """The face of every paragraph that holds no words (an empty line, the
    mark at the end of a picture), so that no face of Word's own gets into
    a file. Its size stays 10 points: the gaps of the pages are built on
    it."""
    style.font.name = TEXT
    fonts = style.element.get_or_add_rPr().get_or_add_rFonts()
    for kind in ('w:ascii', 'w:hAnsi', 'w:eastAsia', 'w:cs'):
        fonts.set(qn(kind), TEXT)
    for theme in ('w:asciiTheme', 'w:hAnsiTheme', 'w:eastAsiaTheme',
                  'w:cstheme'):
        if fonts.get(qn(theme)) is not None:
            del fonts.attrib[qn(theme)]
    style.font.size = Pt(10)


def picture(p, path, width):
    p.add_run().add_picture(path, width=Inches(width))


# -------------------------------------------------------------------- pages

class Book:
    def __init__(self, book, size, target, work, sample=None, measured=None,
                 lang='en-GB', words_room=None, howto_room=None,
                 see_room=None, tight=None):
        self.book = book
        # How much of a page of words, and of the rules page, the estimates
        # may fill (`words_plan`, `howto_sizes`).
        self.words_room = words_room or self.WORDS_ROOM
        self.howto_room = howto_room or self.HOWTO_ROOM
        self.see_room = see_room or self.SEE_ROOM
        # Cases whose page of cards ran over in a first PDF, by id, and how
        # many times: their cards are planned for less of the page
        # (`card_room`).
        self.tight = dict(tight or {})
        # The language of the book (APP-L10N-004): its book.json is
        # output/book/<lang>/<book>/book.json, and every word comes from it.
        self.lang = lang
        # Where the cards of a two-page case end, in inches below the top
        # of the text, as measured in a first PDF (`main`): the practice
        # grid under them then takes the room there is and is centred in it.
        self.measured = measured or {}
        self.words = BOOKS[book]
        self.size = size
        self.target = target
        self.data = json.load(io.open(
            os.path.join(SRC, lang, book, 'book.json'), encoding='utf-8'))
        # The books' own words in the book's language (`bookWords` in
        # test/book/book_test.dart).
        self.text = self.data['words']
        self.lines = self.text['lines']
        self.cases = self.data['cases']
        if sample:
            # Whole chapters, so that the sample reads like the book.
            keep = []
            for i in range(len(self.data['chapters'])):
                keep += self.of_chapter(i)[:sample]
            self.cases = keep
        used = set()
        for case in self.cases:
            used.update(case['terms'])
        self.terms = [t for t in self.data['terms']
                      if t['id'] in used or t['id'] == 'rowcol']
        self.links = {t['id'] for t in self.terms}
        self.pictures = Pictures(work, target)
        spec = TARGETS[target]
        self.page_w, self.page_h = SIZES[size]
        inside, outside, top, bottom = spec['margins']
        self.margins = spec['margins']
        self.w = self.page_w - inside - outside
        self.h = self.page_h - top - bottom
        self.doc = Document()
        section = self.doc.sections[0]
        section.page_width = Inches(self.page_w)
        section.page_height = Inches(self.page_h)
        section.left_margin = Inches(inside)
        section.right_margin = Inches(outside)
        section.top_margin = Inches(top)
        section.bottom_margin = Inches(bottom)
        section.footer_distance = Inches(0.3)
        section.header_distance = Inches(0.3)
        settings = self.doc.settings.element
        if spec['mirror']:
            settings.insert(0, OxmlElement('w:mirrorMargins'))
        # Keep the pictures at the size they were made: Word would bring
        # them down to 220 dots per inch on saving.
        settings.append(OxmlElement('w:doNotAutoCompressPictures'))
        style = self.doc.styles['Normal']
        normal_face(style)
        footer = section.footer.paragraphs[0]
        footer.alignment = WD_ALIGN_PARAGRAPH.CENTER
        field(footer, 'PAGE', '1', size=9, colour='666666')
        self.number = {case['id']: i + 1 for i, case in enumerate(self.cases)}
        self.first = True
        # The page being written (from 1), where each case and chapter
        # starts, and the Notes pages put in as filler: every part knows
        # how many pages it takes, and `check_pdf` checks the PDF against
        # these numbers (a part that ran over moves everything after it).
        self.page = 0
        self.at = {}
        self.fillers = []
        # The width of each practice grid of a two-page case, in inches, and
        # the cases whose grid stands beside the last card.
        self.grids = {}
        self.besides = []
        # Cases whose practice grid is narrower than `practice_min`.
        self.cramped = []

    def case_head(self, n):
        """"Case 12": what heads a case's pages and its solution."""
        return self.text['caseHeads'][n - 1]

    def page_words(self, page):
        """"page 10" (`bookPage`), the page given as a number."""
        return self.text['page'].replace(PAGE_MARK, str(page))

    def name(self):
        """The book's name: "Ruby Detective Sudoku · Christmas · Volume 1 ·
        English" (owner, 2026-12-08: "Volume 1, <Language>, <mode>")."""
        return '  \u00b7  '.join((self.text['title'], self.text['mode'],
                                   self.text['volume'], self.text['language']))

    def of_chapter(self, index):
        """The cases of chapter [index] (from 0). By the chapter's number
        and not by its place: the Christmas book visits each of its four
        places three times."""
        return [c for c in self.cases if c['chapter'] == index + 1]

    def places(self):
        return len({chapter['id'] for chapter in self.data['chapters']})

    def undrawn(self):
        """The objects of this book that have no drawing, and the cases
        whose map shows one of them as a labelled shape. A book is not for
        sale while this is not empty (docs/features/Books.md)."""
        names, cases = set(), []
        for case in self.cases:
            chapter = self.data['chapters'][case['chapter'] - 1]
            art = {o['name']: o['art'] for o in chapter['objects']}
            missing = [k['name'] for k in case['kinds'] if not art.get(k['name'])]
            if missing:
                names.update(missing)
                cases.append(case['id'])
        return sorted(names), cases

    # -- small pieces

    def heading(self, text, size=22, anchor=None, after=8):
        p = self.doc.add_paragraph()
        tight(p, after=after)
        run(p, text, size, bold=True, colour=self.words['colour'])
        if anchor:
            bookmark(p, anchor)
        return p

    def brand(self, place=None):
        """The running head: "Ruby Detective Sudoku · Cat · Train",
        the place only on the pages of a chapter and its cases (owner,
        2026-12-02)."""
        parts = [self.text['title'], self.text['mode']] + (
            [place] if place else [])
        p = self.doc.add_paragraph()
        tight(p, after=2)
        run(p, '  ·  '.join(parts).upper(), 8, bold=True,
            colour='999999')
        return p

    def place_of(self, case):
        return self.data['chapters'][case['chapter'] - 1]['name']

    def new_page(self):
        if self.first:
            self.first = False
        else:
            page_break(self.doc)
        self.page += 1
        return self.page

    # -- front matter

    def title_page(self):
        self.new_page()
        doc = self.doc
        for _ in range(3):
            tight(doc.add_paragraph())
        p = doc.add_paragraph()
        p.alignment = WD_ALIGN_PARAGRAPH.CENTER
        tight(p, after=4)
        run(p, self.text['title'], 40, bold=True, colour=self.words['colour'])
        # The rest of the book's name under it: "Christmas · Volume 1 ·
        # English" (owner, 2026-12-08).
        p = doc.add_paragraph()
        p.alignment = WD_ALIGN_PARAGRAPH.CENTER
        tight(p, after=8)
        run(p, '  \u00b7  '.join((self.text['mode'], self.text['volume'],
                                  self.text['language'])), 16, bold=True,
            colour='666666')
        p = doc.add_paragraph()
        p.alignment = WD_ALIGN_PARAGRAPH.CENTER
        tight(p, after=18)
        run(p, self.lines['sub'], 18, colour='444444')
        # A map from the middle of the book as the picture of the title.
        case = self.cases[len(self.cases) * 2 // 3]
        p = doc.add_paragraph()
        p.alignment = WD_ALIGN_PARAGRAPH.CENTER
        tight(p, after=16)
        picture(p, self.pictures.scaled(case['maps'][0], 'map'),
                min(self.w * 0.72, 5.2))
        p = doc.add_paragraph()
        p.alignment = WD_ALIGN_PARAGRAPH.CENTER
        tight(p, after=6)
        # The counts of the whole book (with --sample too).
        run(p, self.text['titleCounts'], 13, bold=True)
        p = doc.add_paragraph()
        p.alignment = WD_ALIGN_PARAGRAPH.CENTER
        run(p, self.lines['story'], 11, italic=True, colour='444444')

    def contents_page(self):
        self.new_page()
        self.brand()
        self.heading(self.lines['contents'])
        # The page number first, then the part; a chapter as "1. Home",
        # its levels after it (owner, 2026-12-07, problem 130: "should
        # start with the page number on the left side, followed by the
        # chapters"; until then the chapter's number stood on the left and
        # the page on the right).
        widths = [0.6, self.w - 0.6]
        table = plain_table(self.doc, 0, 2, widths)

        def line(text, anchor, bold=False, after=''):
            cells = table.add_row().cells
            for i, cell in enumerate(cells):
                cell.width = Inches(widths[i])
                cell_border(cell)
            field(clear(cells[0]), 'PAGEREF %s \\h' % anchor, '0', 11,
                  colour='555555')
            p = clear(cells[1])
            link(p, anchor, text, 11, bold=bold)
            if after:
                run(p, after, 11, colour='555555')

        line(self.lines['howToPlay'], 'howto')
        line(self.lines['wordsTitle'], 'words')
        for i, chapter in enumerate(self.data['chapters']):
            line(self.chapter_line(i, chapter), 'chapter_%d' % (i + 1),
                 bold=True, after='   (%s)' % ', '.join(
                     self.levels(self.of_chapter(i), 'level')))
        line(self.lines['solutions'], 'solutions')

    @staticmethod
    def chapter_line(index, chapter):
        """"1. Home": a chapter in the contents (owner, 2026-12-07)."""
        return '%d. %s' % (index + 1, chapter['name'])

    @staticmethod
    def levels(cases, field='tier'):
        """The levels of [cases] in order, as [field] says them: 'tier'
        ("Very easy") or 'level' ("very easy", as the contents list it)."""
        out = []
        for c in cases:
            if c[field] not in out:
                out.append(c[field])
        return out

    # The sizes of the rules page: its steps, its tips and its three
    # pictures of words; and smaller ones for a language whose rules
    # page would run over at them (2026-12-08: the French cats book's ran
    # onto a blank page).
    HOWTO_SIZES = ((11.5, 10.5, 9.5), (10.5, 9.5, 9), (10, 9, 8.5))

    def howto_height(self, sizes):
        """Inches the rules page takes at [sizes] (`HOWTO_SIZES`), estimated
        from the faces' own measures; on the large side."""
        step, tip, term = sizes
        pt = 1 / 72

        def lines(text, size, width):
            return count_lines(
                [{'t': part, 'b': i % 2 == 1, 'term': None}
                 for i, part in enumerate(text.split('**')) if part],
                size, width)

        h = 8 * TEXT_FACTOR * BOLD_RATIO * BOLD_LINE * pt + 2 * pt
        h += 22 * TEXT_FACTOR * BOLD_RATIO * BOLD_LINE * pt + 8 * pt
        h += lines(self.lines['story'], 12, self.w) * (
            12 * TEXT_FACTOR * TEXT_LINE * pt) + 10 * pt
        for text in self.data['howToPlay']:
            h += lines(text, step, self.w - 0.5 - 0.15) * (
                step * TEXT_FACTOR * TEXT_LINE * 1.15 * pt) + 8 * pt
        # The worked example: its grid beside its lines.
        h += 6 * pt + max(self.EXAMPLE_SIDE + 0.15, lines(
            self.lines['example'], step,
            self.w - self.EXAMPLE_SIDE - 0.4) * (
                step * TEXT_FACTOR * TEXT_LINE * 1.1 * pt)) + 8 * pt
        first = [t for t in self.terms if t['id'] in ('rowcol', 'on', 'beside')]
        if first:
            h += 4 * pt + max(self.term_height(t, 3, term) for t in first)
        return h

    # The width of the worked example's grid on the rules page, in inches.
    EXAMPLE_SIDE = 1.7

    # The size of the tips, on a page of their own since 2026-12-08.
    TIP_SIZE = 12

    # How much of the page the rules may fill by the estimate before the
    # smaller sizes are taken: every English rules page is estimated at up
    # to 1.045 pages and fits at the larger ones; the French cats book's, at
    # 1.153, ran over (2026-12-08); 1.0 since the worked example came on
    # it the same afternoon.
    HOWTO_ROOM = 1.0

    def howto_sizes(self):
        """The sizes of the rules page: the larger ones when the page holds
        them by the estimate (`howto_height`), else the smaller ones."""
        for sizes in self.HOWTO_SIZES:
            if self.howto_height(sizes) <= (
                    self.h - self.PAGE_END) * self.howto_room:
                return sizes
        return self.HOWTO_SIZES[-1]

    def howto_page(self):
        self.at['howto'] = self.new_page()
        step_size, _, term_size = self.howto_sizes()
        self.brand()
        self.heading(self.lines['howToPlay'], anchor='howto')
        p = self.doc.add_paragraph()
        tight(p, after=10)
        run(p, self.lines['story'], 12, italic=True, colour='444444')
        steps = self.data['howToPlay']
        table = plain_table(self.doc, len(steps), 2, [0.5, self.w - 0.5])
        for i, text in enumerate(steps):
            cells = table.rows[i].cells
            p = clear(cells[0])
            run(p, '%d' % (i + 1), 20, bold=True, colour=self.words['colour'])
            p = clear(cells[1])
            tight(p, after=8, line=1.15)
            marked(p, text, step_size)
        # The worked example (owner, 2026-12-08, the review of the en-US
        # book): a small solved 3x3 grid and what it shows.
        if self.data.get('example'):
            # A paragraph between the two tables: Word joins two tables that
            # touch into one, with one set of column widths.
            tight(self.doc.add_paragraph(), after=2)
            table = plain_table(self.doc, 1, 2, [
                self.EXAMPLE_SIDE + 0.2, self.w - self.EXAMPLE_SIDE - 0.2])
            left, right = table.rows[0].cells
            left.vertical_alignment = WD_CELL_VERTICAL_ALIGNMENT.CENTER
            right.vertical_alignment = WD_CELL_VERTICAL_ALIGNMENT.CENTER
            p = clear(left)
            p.alignment = WD_ALIGN_PARAGRAPH.CENTER
            picture(p, self.pictures.scaled(self.data['example'], 'term'),
                    self.EXAMPLE_SIDE)
            p = clear(right)
            tight(p, line=1.1)
            marked(p, self.lines['example'], step_size, colour='222222')
            tight(self.doc.add_paragraph(), after=2)
        # The three pictures a newcomer needs first.
        first = [t for t in self.terms if t['id'] in ('rowcol', 'on', 'beside')]
        if first:
            tight(self.doc.add_paragraph(), after=4)
            self.term_table(first, 3, size=term_size, anchors=False)
        # The tips on a page of their own (2026-12-08: the worked example
        # took their room).
        self.new_page()
        self.brand()
        self.heading(self.lines['stuck'], after=10)
        for text in [self.lines[t] for t in TIPS] + [self.lines['lastTip']]:
            p = self.doc.add_paragraph()
            tight(p, after=8, line=1.15)
            p.paragraph_format.left_indent = Inches(0.25)
            p.paragraph_format.first_line_indent = Inches(-0.25)
            run(p, '•  ' + text, self.TIP_SIZE, colour='222222')

    def term_table(self, terms, cols, size=None, anchors=True):
        size = size or self.TERM_SIZE
        width = self.w / cols
        rows = (len(terms) + cols - 1) // cols
        table = plain_table(self.doc, rows, cols, [width] * cols)
        for i, term in enumerate(terms):
            cell = table.rows[i // cols].cells[i % cols]
            cell_margins(cell, top=70, bottom=110)
            p = clear(cell)
            p.alignment = WD_ALIGN_PARAGRAPH.CENTER
            tight(p, after=2)
            run(p, term['title'], size + 1.5, bold=True,
                colour=self.words['colour'])
            if anchors:
                bookmark(p, 'term_' + term['id'])
            if term['picture']:
                p = cell.add_paragraph()
                p.alignment = WD_ALIGN_PARAGRAPH.CENTER
                tight(p, after=1)
                # Nine to a page: on the shorter Letter page the picture
                # gives way, so that the page stays one page (the first
                # page of words ran over at KDP's Letter margins once the
                # explanations grew, 2026-12-01).
                tall = min(1.45, (self.h - 5.9) / 3) if cols == 3 else 1.45
                picture(p, self.pictures.scaled(term['picture'], 'term'),
                        min(width - 0.3, 2.3) if term['wide']
                        else min(width - 0.5, tall))
                if term.get('example'):
                    p = cell.add_paragraph()
                    p.alignment = WD_ALIGN_PARAGRAPH.CENTER
                    tight(p, after=2)
                    marked(p, term['example'], size, italic=True)
            # The explanation left-aligned, larger and darker than until
            # 2026-12-08 (owner, the review of the en-US book: centred grey
            # paragraphs of 9 points were hard to follow from line to line).
            p = cell.add_paragraph()
            p.alignment = WD_ALIGN_PARAGRAPH.LEFT
            tight(p, line=1.05)
            marked(p, term['text'], size, colour='1F1F1F')

    # The size the words of a picture of a word are set in (`term_table`):
    # 9.5 since 2026-12-08 (9 until then).
    TERM_SIZE = 9.5

    def term_height(self, term, cols=3, size=TERM_SIZE):
        """Inches a picture of a word takes in `term_table`, estimated from
        the faces' own measures (`count_lines`); on the large side."""
        pt = 1 / 72
        width = self.w / cols
        inner = width - 2 * 90 / 1440

        def pieces(text):
            return [{'t': part, 'b': i % 2 == 1, 'term': None}
                    for i, part in enumerate(text.split('**')) if part]

        h = (70 + 110) / 1440
        h += count_lines(pieces(term['title']), size + 1.5, inner) * (
            (size + 1.5) * TEXT_FACTOR * BOLD_RATIO * BOLD_LINE * pt) + 2 * pt
        if term['picture']:
            with Image.open(os.path.join(SRC, term['picture'])) as image:
                ratio = image.height / image.width
            tall = min(1.45, (self.h - 5.9) / 3) if cols == 3 else 1.45
            shown = (min(width - 0.3, 2.3) if term['wide']
                     else min(width - 0.5, tall))
            h += shown * ratio + 4 * pt
            if term.get('example'):
                h += count_lines(pieces(term['example']), size, inner) * (
                    size * TEXT_FACTOR * TEXT_LINE * pt) + 2 * pt
        h += count_lines(pieces(term['text']), size, inner) * (
            size * TEXT_FACTOR * TEXT_LINE * 1.05 * pt)
        return h

    def words_plan(self):
        """The pictures of the words, page by page: rows of three, as many
        rows as the page holds by the estimate (`term_height`), nine at
        most. Nine to a page in English; a language whose explanations are
        longer gets fewer on a page, so that no page runs onto the next and
        the cases stay on the pages the plan gives them (2026-12-08: the
        Romanian pages of words ran over at nine)."""
        pt = 1 / 72
        head = (8 * TEXT_FACTOR * BOLD_RATIO * BOLD_LINE * pt + 2 * pt
                + 22 * TEXT_FACTOR * BOLD_RATIO * BOLD_LINE * pt + 2 * pt
                + count_lines([{'t': self.lines['wordsNote'], 'b': False,
                                'term': None}], 9.5, self.w)
                * 9.5 * TEXT_FACTOR * TEXT_LINE * pt + 6 * pt)
        room = (self.h - head - self.PAGE_END) * self.words_room
        rows = [self.terms[i:i + 3] for i in range(0, len(self.terms), 3)]
        pages, page, used = [], [], 0.0
        for row in rows:
            tall = max(self.term_height(t) for t in row)
            if page and (used + tall > room or len(page) >= 9):
                pages.append(page)
                page, used = [], 0.0
            page += row
            used += tall
        if page:
            pages.append(page)
        return pages

    # How much of a page of words the estimate may fill. The estimate errs on
    # the large side: every English page of nine is estimated at up to 1.112
    # pages and fits, Romanian ones at 1.12 to 1.20 ran over (2026-12-08);
    # 1.05 since the larger explanations of that afternoon, when English
    # pages of nine ran over at 1.115. A
    # book whose pages of words still run over is laid out again with less
    # (`make_language`).
    WORDS_ROOM = 1.05

    def words_pages(self):
        pages = self.words_plan()
        for n, terms in enumerate(pages):
            self.new_page()
            self.brand()
            self.heading(self.lines['wordsTitle'],
                         anchor='words' if n == 0 else None, after=2)
            p = self.doc.add_paragraph()
            tight(p, after=6)
            run(p, self.lines['wordsNote'], 9.5, italic=True, colour='444444')
            self.term_table(terms, 3)
        return len(pages)

    # A Notes page is ruled (owner, 2026-12-07: "the Notes page should have
    # horizontal grid lines"): lines this far apart, in inches, about the
    # 8 mm of ruled paper.
    RULE_GAP = 0.32

    def notes_page(self):
        """A ruled page: as filler, so that a two-page case starts on a left
        page (owner, 2026-12-07), and as a place to write."""
        self.fillers.append(self.new_page())
        self.brand()
        self.heading(self.lines['notes'], after=6)
        # A table of rows of a fixed height, each with a line under it:
        # paragraphs with a border would be drawn as one box by Word.
        lines = int((self.h - 1.0) / self.RULE_GAP)
        table = plain_table(self.doc, lines, 1, [self.w])
        for row in table.rows:
            tr = row._tr.get_or_add_trPr()
            height = OxmlElement('w:trHeight')
            height.set(qn('w:val'), str(round(self.RULE_GAP * 1440)))
            height.set(qn('w:hRule'), 'exact')
            tr.append(height)
            cell = row.cells[0]
            borders = cell._tc.get_or_add_tcPr().find(qn('w:tcBorders'))
            bottom = borders.find(qn('w:bottom'))
            bottom.set(qn('w:val'), 'single')
            bottom.set(qn('w:sz'), '4')
            bottom.set(qn('w:color'), 'BBBBBB')
            hairline(cell.paragraphs[0])

    # -- chapters and cases

    def chapter_spread(self, index, chapter, cases):
        doc = self.doc
        # A chapter's two pages may start on any page: they are read one
        # after the other, not side by side, and a filler page before a
        # chapter would only add blank paper (2026-12-07, with the one-page
        # cases).
        self.at['chapter_%d' % (index + 1)] = self.new_page()
        self.brand(chapter['name'])
        for _ in range(4):
            tight(doc.add_paragraph())
        p = doc.add_paragraph()
        tight(p)
        run(p, self.text['chapterHeads'][index], 16, italic=True,
            colour='888888')
        self.heading(chapter['name'], 34, anchor='chapter_%d' % (index + 1),
                     after=4)
        p = doc.add_paragraph()
        tight(p, after=22)
        run(p, ' \u00b7 '.join(self.levels(cases)).upper(), 10, bold=True,
            colour='B03A2E')
        # Each case as "page 10   4\u00d74   Case 1": the page first, then the
        # size, then the case (owner, 2026-12-07, problem 131). No place:
        # it is the chapter's on every line.
        widths = [1.1, 0.9, self.w - 2.0]
        table = plain_table(doc, len(cases), 3, widths)
        for i, case in enumerate(cases):
            cells = table.rows[i].cells
            n = self.number[case['id']]
            p = clear(cells[0])
            before, after = around_page(self.text['page'])
            if before:
                run(p, before, 11, colour='666666')
            field(p, 'PAGEREF case_%d \\h' % n, '0', 11, colour='666666')
            if after:
                run(p, after, 11, colour='666666')
            run(clear(cells[1]), size_of(case), 11, colour='666666')
            link(clear(cells[2]), 'case_%d' % n, self.case_head(n), 13)
            for cell in cells:
                cell_margins(cell, top=90, bottom=90)

        # The next page: what the grids of this place show.
        self.new_page()
        self.brand(chapter['name'])
        self.heading(self.lines['seeTitle'], 18, after=10)
        for on, title, note in (
                (True, self.lines['canBeOnTitle'],
                 self.lines['canBeOnNote']),
                (False, self.lines['nobodyOnTitle'],
                 self.lines['nobodyOnNote'])):
            things = [o for o in chapter['objects'] if o['on'] == on]
            if not things:
                continue
            p = doc.add_paragraph()
            tight(p, before=8, after=1)
            run(p, title, 13, bold=True)
            p = doc.add_paragraph()
            tight(p, after=6)
            run(p, note, 9.5, italic=True, colour='555555')
            # A place has up to 34 objects since 2026-12-01: five or six
            # to a row and each picture inside one box, so that the page
            # stays one page and the chapter's cases stay on left pages;
            # six and smaller where the names of a language would make the
            # page run over (`see_layout`, 2026-12-08).
            cols, box_h, name_size = self.see_layout(chapter)
            box_w = min(self.w / cols - 0.2, 1.0)
            rows = (len(things) + cols - 1) // cols
            table = plain_table(doc, rows, cols, [self.w / cols] * cols)
            for i, thing in enumerate(things):
                cell = table.rows[i // cols].cells[i % cols]
                cell_margins(cell, top=50, bottom=70, left=30, right=30)
                p = clear(cell)
                p.alignment = WD_ALIGN_PARAGRAPH.CENTER
                if thing['art']:
                    # Every drawing a grid may show of it, side by side
                    # (2026-12-08: two rocks drawn apart were read as a
                    # "rock" and a "big rock").
                    arts = [thing['art']] + list(thing.get('more') or [])
                    for art in arts:
                        path = self.pictures.thing(art)
                        with Image.open(path) as image:
                            ratio = image.width / image.height
                        picture(p, path, min(box_w / len(arts) - 0.02,
                                             box_h * ratio))
                    p = cell.add_paragraph()
                    p.alignment = WD_ALIGN_PARAGRAPH.CENTER
                    tight(p)
                run(p, thing.get('said') or thing['name'], name_size,
                    bold=True)
                note = thing.get('squaresNote')
                if note:
                    p = cell.add_paragraph()
                    p.alignment = WD_ALIGN_PARAGRAPH.CENTER
                    tight(p)
                    run(p, note, 9, italic=True, colour='333333')
        p = doc.add_paragraph()
        tight(p, before=14, after=2)
        run(p, self.lines['areasTitle'], 13, bold=True)
        p = doc.add_paragraph()
        tight(p, line=1.2)
        run(p, ', '.join(chapter['areas']) + '.', 11)
        p = doc.add_paragraph()
        tight(p, before=4)
        run(p, self.lines['areasNote'], 9.5, italic=True, colour='555555')

    def see_height(self, chapter, cols, box_h, name_size):
        """Inches a chapter's page "What you will see on the grid" takes,
        estimated from the faces' own measures; on the large side."""
        pt = 1 / 72
        inner = self.w / cols - 60 / 1440

        def lines(text, size, width, bold=False):
            return count_lines([{'t': text, 'b': bold, 'term': None}],
                               size, width)

        bold_pt = TEXT_FACTOR * BOLD_RATIO * BOLD_LINE * pt
        h = 8 * bold_pt + 2 * pt + 18 * bold_pt + 10 * pt
        for on, note in ((True, 'canBeOnNote'), (False, 'nobodyOnNote')):
            things = [o for o in chapter['objects'] if o['on'] == on]
            if not things:
                continue
            h += 8 * pt + 13 * bold_pt + 1 * pt
            h += lines(self.lines[note], 9.5, self.w) * (
                9.5 * TEXT_FACTOR * TEXT_LINE * pt) + 6 * pt
            for i in range(0, len(things), cols):
                h += max(
                    (box_h if t['art'] else 0)
                    + lines(t.get('said') or t['name'], name_size, inner,
                            True) * name_size * bold_pt
                    + (8 * TEXT_FACTOR * TEXT_LINE * pt
                       if t.get('squaresNote') else 0)
                    + 120 / 1440
                    for t in things[i:i + cols])
        h += 14 * pt + 13 * bold_pt + 2 * pt
        h += lines(', '.join(chapter['areas']) + '.', 11, self.w) * (
            11 * TEXT_FACTOR * TEXT_LINE * 1.2 * pt)
        h += 4 * pt + lines(self.lines['areasNote'], 9.5, self.w) * (
            9.5 * TEXT_FACTOR * TEXT_LINE * pt)
        return h

    # How much of a chapter's page of objects the estimate may fill before
    # the smaller layout is taken: every English page is estimated at up to
    # 0.963 of the page and fits, the French cats book's Block of Flats at
    # 0.994 ran over (2026-12-08).
    SEE_ROOM = 0.97

    def see_layout(self, chapter):
        """The columns, the height of a picture and the size of a name on
        a chapter's page of objects: five or six columns as until
        2026-12-08, or six with smaller pictures and names where the
        estimate (`see_height`) says the page would run over."""
        cols = 5 if len(chapter['objects']) <= 26 else 6
        for layout in ((cols, 0.5, 9.5), (6, 0.45, 9), (6, 0.4, 8.5)):
            if self.see_height(chapter, *layout) <= (
                    self.h - self.PAGE_END) * self.see_room:
                return layout
        return layout

    # The sizes a case's cards may be set in, largest first, and the head
    # that goes with each. Chosen by looking at pages of the PDF
    # (2026-12-01): at 14 four people fill a page, and below 11 (14 points
    # of VT323 once enlarged) a statement reads small on paper.
    CARD_SIZES = (14, 13.5, 13, 12.5, 12, 11.5, 11, 10.5, 10)

    @staticmethod
    def card_face(size):
        return round(0.62 + (size - 10) * 0.08, 2)

    # The portraits of a one-page case are this much smaller: its cards are
    # stacked in half the width of the page (owner, 2026-12-07: "the
    # statement panels stacked vertically on the left with smaller
    # portraits").
    ONE_PAGE_FACE = 0.8

    # The lines under a case's head, in nominal points.
    HEAD_SIZE = 10.5

    def head_lines(self, case):
        """The lines right under a case's head and its level (owner,
        2026-12-07, problem 132: "the additional hints should be in the
        books directly after the case heading and subtitle"; on the page of
        the grid until then, and the rules in the box of statements): which
        objects one can be on and which nobody can, then the case's own
        rules, each behind the game's lightbulb as a plain sentence with no
        "Rule:" (owner, 2026-12-05, problem 86; APP-UX-027). Each line is
        (lightbulb, pieces)."""
        out = []
        for on, lead in ((True, self.lines['canBeOnLead'] + ' '),
                         (False, self.lines['nobodyOnLead'] + ' ')):
            names = [k.get('said') or k['name'] for k in case['kinds']
                     if k['on'] == on]
            if names:
                out.append((False, [
                    {'t': lead, 'b': True, 'term': None},
                    {'t': ', '.join(names) + '.', 'b': False, 'term': None}]))
        for rule in case['rules']:
            out.append((True, rule))
        return out

    def subline(self, case):
        """"VERY EASY · 4×4 · 3 people" under a case's head; the kitten is
        counted with the cats (`counted`, owner, 2026-12-07)."""
        return '%s  ·  %s  ·  %s' % (
            case['tier'].upper(), size_of(case), case['cast'])

    def head_height(self, case):
        """Inches that `case_top` takes, estimated from the faces' own
        measures (`count_lines`); on the large side."""
        pt = 1 / 72
        h = 8 * TEXT_FACTOR * BOLD_RATIO * BOLD_LINE * pt + 2 * pt   # brand
        h += 20 * TEXT_FACTOR * BOLD_RATIO * BOLD_LINE * pt + 2 * pt  # head
        h += 9 * TEXT_FACTOR * BOLD_RATIO * BOLD_LINE * pt + 6 * pt   # level
        lines = self.head_lines(case)
        for bulb, pieces in lines:
            n = count_lines(pieces, self.HEAD_SIZE,
                            self.w - (0.25 if bulb else 0))
            h += n * self.HEAD_SIZE * TEXT_FACTOR * TEXT_LINE * pt + 2 * pt
        if lines:
            h += 2 * pt
        if case['general']:
            inner = self.w - 2 * 140 / 1440
            for note in case['general']:
                lines = count_lines(note, 10.5, inner)
                h += lines * 10.5 * TEXT_FACTOR * TEXT_LINE * pt + 2 * pt
            h += 2 * 90 / 1440 + 8 * pt
        return h

    def case_top(self, case, n, place):
        """The top of a case's (first) page: the running head, "Case 12",
        its level, size and cast, the lines of `head_lines`, and the
        statements about everyone in a box."""
        doc = self.doc
        self.brand(place)
        self.heading(self.case_head(n), 20, anchor='case_%d' % n, after=2)
        p = doc.add_paragraph()
        tight(p, after=6)
        run(p, self.subline(case), 9, bold=True, colour='B03A2E')
        lines = self.head_lines(case)
        for i, (bulb, pieces) in enumerate(lines):
            p = doc.add_paragraph()
            tight(p, after=4 if i == len(lines) - 1 else 2)
            if bulb:
                p.add_run().add_picture(
                    os.path.join(ART, 'ui', 'icon_hint.png'),
                    height=Pt(self.HEAD_SIZE))
                run(p, ' ', self.HEAD_SIZE)
            spans(p, pieces, self.HEAD_SIZE, self.links)
        if case['general']:
            table = plain_table(doc, 1, 1, [self.w])
            cell = table.rows[0].cells[0]
            shade(cell, 'FFF4D6')
            cell_border(cell, 'E0A526', 8)
            cell_margins(cell, 90, 90, 140, 140)
            for i, note in enumerate(case['general']):
                p = clear(cell) if i == 0 else cell.add_paragraph()
                tight(p, after=2)
                spans(p, note, 10.5, self.links)
            tight(doc.add_paragraph(), after=2).paragraph_format.line_spacing \
                = Pt(6)

    def card_heights(self, people, size, card, face):
        """Inches each card takes at `size`, `card` inches wide."""
        pt = 1 / 72
        text_w = card - face - 0.35 - 40 / 1440
        pad = 150 if len(people) <= 6 else 80
        points = size * TEXT_FACTOR
        heights = []
        for person in people:
            t = max((size + 1.5) * TEXT_FACTOR * BOLD_RATIO * BOLD_LINE,
                    (size - 1) * TEXT_FACTOR * TEXT_LINE
                    if person['traitsNote'] else 0) * pt + 1 * pt
            for said in person['says']:
                lines = count_lines(said, size, text_w)
                t += lines * points * TEXT_LINE * 1.05 * pt + 2 * pt
            heights.append(max(t, face + 0.03) + 2 * pad / 1440 + 2 * pt)
        return heights

    def left_height(self, case, size, face=None, last=0.0):
        """Inches the left page of a two-page case takes with its cards at
        `size`, two to a row, the last row of cards at least `last` high.
        It decides the size and the room of the practice grid, and
        `check_pdf` checks the result: a case that ran over would push its
        grid onto a left page."""
        h = self.head_height(case)
        heights = self.card_heights(case['people'], size,
                                    self.card_width(),
                                    face or self.card_face(size))
        for i in range(0, len(heights), 2):
            row = heights[i:i + 2] + ([last] if i + 2 >= len(heights) else [])
            h += max(row) + 100 / 1440
        return h

    @staticmethod
    def ratio(case):
        with Image.open(os.path.join(SRC, case['maps'][0])) as image:
            return image.height / image.width

    # The line over the practice grid and the space round it, in inches.
    PRACTICE_HEAD = 0.45
    # The line over the practice grid alone: 11 points of Jersey 15 and 4
    # points under it.
    PRACTICE_LABEL_H = 0.24
    # What the end of a page takes under its last picture: the paragraph
    # that holds the page break.
    PAGE_END = 0.22
    # A grid centred by the sums above came out this much low in every
    # case of the first PDFs (2026-12-07, measured by `practice_offset`):
    # the line a picture stands on is taller than the picture.
    PRACTICE_NUDGE = 0.09
    # The least height of the card of the silent piece, in inches: what a
    # practice grid beside it gains over one under the cards.
    BESIDE_GAIN = 0.5

    # What Word adds round a table of cards (the spacing between its cells
    # and their padding), in inches: the cards of a two-page case stood
    # 0.09 inches into each margin of the Etsy Letter pages (measured on
    # the PDF, 2026-12-08, after the review of the en-US book).
    CARD_SLACK = 0.2

    def card_width(self):
        """Inches a card of a two-page case is wide: two to a row and a gap
        between them, inside the margins."""
        return (self.w - 0.12 - self.CARD_SLACK) / 2

    def card_room(self, case, share):
        """The share of the page a case's cards are planned for: [share],
        less by a tenth of the page each time they ran over in a first PDF
        (2026-12-08: the cards of a French 9x9 case ran onto the facing
        page, longer than the estimate said)."""
        return share - 0.1 * self.tight.get(case['id'], 0)

    def card_layout(self, case):
        """The size of the cards of a two-page case, the width of the
        practice grid and where it goes. Under the cards, centred in the
        room they leave (owner, 2026-12-07, problem 132): the largest size
        whose cards leave room for a grid at least `practice_min` wide, with
        a tenth of the page kept free for what the estimate does not see;
        the grid then takes the room left, up to PRACTICE_MAX. When no size
        does, the smallest size, and `self.cramped` names the case. (Until
        2026-12-07 the grid stood beside the last card when the cards were
        odd in number: small, with the foot of the page empty.)"""
        ratio = self.ratio(case)
        room = self.h * self.card_room(case, 0.9)
        least = practice_min(case['cols'])
        rest = 0
        for size in self.CARD_SIZES:
            rest = (room - self.left_height(case, size)
                    - self.PRACTICE_HEAD) / ratio
            if rest >= least:
                return size, min(practice_max(case['cols']), rest), False
        # The second layout gives the grid the room the cards really leave
        # (`main`), which is more than the estimate says.
        self.cramped.append(case['id'])
        return (self.CARD_SIZES[-1],
                max(min(practice_max(case['cols']), rest), 1.5), False)

    def card(self, cell, person, size, face, card, pad):
        """A person's card in [cell], `card` inches wide: their portrait
        with their letter, their name and what they say."""
        fill = 'EEEEEE' if person['silent'] else tint(person['colour'], 0.16)
        edge = '999999' if person['silent'] else tint(person['colour'], 0.6)
        shade(cell, fill)
        cell_border(cell, edge, 8)
        cell_margins(cell, pad, pad, 90, 80)
        inner = plain_table(cell, 1, 2, [face + 0.12, card - face - 0.35])
        # A cell starts with an empty paragraph: drop it, so the card is as
        # tall as its words.
        cell._tc.remove(cell.paragraphs[0]._p)
        left, right = inner.rows[0].cells
        left.vertical_alignment = WD_CELL_VERTICAL_ALIGNMENT.TOP
        cell_margins(left, 0, 0, 0, 60)
        cell_margins(right, 0, 0, 40, 0)
        picture(clear(left), self.pictures.avatar(person), face)
        p = clear(right)
        tight(p, after=1)
        run(p, person['name'], size + 1.5, bold=True)
        if person['traitsNote']:
            # " (hat, glasses)", the game's own (`traitsNote`).
            run(p, ' ' + person['traitsNote'], size - 1, colour='333333')
        for said in person['says']:
            p = right.add_paragraph()
            tight(p, after=2, line=1.05)
            spans(p, said, size, self.links)
        # A table must be followed by a paragraph inside a cell, and
        # python-docx has already added one after the inner table: make it
        # a point high. (Until 2026-12-01 a second one was added and both
        # took a line: 0.3 inches under every row of cards.)
        hairline(cell.paragraphs[-1])

    def answer_lines(self, case, n, before=6):
        """The line to write the answer on and the line of page numbers,
        under a case's grid."""
        doc = self.doc
        p = doc.add_paragraph()
        tight(p, before=before, after=10)
        ask = case['ask'] + '  '
        run(p, ask, 14, bold=True)
        dots = int((self.w - text_width(ask, 14, True) - 0.15)
                   / text_width('.', 12))
        run(p, '.' * max(10, min(46, dots)), 12, colour='888888')
        p = doc.add_paragraph()
        tight(p)
        run(p, self.lines['onePerLine'] + ' ', FOOT_SIZE, colour=FOOT_COLOUR)
        before, after = around_page(self.text['pageAfter'])
        for i, (anchor, text, ref) in enumerate((
                ('words', self.lines['wordsTitle'], 'words'),
                ('sol_%d' % n, self.lines['solution'], 'sol_%d' % n))):
            if i:
                run(p, '   ', FOOT_SIZE, colour=FOOT_COLOUR)
            link(p, anchor, text, FOOT_SIZE, colour=FOOT_COLOUR)
            if before:
                run(p, before, FOOT_SIZE, colour=FOOT_COLOUR)
            field(p, 'PAGEREF %s \\h' % ref, '0', FOOT_SIZE, colour=FOOT_COLOUR)
            if after:
                run(p, after, FOOT_SIZE, colour=FOOT_COLOUR)

    # What the answer line and the line of page numbers take under a
    # one-page case, in inches.
    ONE_PAGE_FOOT = 0.75
    # Between the cards and the grids of a one-page case.
    ONE_PAGE_GAP = 0.15

    def one_page_layout(self, case):
        """The size of the cards of a one-page case, its portraits, the
        widths of its two columns and of its two grids: the grids as wide
        as their column, or as the page's height leaves for two; the cards
        at the largest size whose stack fits beside them."""
        ratio = self.ratio(case)
        right = min(PRACTICE_MAX, (self.w - self.ONE_PAGE_GAP) / 2)
        left = self.w - self.ONE_PAGE_GAP - right
        room = (self.h * self.card_room(case, 0.95) - self.head_height(case)
                - self.ONE_PAGE_FOOT)
        side = min(right - 0.05, (room - 0.4) / (2 * ratio))
        for size in self.CARD_SIZES:
            face = round(self.card_face(size) * self.ONE_PAGE_FACE, 2)
            heights = self.card_heights(case['people'], size, left, face)
            if sum(heights) + len(heights) * 100 / 1440 <= room:
                break
        else:
            self.cramped.append(case['id'])
        return size, face, left, right, side

    def one_page_case(self, case):
        """A case of a grid up to 5x5 on one page, which may be a left or a
        right one (owner, 2026-12-07, ruling "Any page, no filler"): the
        cards stacked on the left, the grid on the right with the practice
        grid under it, the answer line under both."""
        doc = self.doc
        n = self.number[case['id']]
        self.at[case['id']] = self.new_page()
        self.case_top(case, n, self.place_of(case))
        size, face, left, right, side = self.one_page_layout(case)
        table = plain_table(doc, 1, 3, [left, self.w - left - right, right])
        lc, _, rc = table.rows[0].cells
        for cell in (lc, rc):
            cell.vertical_alignment = WD_CELL_VERTICAL_ALIGNMENT.TOP
            cell_margins(cell, 0, 0, 0, 0)
        people = case['people']
        cards = plain_table(lc, len(people), 1, [left])
        lc._tc.remove(lc.paragraphs[0]._p)
        for i, person in enumerate(people):
            self.card(cards.rows[i].cells[0], person, size, face, left, 150)
        self._row_gaps(cards)
        hairline(lc.paragraphs[-1])
        p = clear(rc)
        p.alignment = WD_ALIGN_PARAGRAPH.CENTER
        picture(p, self.pictures.scaled(case['maps'][0], 'map'), side)
        p = rc.add_paragraph()
        p.alignment = WD_ALIGN_PARAGRAPH.CENTER
        tight(p, before=8, after=4)
        run(p, self.lines['practice'], 11, bold=True, colour='777777')
        p = rc.add_paragraph()
        p.alignment = WD_ALIGN_PARAGRAPH.CENTER
        tight(p)
        picture(p, self.pictures.practice(case['maps'][0]), side)
        self.answer_lines(case, n, before=8)

    def case_spread(self, case):
        """A case of a grid from 6x6 on two facing pages: on the left (even)
        page the statements and the practice grid, on the right the grid
        (owner, 2026-11-27; the practice grid 2026-12-02; owner, 2026-12-07,
        problem 132: "These kind of pages should always be on the left side
        when you open the book")."""
        doc = self.doc
        n = self.number[case['id']]
        place = self.place_of(case)
        # Left page: who says what.
        self.at[case['id']] = self.new_page()
        self.case_top(case, n, place)
        people = case['people']
        gap = 0.12
        card = self.card_width()
        rows = (len(people) + 1) // 2
        size, practice, _ = self.card_layout(case)
        face = self.card_face(size)
        pad = 150 if len(people) <= 6 else 80

        # The practice grid (owner, 2026-12-02): the grid in light grey, to
        # try ideas on without marking the grid itself. Centred between the
        # cards and the foot of the page (owner, 2026-12-07, problem 132:
        # "the 'Try ideas here' should be centered vertically in the
        # remaining area between the hints panels and the bottom of the
        # page"). The estimate of the cards errs on the large side (up to
        # 0.7 inches on a 6x6 page), so a first layout leaves the grid small
        # and high rather than run over; the second takes where the cards
        # end from the first PDF, and gives the grid the room there is.
        ratio = self.ratio(case)
        top = self.measured.get(case['id'])
        beside = False
        if top is None:
            top = self.left_height(case, size)
        else:
            practice = min(practice_max(case['cols']), (
                self.h - top - self.PRACTICE_LABEL_H
                - 2 * (self.PAGE_END + self.PRACTICE_NUDGE)) / ratio)
            # Too small to write in under the cards (some 8x8 and 9x9
            # cases, at the smallest cards): when the cards are odd in
            # number the grid goes in the place beside the last card, which
            # gains it the height of that card (at least BESIDE_GAIN), not
            # centred (2026-12-07; a first build of that day centred them
            # all, 1.7 inches wide at the least).
            wide = min(card - 0.2, (
                self.h - top + self.BESIDE_GAIN - self.PRACTICE_LABEL_H
                - self.PAGE_END - 0.15) / ratio)
            if (len(people) % 2 == 1 and practice < practice_min(case['cols'])
                    and wide > practice + 0.1):
                beside, practice = True, wide
                self.besides.append(case['id'])
        self.grids[case['id']] = practice
        table = plain_table(doc, rows, 3, [card, gap, card])
        for i, person in enumerate(people):
            cell = table.rows[i // 2].cells[(i % 2) * 2]
            outer = None
            if beside and i == len(people) - 1:
                # The row is as tall as the grid beside it: the card is a
                # table of its own inside the cell, so that it stays as
                # tall as its words and does not stretch.
                outer = cell
                cell_margins(outer, 0, 0, 0, 0)
                nest = plain_table(outer, 1, 1, [card])
                outer._tc.remove(outer.paragraphs[0]._p)
                cell = nest.rows[0].cells[0]
            self.card(cell, person, size, face, card, pad)
            if outer is not None:
                hairline(outer.paragraphs[-1])
        self._row_gaps(table)
        if beside:
            cell = table.rows[-1].cells[2]
            cell.vertical_alignment = WD_CELL_VERTICAL_ALIGNMENT.TOP
            cell_margins(cell, 40, 0, 0, 0)
            p = clear(cell)
            tight(p, after=4)
        else:
            free = self.h - top - self.PRACTICE_LABEL_H - practice * ratio
            p = doc.add_paragraph()
            tight(p, before=max(10, (free / 2 - self.PRACTICE_NUDGE) * 72),
                  after=4)
        p.alignment = WD_ALIGN_PARAGRAPH.CENTER
        run(p, self.lines['practice'], 11, bold=True, colour='777777')
        p = (cell if beside else doc).add_paragraph()
        p.alignment = WD_ALIGN_PARAGRAPH.CENTER
        tight(p)
        picture(p, self.pictures.practice(case['maps'][0]), practice)

        # Right page: the grid.
        self.new_page()
        self.brand(place)
        p = doc.add_paragraph()
        tight(p, after=6)
        run(p, self.case_head(n), 13, bold=True, colour=self.words['colour'])
        side = min(self.w, self.h - 2.3)
        p = doc.add_paragraph()
        p.alignment = WD_ALIGN_PARAGRAPH.CENTER
        tight(p, after=10)
        picture(p, self.pictures.scaled(case['maps'][0], 'map'), side)
        self.answer_lines(case, n)

    @staticmethod
    def _row_gaps(table):
        """A little room between the cards of a table."""
        spacing = OxmlElement('w:tblCellSpacing')
        spacing.set(qn('w:w'), '50')
        spacing.set(qn('w:type'), 'dxa')
        table._tbl.tblPr.append(spacing)

    def solutions(self):
        per, cols = 9, 3
        width = self.w / cols
        pages = [self.cases[i:i + per] for i in range(0, len(self.cases), per)]
        for n, cases in enumerate(pages):
            self.new_page()
            self.brand()
            self.heading(self.lines['solutions'],
                         anchor='solutions' if n == 0 else None, after=6)
            rows = (len(cases) + cols - 1) // cols
            table = plain_table(self.doc, rows, cols, [width] * cols)
            for i, case in enumerate(cases):
                k = self.number[case['id']]
                cell = table.rows[i // cols].cells[i % cols]
                cell_margins(cell, 40, 100, 60, 60)
                p = clear(cell)
                tight(p, after=2)
                link(p, 'case_%d' % k, self.case_head(k), 9.5)
                bookmark(p, 'sol_%d' % k)
                p = cell.add_paragraph()
                p.alignment = WD_ALIGN_PARAGRAPH.CENTER
                tight(p, after=2)
                picture(p, self.pictures.scaled(case['solved'][0], 'solved'),
                        min(width - 0.25, (self.h - 1.6) / 3 - 0.75))
                p = cell.add_paragraph()
                tight(p, line=1.0)
                marked(p, case['answer'], 9, colour='222222')
        return len(pages)

    # -- the whole book

    def build(self, path):
        self.title_page()                      # page 1
        self.contents_page()                   # page 2
        self.howto_page()                      # page 3
        self.words_pages()                     # from page 4
        for i, chapter in enumerate(self.data['chapters']):
            mine = self.of_chapter(i)
            if not mine:
                continue
            self.chapter_spread(i, chapter, mine)
            for case in mine:
                if one_page(case):
                    self.one_page_case(case)
                    continue
                # A two-page case opens on a left (even) page; a ruled
                # Notes page fills the gap (owner, 2026-12-07).
                if (self.page + 1) % 2 == 1:
                    self.notes_page()
                self.case_spread(case)
        self.at['solutions'] = self.page + 1
        self.solutions()
        self.doc.core_properties.title = '%s: %s' % (self.name(),
                                                     self.lines['sub'])
        self.doc.core_properties.language = self.lang
        self.doc.core_properties.author = ''
        self.doc.save(path)


# ---------------------------------------------------------------------- main

def make_language(lang, args, out):
    """Every book of one language: its folders under out/<lang>/, the Word
    files in out/_work/<lang>/ unless --docx. True when something failed."""
    code = file_code(lang)
    home = os.path.join(out, lang)
    work = os.path.join(out, '_work', lang)
    docx_home = home if args.docx else work
    for name in ('kdp_pdf', 'etsy_pdf', 'etsy_promo_pdf'):
        os.makedirs(os.path.join(home, name), exist_ok=True)
    for name in ('kdp_docx', 'etsy_docx', 'etsy_promo_docx'):
        os.makedirs(os.path.join(docx_home, name), exist_ok=True)
    os.makedirs(work, exist_ok=True)
    pairs = []
    built = []
    for name in args.books.split(','):
        names, cases = Book(name, 'a4', 'etsy', work, args.sample,
                            lang=lang).undrawn()
        print('%s %s: %d maps show an object without a drawing%s' % (
            lang, name, len(cases), (': ' + ', '.join(names)) if names else ''),
            flush=True)
        for target in args.targets.split(','):
            for size in args.sizes.split(','):
                # The paperback is A4 only (owner, 2026-12-02).
                if size not in TARGETS[target]['sizes']:
                    continue
                book = Book(name, size, target, work, args.sample, lang=lang)
                base = '%s_%s_vol1_%s' % (name, code, size)
                docx = os.path.join(docx_home, target + '_docx', base + '.docx')
                pdf = os.path.join(home, target + '_pdf', base + '.pdf')
                book.build(docx)
                pairs.append((docx, pdf))
                built.append((book, target, size, docx, pdf))
                print('docx', lang, target, base, flush=True)
                if book.cramped:
                    print('  cards at the smallest size, practice grid '
                          'narrower than practice_min in the first layout: %s'
                          % ', '.join(book.cramped), flush=True)
    if args.no_pdf:
        return False
    with GameFonts():
        export_pdfs(pairs, work)
    # A book whose pages ran over (its pages are not where the plan put
    # them) is laid out again with fewer pictures of words a page, a smaller
    # rules page and smaller pages of objects, at most twice (2026-12-08:
    # the estimates of `words_plan`, `howto_height` and `see_height` err).
    for attempt in range(2):
        redo = []
        for i, (book, target, size, docx, pdf) in enumerate(built):
            pages, wrong, _ = check_pdf(pdf, book)
            if not wrong or pages <= book.page - 1:
                continue
            over = ran_over(pdf, book)
            tight = dict(book.tight)
            for case_id in over:
                tight[case_id] = tight.get(case_id, 0) + 1
            # The front pages are made smaller only when no case ran over:
            # a case that ran over moves all that follows it.
            front = 0 if over else 1
            book = Book(book.book, size, target, work, args.sample,
                        lang=lang,
                        words_room=book.words_room - 0.06 * front,
                        howto_room=book.howto_room - 0.06 * front,
                        see_room=book.see_room - 0.04 * front, tight=tight)
            book.build(docx)
            built[i] = (book, target, size, docx, pdf)
            redo.append((docx, pdf))
            print('docx again, smaller pages', lang, target,
                  book.book, size, '(%.2f)' % book.words_room,
                  ', '.join(over), flush=True)
        if not redo:
            break
        with GameFonts():
            export_pdfs(redo, work)
    # The practice grids under the cards are sized and centred from an
    # estimate of the cards' height, which errs on the large side: measure
    # where the cards end in the PDF and lay the book out once more with
    # the grids sized and centred on what was measured (2026-12-07; owner,
    # problem 132: centred).
    again = []
    for i, (book, target, size, docx, pdf) in enumerate(built):
        _, wrong, offsets = check_pdf(pdf, book)
        if offsets and not wrong:
            measured = {o[2]: o[3] for o in offsets}
            book = Book(book.book, size, target, work, args.sample, measured,
                        lang=lang, words_room=book.words_room,
                        howto_room=book.howto_room, see_room=book.see_room,
                        tight=book.tight)
            book.build(docx)
            built[i] = (book, target, size, docx, pdf)
            again.append((docx, pdf))
            print('docx again', lang, target, book.book, size, '(%d grids)'
                  % len(measured), flush=True)
    if again:
        with GameFonts():
            export_pdfs(again, work)
    failed = False
    promos = []
    for book, target, size, docx, pdf in built:
        pages, wrong, offsets = check_pdf(pdf, book)
        print('%s %s %s %s: %d pages (%d one-page cases, %d Notes pages), '
              'docx %.1f MB, pdf %.1f MB' % (
                  lang, book.book, target, size, pages,
                  sum(1 for c in book.cases if one_page(c)),
                  len(book.fillers),
                  os.path.getsize(docx) / 1e6, os.path.getsize(pdf) / 1e6))
        if offsets:
            worst = max(offsets, key=lambda o: abs(o[0]))
            print('  practice grids off the middle: %.2f to %.2f in '
                  '(worst %s)' % (min(o[0] for o in offsets),
                                  max(o[0] for o in offsets), worst[1]))
            if book.besides:
                print('  practice grid beside the last card: %s'
                      % ', '.join(book.besides))
            if book.grids:
                print('  practice grids %.2f to %.2f in wide'
                      % (min(book.grids.values()), max(book.grids.values())))
                cols = {c['id']: c['cols'] for c in book.cases}
                narrow = [k for k, v in book.grids.items()
                          if v < practice_min(cols[k])]
                if narrow:
                    print('  practice grid narrower than practice_min: %s'
                          % ', '.join(narrow))
            if abs(worst[0]) > CENTRE_LIMIT:
                print('  NOT CENTRED: %s, %.2f in' % (worst[1], worst[0]))
                failed = True
        if target == 'kdp' and pages % 2 == 1:
            print('  NOTE: odd page count; the printer adds a blank page')
        for line in wrong[:8]:
            print('  WRONG PAGE:', line)
            failed = True
        failed = report_fonts(pdf) or failed
        if target == 'etsy' and size == args.sizes.split(',')[-1]:
            base = '%s_%s_vol1_promo' % (book.book, code)
            docx2 = os.path.join(docx_home, 'etsy_promo_docx', base + '.docx')
            n = promo(sys.modules[__name__], book, pdf, docx2,
                      os.path.join(home, 'etsy_promo_pdf', 'images'), work)
            promos.append((docx2, os.path.join(home, 'etsy_promo_pdf',
                                               base + '.pdf')))
            print('  promo: %d square pages' % n)
    if promos:
        with GameFonts():
            export_pdfs(promos, work)
        for _, pdf in promos:
            failed = report_fonts(pdf) or failed
    return failed


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--lang', default='',
                        help='languages, as "ro,en-US"; all that '
                             'output/book holds when left out')
    parser.add_argument('--books', default='detective,cat,christmas')
    parser.add_argument('--sizes', default='a4,letter')
    parser.add_argument('--sample', type=int, default=None,
                        help='cases per chapter, for a quick look')
    parser.add_argument('--docx', action='store_true',
                        help='keep the Word files beside the PDFs')
    parser.add_argument('--no-pdf', action='store_true')
    parser.add_argument('--keep', action='store_true',
                        help='keep _work and the older batches')
    parser.add_argument('--targets', default='kdp,etsy',
                        help='kdp, etsy or both: "--targets kdp --sizes a4" '
                             'is the paperback alone')
    parser.add_argument('--jobs', type=int, default=1,
                        help='languages made side by side, each with a Word '
                             'of its own')
    parser.add_argument('--into', default='',
                        help=argparse.SUPPRESS)  # the batch of a parent run
    args = parser.parse_args()
    langs = languages(args.lang, SRC)
    if args.into:
        out = args.into
    else:
        stamp = datetime.datetime.now().strftime('%Y%m%d_%H%M%S')
        out = os.path.join(ROOT, 'output', stamp)
    os.makedirs(os.path.join(out, '_work'), exist_ok=True)
    failed = False
    if args.jobs > 1 and len(langs) > 1 and not args.into:
        failed = run_jobs(os.path.abspath(__file__), args, langs, out)
    else:
        for lang in langs:
            failed = make_language(lang, args, out) or failed
    if args.into:
        return 1 if failed else 0
    sizes = []
    for lang in langs:
        mb = folder_size(os.path.join(out, lang)) / 1e6
        sizes.append('%s %.0f MB' % (lang, mb))
    print('per language:', ', '.join(sizes))
    print('wrote', out)
    # Only a whole run that went well replaces the batches before it: a
    # sample, a part of the books or of the languages, or a run without
    # PDFs is a look, not a batch, and the batches before it stay. The
    # _work of any run that went well goes (unless --keep).
    whole = (not args.no_pdf and not args.sample
             and args.sizes == 'a4,letter' and args.targets == 'kdp,etsy'
             and args.books == 'detective,cat,christmas'
             and set(langs) == set(languages('', SRC)))
    if failed or args.keep or args.no_pdf:
        pass
    elif whole:
        tidy(out)
    else:
        shutil.rmtree(os.path.join(out, '_work'), ignore_errors=True)
        print('kept the older batches (a partial run)')
    return 1 if failed else 0


if __name__ == '__main__':
    sys.exit(main())
