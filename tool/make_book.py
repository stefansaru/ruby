"""Lays out the printed books (docs/features/Books.md).

Input: output/book/, written by
    dart run tool/make_book_cases.dart
    RUBY_BOOK=output/book flutter test test/book/book_test.dart

Output: output/<yyyymmdd_hhmmss>/ with
    kdp_docx/  kdp_pdf/     paperback interiors, A4, mirrored margins, no bleed
    etsy_docx/ etsy_pdf/    downloads to print at home, A4 and US Letter
    etsy_promo_docx/ etsy_promo_pdf/   square pages for the shop listing
The PDFs are exported from the DOCX files
by Word itself, so the two always show the same pages.

    py -3 tool/make_book.py [--books detective,cat,christmas] [--sample N]
                            [--sizes a4,letter] [--no-pdf]

Every word of a puzzle comes from the engine through book.json; this file
holds only the words of the book itself (titles, headings), all proposed
copy for the owner to approve.
"""

import argparse
import datetime
import io
import json
import os
import re
import subprocess
import sys

from docx import Document
from docx.enum.table import WD_CELL_VERTICAL_ALIGNMENT, WD_TABLE_ALIGNMENT
from docx.enum.text import WD_ALIGN_PARAGRAPH, WD_BREAK
from docx.oxml import OxmlElement
from docx.oxml.ns import qn
from docx.shared import Inches, Pt, RGBColor
from PIL import Image, ImageDraw, ImageFont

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

# The words of the books themselves. The detective book's sub, line and
# tips_last follow the owner's ruling of 2026-12-07 (problems 109 and 110:
# a thing is lost and found, not stolen; GEN-059, GEN-060; the approved copy
# of 2026-12-02 said "Stolen treasure", "Something was stolen ... One of
# them took it."); the rest is proposed copy. The title is the
# game's working name "Ruby Detective Sudoku" (owner, 2026-12-02) and
# changes with it (TODO 49).
BOOKS = {
    'detective': {
        'title': 'Ruby Detective Sudoku',
        'mode': 'Detective',
        'sub': 'Lost treasure logic puzzles',
        # "people", not "suspects", a crime word (owner, 2026-12-07: 'Use
        # "3 people" instead of "3 suspects" in the books').
        'who': 'people',
        'line': 'Something is lost. Everyone says where they were. One '
                'of them found it.',
        'colour': '1F3A5F', 'accent': 'E0A526',
        'tips_last': 'Nobody says where the lost thing was. It goes last, '
                     'on the only square left.',
    },
    'cat': {
        'title': 'Ruby Detective Sudoku',
        # "Cats" in the running head (owner, 2026-12-03, TODO 212: "CAT").
        'mode': 'Cats',
        'sub': 'Cats and mouse logic puzzles',
        'who': 'cats',
        'line': 'Every cat says where it was. One of them found the mouse.',
        'colour': 'B5541C', 'accent': 'FFD98A',
        'tips_last': 'The mouse says nothing and goes last, on the only '
                     'square left.',
    },
    'christmas': {
        'title': 'Ruby Detective Sudoku',
        'mode': 'Christmas',
        'sub': 'Christmas logic puzzles',
        # The cast are friends, not suspects (owner, 2026-12-03, TODO 212).
        'who': 'friends',
        'line': 'Something is lost on Christmas Eve. Everyone says where '
                'they were. Who found it?',
        'colour': '9B1B30', 'accent': 'F4E2B8',
        'tips_last': 'What is lost says nothing and goes last, on the only '
                     'square left.',
    },
}

TIPS = [
    'Use a pencil. Write a letter on a square when you are sure, and a '
    'small cross on a square nobody can be on.',
    'Start with the statements that leave few squares: on an object, a row '
    'together with a column, a small area.',
    'Everyone you place closes a row and a column. Cross them out at once.',
    'A row or a column with one square left must take someone.',
    'Read a statement again after each placement. One that said little at '
    'first may now leave a single square.',
    'Someone who was alone is never in the area you are looking for.',
]

SIZES = {'a4': (21 / 2.54, 29.7 / 2.54), 'letter': (8.5, 11.0)}

# The running head of every page after the title: the name, the story, and
# on a chapter's and a case's pages the place (owner, 2026-12-02: "Ruby
# Detective Sudoku · <mode name> · <place name>"). Proposed copy; the name
# is the working title and changes with it (TODO 49).
BRAND = 'Ruby Detective Sudoku'

# What heads a case's pages and its solution, in place of its title: the
# titles left the game and the books on 2026-12-05 (owner: "please remove
# the level titles, they are nonsense anyway"; "The titles leave the books
# too"; APP-UX-025). Proposed copy.
def case_head(n):
    return 'Case %d' % n


def has_case_head(text, n):
    """Whether [text] holds the head of case [n], and not of case n0."""
    return re.search(r'(?<!\w)%s(?!\d)' % re.escape(case_head(n)),
                     text) is not None

def size_of(case):
    return '%d×%d' % (case['rows'], case['cols'])


# A case of a grid up to 5x5 is one page: its statements stacked on the
# left, its grid above its practice grid on the right; it may fall on any
# page. A larger case is two facing pages, statements and practice grid on
# the left (even) page, the grid on the right; a ruled Notes page goes
# before it when it would start on a right page (owner, 2026-12-07,
# problems 131 and 132, ruling "Any page, no filler").
ONE_PAGE_SIDE = 5


def one_page(case):
    return max(case['rows'], case['cols']) <= ONE_PAGE_SIDE


def flat(text):
    """Text of a PDF page or of a line as the checks compare it: one space
    between words, the size sign as an x."""
    return ' '.join(text.replace('×', 'x').split())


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
             'px': (1150, 420, 420, 480, 300), 'q': 80},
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


def practice_min(cols):
    return max(2.4, 0.3 * cols)


# Proposed copy (owner to approve).
PRACTICE_LABEL = 'Try ideas here'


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
            # 0 (a wall) becomes 120, 255 stays white.
            image = image.point(lambda v: round(255 - (255 - v) * 0.53))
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


def squares_note(thing):
    """What a chapter's page of objects says under an object that covers
    more than one square (GEN-046). Proposed copy."""
    squares = thing.get('squares') or [1]
    if max(squares) == 1:
        return ''
    return '%s squares' % ' or '.join('%d' % n for n in sorted(squares))


# -------------------------------------------------------------------- pages

class Book:
    def __init__(self, book, size, target, work, sample=None, measured=None):
        self.book = book
        # Where the cards of a two-page case end, in inches below the top
        # of the text, as measured in a first PDF (`main`): the practice
        # grid under them then takes the room there is and is centred in it.
        self.measured = measured or {}
        self.words = BOOKS[book]
        self.size = size
        self.target = target
        self.data = json.load(io.open(os.path.join(SRC, book, 'book.json'),
                                      encoding='utf-8'))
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
        parts = [BRAND, self.words['mode']] + ([place] if place else [])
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
        run(p, self.words['title'], 40, bold=True, colour=self.words['colour'])
        p = doc.add_paragraph()
        p.alignment = WD_ALIGN_PARAGRAPH.CENTER
        tight(p, after=18)
        run(p, self.words['sub'], 18, colour='444444')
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
        sides = sorted({c['rows'] for c in self.cases})
        run(p, '%d cases  \u00b7  %d places  \u00b7  from %d\u00d7%d to '
            '%d\u00d7%d' % (len(self.cases), self.places(),
                            sides[0], sides[0], sides[-1], sides[-1]),
            13, bold=True)
        p = doc.add_paragraph()
        p.alignment = WD_ALIGN_PARAGRAPH.CENTER
        run(p, self.words['line'], 11, italic=True, colour='444444')

    def contents_page(self):
        self.new_page()
        self.brand()
        self.heading('Contents')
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
                  colour='888888')
            p = clear(cells[1])
            link(p, anchor, text, 11, bold=bold)
            if after:
                run(p, after, 11, colour='555555')

        line('How to play', 'howto')
        line('What the words mean', 'words')
        for i, chapter in enumerate(self.data['chapters']):
            line(self.chapter_line(i, chapter), 'chapter_%d' % (i + 1),
                 bold=True, after='   (%s)' % ', '.join(
                     self.levels(self.of_chapter(i))).lower())
        line('Solutions', 'solutions')

    @staticmethod
    def chapter_line(index, chapter):
        """"1. Home": a chapter in the contents (owner, 2026-12-07)."""
        return '%d. %s' % (index + 1, chapter['name'])

    @staticmethod
    def levels(cases):
        out = []
        for c in cases:
            if c['tier'] not in out:
                out.append(c['tier'])
        return out

    def howto_page(self):
        self.at['howto'] = self.new_page()
        self.brand()
        self.heading('How to play', anchor='howto')
        p = self.doc.add_paragraph()
        tight(p, after=10)
        run(p, self.words['line'], 12, italic=True, colour='444444')
        steps = self.data['howToPlay']
        table = plain_table(self.doc, len(steps), 2, [0.5, self.w - 0.5])
        for i, text in enumerate(steps):
            cells = table.rows[i].cells
            p = clear(cells[0])
            run(p, '%d' % (i + 1), 20, bold=True, colour=self.words['colour'])
            p = clear(cells[1])
            tight(p, after=8, line=1.15)
            marked(p, text, 11.5)
        # The three pictures a newcomer needs first.
        first = [t for t in self.terms if t['id'] in ('rowcol', 'on', 'beside')]
        if first:
            tight(self.doc.add_paragraph(), after=4)
            self.term_table(first, 3, size=9.5, anchors=False)
        self.heading('When you are stuck', 14, after=4)
        for text in TIPS + [self.words['tips_last']]:
            p = self.doc.add_paragraph()
            tight(p, after=3, line=1.1)
            p.paragraph_format.left_indent = Inches(0.2)
            p.paragraph_format.first_line_indent = Inches(-0.2)
            run(p, '\u2022  ' + text, 10.5)

    def term_table(self, terms, cols, size=9, anchors=True):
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
                p = cell.add_paragraph()
                p.alignment = WD_ALIGN_PARAGRAPH.CENTER
                tight(p, after=2)
                marked(p, term['example'], size, italic=True)
            p = cell.add_paragraph()
            p.alignment = WD_ALIGN_PARAGRAPH.CENTER
            tight(p, line=1.05)
            marked(p, term['text'], size, colour='333333')

    def words_pages(self):
        per = 9
        pages = [self.terms[i:i + per] for i in range(0, len(self.terms), per)]
        for n, terms in enumerate(pages):
            self.new_page()
            self.brand()
            self.heading('What the words mean',
                         anchor='words' if n == 0 else None, after=2)
            p = self.doc.add_paragraph()
            tight(p, after=6)
            run(p, 'A tinted square with a tick is a square the statement '
                'allows. A red cross is a square that does not count. '
                'A letter in a circle is someone already placed.', 9.5,
                italic=True, colour='444444')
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
        self.heading('Notes', after=6)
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
        run(p, 'Chapter %d' % (index + 1), 16, italic=True,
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
            run(p, 'page ', 11, colour='666666')
            field(p, 'PAGEREF case_%d \\h' % n, '0', 11, colour='666666')
            run(clear(cells[1]), size_of(case), 11, colour='666666')
            link(clear(cells[2]), 'case_%d' % n, case_head(n), 13)
            for cell in cells:
                cell_margins(cell, top=90, bottom=90)

        # The next page: what the grids of this place show.
        self.new_page()
        self.brand(chapter['name'])
        self.heading('What you will see on the grid', 18, after=10)
        for on, title, note in (
                (True, 'You can be on these',
                 'A statement may say someone was on one.'),
                (False, 'Nobody can be on these',
                 'They fill their square. You can be beside one.')):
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
            # stays one page and the chapter's cases stay on left pages.
            cols = 5 if len(chapter['objects']) <= 26 else 6
            box_w, box_h = min(self.w / cols - 0.2, 1.0), 0.5
            rows = (len(things) + cols - 1) // cols
            table = plain_table(doc, rows, cols, [self.w / cols] * cols)
            for i, thing in enumerate(things):
                cell = table.rows[i // cols].cells[i % cols]
                cell_margins(cell, top=50, bottom=70, left=30, right=30)
                p = clear(cell)
                p.alignment = WD_ALIGN_PARAGRAPH.CENTER
                if thing['art']:
                    path = self.pictures.thing(thing['art'])
                    with Image.open(path) as image:
                        ratio = image.width / image.height
                    picture(p, path, min(box_w, box_h * ratio))
                    p = cell.add_paragraph()
                    p.alignment = WD_ALIGN_PARAGRAPH.CENTER
                    tight(p)
                run(p, thing.get('said') or thing['name'], 9.5, bold=True)
                note = squares_note(thing)
                if note:
                    p = cell.add_paragraph()
                    p.alignment = WD_ALIGN_PARAGRAPH.CENTER
                    tight(p)
                    run(p, note, 8, italic=True, colour='555555')
        p = doc.add_paragraph()
        tight(p, before=14, after=2)
        run(p, 'The areas', 13, bold=True)
        p = doc.add_paragraph()
        tight(p, line=1.2)
        run(p, ', '.join(chapter['areas']) + '.', 11)
        p = doc.add_paragraph()
        tight(p, before=4)
        run(p, 'Not every grid has all of them. The name of an area is '
            'written on it.', 9.5, italic=True, colour='555555')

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
        for on, lead in ((True, 'You can be on: '),
                         (False, 'Nobody can be on: ')):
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
        return '%s  ·  %s  ·  %d %s' % (
            case['tier'].upper(), size_of(case), case['counted'],
            self.words['who'])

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
        self.heading(case_head(n), 20, anchor='case_%d' % n, after=2)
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
                    if person['traits'] else 0) * pt + 1 * pt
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
                                    (self.w - 0.12) / 2,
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
        room = self.h * 0.9
        least = practice_min(case['cols'])
        rest = 0
        for size in self.CARD_SIZES:
            rest = (room - self.left_height(case, size)
                    - self.PRACTICE_HEAD) / ratio
            if rest >= least:
                return size, min(PRACTICE_MAX, rest), False
        # The second layout gives the grid the room the cards really leave
        # (`main`), which is more than the estimate says.
        self.cramped.append(case['id'])
        return self.CARD_SIZES[-1], max(min(PRACTICE_MAX, rest), 1.5), False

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
        if person['traits']:
            run(p, '  (%s)' % ', '.join(person['traits']), size - 1,
                colour='555555')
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
        run(p, 'One per row and per column. ', 9, colour='666666')
        link(p, 'words', 'What the words mean', 9, colour='666666')
        run(p, ': page ', 9, colour='666666')
        field(p, 'PAGEREF words \\h', '0', 9, colour='666666')
        run(p, '.   ', 9, colour='666666')
        link(p, 'sol_%d' % n, 'Solution', 9, colour='666666')
        run(p, ': page ', 9, colour='666666')
        field(p, 'PAGEREF sol_%d \\h' % n, '0', 9, colour='666666')
        run(p, '.', 9, colour='666666')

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
        room = self.h * 0.95 - self.head_height(case) - self.ONE_PAGE_FOOT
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
        run(p, PRACTICE_LABEL, 11, bold=True, colour='777777')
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
        card = (self.w - gap) / 2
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
            practice = min(PRACTICE_MAX, (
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
        run(p, PRACTICE_LABEL, 11, bold=True, colour='777777')
        p = (cell if beside else doc).add_paragraph()
        p.alignment = WD_ALIGN_PARAGRAPH.CENTER
        tight(p)
        picture(p, self.pictures.practice(case['maps'][0]), practice)

        # Right page: the grid.
        self.new_page()
        self.brand(place)
        p = doc.add_paragraph()
        tight(p, after=6)
        run(p, case_head(n), 13, bold=True, colour=self.words['colour'])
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
            self.heading('Solutions', anchor='solutions' if n == 0 else None,
                         after=6)
            rows = (len(cases) + cols - 1) // cols
            table = plain_table(self.doc, rows, cols, [width] * cols)
            for i, case in enumerate(cases):
                k = self.number[case['id']]
                cell = table.rows[i // cols].cells[i % cols]
                cell_margins(cell, 40, 100, 60, 60)
                p = clear(cell)
                tight(p, after=2)
                link(p, 'case_%d' % k, case_head(k), 9.5)
                bookmark(p, 'sol_%d' % k)
                p = cell.add_paragraph()
                p.alignment = WD_ALIGN_PARAGRAPH.CENTER
                tight(p, after=2)
                picture(p, self.pictures.scaled(case['solved'][0], 'solved'),
                        min(width - 0.25, (self.h - 1.6) / 3 - 0.75))
                p = cell.add_paragraph()
                tight(p, line=1.0)
                marked(p, case['answer'], 8.5, colour='333333')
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
        self.doc.core_properties.title = '%s: %s' % (self.words['title'],
                                                     self.words['sub'])
        self.doc.core_properties.author = ''
        self.doc.save(path)


# ----------------------------------------------------------------------- pdf

def export_pdfs(pairs):
    """Has Word open each DOCX, fill in its page numbers, save it and
    export the PDF from it."""
    script = os.path.join(os.path.dirname(pairs[0][0]), '..', '_work',
                          'export.ps1')
    script = os.path.abspath(script)
    lines = [
        '$ErrorActionPreference = "Stop"',
        '$word = New-Object -ComObject Word.Application',
        '$word.Visible = $false',
        '$word.DisplayAlerts = 0',
        'try {',
    ]
    for docx, pdf in pairs:
        lines += [
            '  $doc = $word.Documents.Open("%s", $false, $false)' % docx,
            '  $doc.Fields.Update() | Out-Null',
            '  $doc.Fields.Update() | Out-Null',
            '  $doc.Save()',
            # 17 = PDF, optimised for print, the whole document, with the
            # document's headings as bookmarks and fonts embedded.
            '  $doc.ExportAsFixedFormat("%s", 17, $false, 0, 0, 0, 0, 0, '
            '$true, $true, 0, $true, $true, $false)' % pdf,
            '  $doc.Close(0)',
            '  Write-Output "pdf %s"' % os.path.basename(pdf),
        ]
    lines += ['} finally { $word.Quit() }']
    with io.open(script, 'w', encoding='utf-8-sig') as f:
        f.write('\n'.join(lines))
    subprocess.run(['powershell', '-NoProfile', '-ExecutionPolicy', 'Bypass',
                    '-File', script], check=True)


class GameFonts:
    """Makes the two faces of the pages known to Windows while Word is at
    work, and takes them away again. Word can only set and embed a face
    Windows knows; the faces are files of the repository (assets/fonts) and
    are not installed on the machine. Nothing is written to the registry
    or to the fonts folder: the faces are gone after `with`, and at the
    latest when the machine restarts."""

    files = (TEXT_FILE, BOLD_FILE)

    def __enter__(self):
        import ctypes
        self.gdi = ctypes.windll.gdi32
        self.added = []
        for path in self.files:
            if not os.path.exists(path):
                raise SystemExit('no font file ' + path)
            if self.gdi.AddFontResourceW(path):
                self.added.append(path)
            else:
                raise SystemExit('Windows did not take the font ' + path)
        return self

    def __exit__(self, *_):
        for path in self.added:
            self.gdi.RemoveFontResourceW(path)


# What Word calls the faces inside a PDF.
PDF_FACES = {'VT323-Regular', 'Jersey15-Regular', 'VT323', 'Jersey15'}


def pdf_fonts(pdf):
    """The faces of a PDF and those of them that are not embedded."""
    import fitz
    doc = fitz.open(pdf)
    names, loose = set(), set()
    for i in range(len(doc)):
        for xref, ext, kind, name, ref, enc in doc.get_page_fonts(i):
            names.add(name.split('+')[-1])
            if ext == 'n/a':
                loose.add(name)
    return names, loose


def check_pdf(pdf, book):
    """The pages of the PDF against the plan of `Book.build`
    (docs/features/Books.md, owner's rulings of 2026-12-07):

    - the PDF has as many pages as the plan, and every case, chapter and
      Notes page is on the page the plan gave it (a part that ran over
      moves all that follows);
    - a one-page case holds its head, its practice grid and its answer
      line on its page;
    - a two-page case opens on a left (even) page that holds its practice
      grid, and its grid and answer line are on the facing page;
    - the contents give each part its page first, a chapter as "1. Home";
    - a chapter's page lists each case as "page 10 4x4 Case 1".

    Returns the number of pages, what is wrong, and for each practice grid
    under the cards how far it sits off the middle of its room (positive:
    too low), its head, its case and where the cards above it end, in
    inches from the top of the text."""
    import fitz
    doc = fitz.open(pdf)
    texts = [flat(page.get_text()) for page in doc]
    wrong = []

    def page(at):
        return texts[at - 1] if 0 < at <= len(texts) else ''

    if len(doc) != book.page:
        wrong.append('%d pages, the plan has %d' % (len(doc), book.page))
    offsets = []
    for case in book.cases:
        n = book.number[case['id']]
        head = case_head(n)
        at = book.at[case['id']]
        first = page(at)
        if not (has_case_head(first, n) and flat(book.subline(case)) in first):
            wrong.append('%s not on page %d' % (head, at))
            continue
        if PRACTICE_LABEL not in first:
            wrong.append('%s: no practice grid on page %d' % (head, at))
        if one_page(case):
            if flat(case['ask']) not in first:
                wrong.append('%s: its grid is not on page %d' % (head, at))
            continue
        if at % 2 == 1:
            wrong.append('%s opens on the right page %d' % (head, at))
        facing = page(at + 1)
        if not has_case_head(facing, n) or flat(case['ask']) not in facing:
            wrong.append('%s: its grid is not on page %d' % (head, at + 1))
        off = practice_offset(doc[at - 1], book)
        if off is not None:
            offsets.append((off[0], head, case['id'], off[1]))
    for at in book.fillers:
        if 'Notes' not in page(at):
            wrong.append('no Notes on page %d' % at)
    contents = page(2)
    for i, chapter in enumerate(book.data['chapters']):
        if not book.of_chapter(i):
            continue
        at = book.at['chapter_%d' % (i + 1)]
        row = flat('%d %s' % (at, book.chapter_line(i, chapter)))
        if row not in contents:
            wrong.append('contents: no "%s"' % row)
        listing = page(at)
        for case in book.of_chapter(i):
            n = book.number[case['id']]
            row = flat('page %d %s %s' % (book.at[case['id']],
                                          size_of(case), case_head(n)))
            if not re.search(re.escape(row) + r'(?!\d)', listing):
                wrong.append('chapter page %d: no "%s"' % (at, row))
    for text, anchor in (('How to play', 'howto'),
                         ('Solutions', 'solutions')):
        if anchor in book.at and flat('%d %s' % (book.at[anchor], text)) \
                not in contents:
            wrong.append('contents: no "%d %s"' % (book.at[anchor], text))
    return len(doc), wrong, offsets


# A practice grid under the cards more than this far off the middle of its
# room (inches) after the second layout fails the run.
CENTRE_LIMIT = 0.15


def practice_offset(pg, book):
    """How far the practice grid under the cards of a case's left page
    sits below the middle of the room between the cards and the foot of
    the text area, and where the cards end below the top of the text
    area, in inches; None when it is beside the last card."""
    labels = pg.search_for(PRACTICE_LABEL)
    if not labels:
        return None
    label = labels[0]
    images = [i['bbox'] for i in pg.get_image_info()
              if i['bbox'][1] >= label.y1 - 2]
    if not images:
        return None
    grid = max(images, key=lambda b: b[3])
    above = [d['rect'].y1 for d in pg.get_drawings()
             if d.get('fill') is not None and d['rect'].y1 <= label.y0 + 1
             and d['rect'].height > 4]
    if not above:
        return None
    cards = max(above)
    if label.x0 > pg.rect.width / 2 or grid[0] > pg.rect.width / 2:
        return None                         # beside the last card
    margins = TARGETS[book.target]['margins']
    foot = pg.rect.height - margins[3] * 72
    top, bottom = label.y0 - cards, foot - grid[3]
    return (round((top - bottom) / 2 / 72, 2),
            (cards - margins[2] * 72) / 72)


# --------------------------------------------------------------------- promo

def promo(book, etsy_pdf, out_docx, out_png, work):
    """Square pictures for the shop listing, made from the pages of the
    finished download."""
    import fitz
    words = BOOKS[book.book]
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
        return find_case(case) + (0 if one_page(case) else 1)

    size = 2000
    back = tuple(int(words['colour'][i:i + 2], 16) for i in (0, 2, 4))
    gold = tuple(int(words['accent'][i:i + 2], 16) for i in (0, 2, 4))
    big = ImageFont.truetype(BOLD_FILE, 150)
    mid = ImageFont.truetype(BOLD_FILE, 92)
    small = ImageFont.truetype(TEXT_FILE, 70)

    def sheet(title, sub):
        image = Image.new('RGB', (size, size), back)
        draw = ImageDraw.Draw(image)
        draw.rectangle((40, 40, size - 40, size - 40), outline=gold, width=5)
        draw.text((size / 2, 150), title, fill='white', font=mid, anchor='mm')
        draw.text((size / 2, size - 130), sub, fill=gold, font=small,
                  anchor='mm')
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
                   if not one_page(c)), book.cases[-1])
    spread = find_case(middle)
    hard = book.cases[-2]
    late = find_case(hard)
    words_at = find('What the words mean', 3)
    solutions = find('Solutions', len(texts) - 12)
    sides = sorted({c['rows'] for c in book.cases})
    out = []

    # 1. The cover of the listing.
    image, draw = sheet('', '%d cases  \u00b7  %d places  \u00b7  A4 and '
                        'Letter' % (len(book.cases),
                                    book.places()))
    draw.text((size / 2, 190), words['title'], fill='white', font=big,
              anchor='mm')
    draw.text((size / 2, 320), words['sub'], fill=gold, font=mid, anchor='mm')
    paste(image, page(late), (520, 1130), 760, turn=7)
    paste(image, page(spread + 1), (1500, 1130), 760, turn=-7)
    paste(image, page(spread), (1010, 1120), 800)
    out.append(image)

    # 2. A case is two pages.
    image, _ = sheet('Statements on the left, the grid on the right',
                     'Read what everyone says. Work out where everyone was.')
    paste(image, page(spread), (530, 1010), 880)
    paste(image, page(spread + 1), (1470, 1010), 880)
    out.append(image)

    # 3. Learning it.
    image, _ = sheet('Learn it in five minutes',
                     'The rules on one page, every word with a picture.')
    paste(image, page(find('How to play', 2)), (530, 1010), 880)
    paste(image, page(words_at), (1470, 1010), 880)
    out.append(image)

    # 4. The words.
    image, _ = sheet('Every word has one meaning',
                     'Beside, above, alone: a small grid shows each of them.')
    paste(image, page(words_at, 1300), (size / 2, 1010), 1180)
    out.append(image)

    # 5. The levels.
    image, _ = sheet('From %d\u00d7%d to %d\u00d7%d' % (
        sides[0], sides[0], sides[-1], sides[-1]),
        'From very easy to the hardest, chapter by chapter.')
    picks = [book.cases[i * (len(book.cases) - 1) // 3] for i in range(4)]
    for i, case in enumerate(picks):
        paste(image, page(shown(case)), (300 + i * 467, 1010), 440,
              turn=(4, -3, 3, -4)[i])
    out.append(image)

    # 6. Solutions.
    image, _ = sheet('Solutions included',
                     'Every case has exactly one answer, checked by machine.')
    paste(image, page(solutions, 1300), (size / 2, 1010), 1180)
    out.append(image)

    # 7. What is in the download.
    image, draw = sheet('What you get', 'Print the pages you want, as often '
                        'as you like.')
    lines = [
        '%d pages, full colour' % len(doc),
        'PDF in A4 and PDF in US Letter',
        '%d cases in %d chapters' % (len(book.cases),
                                     len(book.data['chapters'])),
        'How to play and a picture glossary',
        'All solutions at the back',
    ]
    for i, text in enumerate(lines):
        y = 520 + i * 210
        draw.line((250, y, 285, y + 35, 345, y - 40), fill=gold, width=14,
                  joint='curve')
        draw.text((400, 520 + i * 210), text, fill='white', font=mid,
                  anchor='lm')
    out.append(image)

    os.makedirs(out_png, exist_ok=True)
    promo_doc = Document()
    normal_face(promo_doc.styles['Normal'])
    section = promo_doc.sections[0]
    section.page_width = section.page_height = Inches(8)
    for side in ('left', 'right', 'top', 'bottom'):
        setattr(section, side + '_margin', Inches(0))
    for i, image in enumerate(out):
        path = os.path.join(out_png, '%s_%02d.jpg' % (book.book, i + 1))
        image.save(path, quality=90)
        p = promo_doc.add_paragraph()
        tight(p)
        p.paragraph_format.line_spacing = 1.0
        picture(p, path, 8)
    promo_doc.save(out_docx)
    return len(out)


def report_fonts(pdf):
    """Prints the faces of a PDF; true when one is not the game's or is
    not embedded (a book for sale carries only faces it may carry)."""
    names, loose = pdf_fonts(pdf)
    print('  fonts: %s' % (', '.join(sorted(names)) or 'none'))
    strange = sorted(n for n in names if n not in PDF_FACES)
    if strange:
        print('  NOT A FACE OF THE GAME:', ', '.join(strange))
    if loose:
        print('  NOT EMBEDDED:', ', '.join(sorted(loose)))
    return bool(strange or loose)


# ---------------------------------------------------------------------- main

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--books', default='detective,cat,christmas')
    parser.add_argument('--sizes', default='a4,letter')
    parser.add_argument('--sample', type=int, default=None,
                        help='cases per chapter, for a quick look')
    parser.add_argument('--no-pdf', action='store_true')
    args = parser.parse_args()
    stamp = datetime.datetime.now().strftime('%Y%m%d_%H%M%S')
    out = os.path.join(ROOT, 'output', stamp)
    work = os.path.join(out, '_work')
    for name in ('kdp_docx', 'kdp_pdf', 'etsy_docx', 'etsy_pdf',
                 'etsy_promo_docx', 'etsy_promo_pdf', '_work'):
        os.makedirs(os.path.join(out, name), exist_ok=True)
    pairs = []
    built = []
    for name in args.books.split(','):
        names, cases = Book(name, 'a4', 'etsy', work, args.sample).undrawn()
        print('%s: %d maps show an object without a drawing%s' % (
            name, len(cases), (': ' + ', '.join(names)) if names else ''),
            flush=True)
        for target in ('kdp', 'etsy'):
            for size in args.sizes.split(','):
                # The paperback is A4 only (owner, 2026-12-02).
                if size not in TARGETS[target]['sizes']:
                    continue
                book = Book(name, size, target, work, args.sample)
                base = '%s_en_%s' % (name, size)
                docx = os.path.join(out, target + '_docx', base + '.docx')
                pdf = os.path.join(out, target + '_pdf', base + '.pdf')
                book.build(docx)
                pairs.append((docx, pdf))
                built.append((book, target, size, docx, pdf))
                print('docx', target, base, flush=True)
                if book.cramped:
                    print('  cards at the smallest size, practice grid '
                          'narrower than practice_min in the first layout: %s'
                          % ', '.join(book.cramped), flush=True)
    if args.no_pdf:
        return 0
    with GameFonts():
        export_pdfs(pairs)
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
            book = Book(book.book, size, target, work, args.sample, measured)
            book.build(docx)
            built[i] = (book, target, size, docx, pdf)
            again.append((docx, pdf))
            print('docx again', target, book.book, size, '(%d grids)'
                  % len(measured), flush=True)
    if again:
        with GameFonts():
            export_pdfs(again)
    failed = False
    promos = []
    for book, target, size, docx, pdf in built:
        pages, wrong, offsets = check_pdf(pdf, book)
        print('%s %s %s: %d pages (%d one-page cases, %d Notes pages), '
              'docx %.1f MB, pdf %.1f MB' % (
                  book.book, target, size, pages,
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
            docx2 = os.path.join(out, 'etsy_promo_docx',
                                 '%s_en_promo.docx' % book.book)
            n = promo(book, pdf, docx2,
                      os.path.join(out, 'etsy_promo_pdf', 'images'), work)
            promos.append((docx2, os.path.join(
                out, 'etsy_promo_pdf', '%s_en_promo.pdf' % book.book)))
            print('  promo: %d square pages' % n)
    if promos:
        with GameFonts():
            export_pdfs(promos)
        for _, pdf in promos:
            failed = report_fonts(pdf) or failed
    print('wrote', out)
    return 1 if failed else 0


if __name__ == '__main__':
    sys.exit(main())
