"""Lays out the printed books in HTML and CSS and prints them to PDF with
headless Chrome (docs/features/Books.md, "The layout in HTML"; owner,
2026-12-08; APP-UX-034). Until 2026-12-08 this file laid the books out in
Word (python-docx) and had Word export the PDFs (docs/History.md).

Input: output/book/<lang>/<book>/book.json and its pictures, written by
    dart run tool/make_book_cases.dart
    RUBY_BOOK=output/book flutter test test/book/book_test.dart
(or all three steps with `py -3 tool/make_books.py`). This file reads them
and writes pages; every word a page prints comes from book.json
(APP-L10N-004), every colour, face and size from tool/book_style.css.

    py -3 tool/make_book.py [--lang ro,en-US] [--books detective,cat,christmas]
                            [--targets kdp,etsy] [--sizes a4,letter]
                            [--jobs 4] [--keep]

writes output/<yyyymmdd_hhmmss>/<lang>/ with kdp_pdf/ (A4; Letter too when
--sizes names it, TODO 202), etsy_pdf/ (A4 and Letter) and etsy_promo_pdf/
(the promo PDF and its JPG squares in images/); a file is
<book>_<language>_vol<N>_<size>.pdf (owner, 2026-12-08; volumes Detective 1,
Cats 2, Christmas 3 since that night). Without --sizes each target makes
its own sizes (`TARGETS[...]['sizes']`); with it, the sizes named that the
target can make, its extra sizes included.
After a whole run that went well, _work and every older batch are deleted.

    py -3 tool/make_book.py --order-only [--books detective,cat]

writes output/book/order/<book>.txt, the cases of each book in the page
order every language prints them in (the one-page cases that are spreads
are the union over every language built), lays nothing out and needs no
code: tool/number_book.dart numbers the cases from it before the PDFs print
the codes (owner, 2026-12-09).

    py -3 tool/make_book.py --proof --lang en-US,ro --book detective
                            --target kdp,etsy --size a4,letter

prints the key pages only, into output/book_proof/<lang>_<book>_<target>_
<size>.pdf, a PNG of each page in the folder of the same name, a contact
sheet ..._sheet.png and one promo square ..._promo.pdf/.jpg.

How: the whole book is planned page by page (`Book.plan`), laid out once by
Chrome without its pictures, where tool/book_fit.js sets each page's type as
large as its room allows and reports what does not fit (`measure`); the plan
is corrected (a 6x6 case that does not fit becomes a spread, in every
edition of the book: `shared_layout`) and laid out again until nothing
changes. Chrome then prints the pages with their pictures and the measured
sizes, and tool/book_html_check.py checks the PDF.
"""

import argparse
import functools
import html
import json
import os
import re
import shutil
import subprocess
import sys
import time
import urllib.parse

from PIL import Image, ImageFilter, ImageOps

from book_html_check import (check_codes, check_pdf, code_list, contact_sheet,
                              grid_fraction)

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TOOL = os.path.join(ROOT, 'tool')
# RUBY_BOOK_SRC points a run at another output/book, as a git worktree's
# proof at the main checkout's (2026-12-09).
SRC = os.environ.get('RUBY_BOOK_SRC') or os.path.join(ROOT, 'output', 'book')
ART = os.path.join(ROOT, 'assets', 'art')
OUT = os.path.join(ROOT, 'output', 'book_proof')
# The pictures made for print, kept between runs (not in a batch, so that
# the tidy of a batch leaves them).
CACHE = os.path.join(ROOT, 'output', 'book_cache')
# The record of every app code issued (docs/features/BookCodes.md).
CODE_LIST = os.path.join(ROOT, 'lib', 'data', 'books', 'book_codes.json')
STYLE = os.path.join(TOOL, 'book_style.css')

# The books, in order. Their colours, faces and sizes are in
# tool/book_style.css; their words in book.json.
BOOKS = {
    'detective': {},
    'cat': {},
    'christmas': {},
}
CHROME = os.environ.get(
    'RUBY_CHROME', r'C:\Program Files\Google\Chrome\Application\chrome.exe')

IN = 25.4  # millimetres an inch

# Page sizes in millimetres.
SIZES = {'a4': (210.0, 297.0), 'letter': (8.5 * IN, 11 * IN)}

# The targets (owner, 2026-12-02 and 2026-12-08): margins in millimetres,
# the sizes each is made in, picture widths in pixels and JPEG quality. The
# practice grid is as wide in pixels as the map since 2026-12-08: it is
# printed as large as the map (until then 1210 and 480 pixels, for a grid
# about half as wide). Etsy's are smaller to stay under its 20 MB a file.
TARGETS = {
    'kdp': {'sizes': ('a4',), 'mirror': True,
            # US Letter for KDP's Expanded Distribution (TODO 202, 2026-12-10:
            # its list of trim sizes holds 8.5 x 11 in and not A4), made only
            # when --sizes names it. Not in the union of spreads nor in the
            # shared layout: the one page order of the numbered codes stays
            # the A4 and Etsy editions'; a 6x6 case that does not fit on it
            # is reported ("not in the page order"), not moved. The margins
            # are the A4 ones, in millimetres.
            'extra_sizes': ('letter',),
            'margins': {'top': 15, 'bottom': 18, 'inside': 24, 'outside': 17},
            # A grid is printed 8 to 12.5 cm wide since 2026-12-08: 1600
            # pixels are 340 to 500 dots an inch (2200 until then, for
            # 17 cm; a book came to 98 MB with its practice grids at that
            # width). On the evening of 2026-12-09 (TODO 292: a 120-case
            # file was 107 to 111 MB) the maps went to 1300 pixels at
            # quality 88, the practice grid to 1000 and the solved maps to
            # 640; back to 1600, 1300 and 700 at 92 on 2026-12-10 (owner,
            # TODO 299: KDP takes a file of up to 650 MB, "no need to
            # reduce the image quality for the KDP"), about 110 MB a book.
            'px': {'map': 1600, 'practice': 1300, 'solved': 700, 'term': 640,
                   'face': 320},
            'q': 92},
    'etsy': {'sizes': ('a4', 'letter'), 'mirror': False,
             'margins': {'top': 0.6 * IN, 'bottom': 0.6 * IN,
                         'inside': 0.6 * IN, 'outside': 0.6 * IN},
             # The practice grid lighter than the map, 560 pixels, and the
             # heads 150 (2026-12-08, owner: Etsy under 20 MB a file; Chrome
             # embeds a head once for every card, 9 MB a book at 300).
             # Maps 960 pixels and quality 72 (1050 and 74 until then): the
             # first whole Christmas download of the HTML layout was 20.7 MB.
             # The practice grid a greyscale PNG (720 pixels) since the
             # design review of 2026-12-08 (owner: the 560-pixel JPEG blurred
             # the numbers and names of a 9x9 grid; kept while an Etsy file
             # stays under 20 MB).
             # Maps 900 and the practice grid 720 since the place strips
             # of the same night (2026-12-08): with the banners the books
             # grew by four to ten pages and a cats download to 20.7 MB.
             # With 120 cases a book (2026-12-09 evening, TODO 291) an Etsy
             # file came to 33 to 34 MB: maps 560 pixels at quality 60, the
             # practice grid 520 in eight greys, the solved maps 300, the
             # place strips at their own pixels (enlarged three times they
             # were 1.7 MB of a download, and twice no less: Chrome stores
             # the pixels raw). A map is then printed at 114 to 164 dots an
             # inch, the practice grid 111 to 152, a solved map 116; the
             # KDP files are untouched. Since 2026-12-19 the practice grid is
             # the unlit map, sharpened (owner: sharpen the grey grid only;
             # Pictures.practice), 520 pixels in six greys: the sharper grid
             # packs worse, and in eight greys its 120 grids came to about
             # 7.0 MB of a download instead of 4.9 (measured on the en-GB
             # Detective proof against the A4 file of 2026-12-18, 18.3 MB),
             # about 20.4 MB a file; in six about 5.9 MB, 19.3 MB a file.
             'px': {'map': 560, 'practice': 520, 'solved': 300, 'term': 420,
                    'face': 150},
             'practice_png': 6,
             'strip_zoom': 1,
             'q': 60},
}


def sizes_of(target, asked=None):
    """The sizes [target] is made in: its own when [asked] (the --sizes
    argument) is None, else those named that it can make, its extra sizes
    included (TODO 202, 2026-12-10)."""
    spec = TARGETS[target]
    if asked is None:
        return list(spec['sizes'])
    can = spec['sizes'] + spec.get('extra_sizes', ())
    return [s for s in asked.split(',') if s in can]

# The promo squares for the shop: 8 inches, as since 2026-11-26.
PROMO_SIDE = 8 * IN

# The page plan by grid size (owner, 2026-12-08): up to 6x6 one page, up to
# 9x9 a spread from a left page, larger three pages.
ONE_PAGE_SIDE = 6
SPREAD_SIDE = 9

# The least a grid square may be on a printed page, in millimetres (owner,
# 2026-12-08: "every grid square at least 10 mm").
MIN_SQUARE = 10.0

# Words on a page of words: each a row, its picture on the left and its
# explanation on the right (owner, 2026-12-09, B3), the explanation at the
# ruled 15 points (not fitted); the picture 40 mm wide (--term-row-pic) so
# that four fit a page (owner, 2026-12-09: a third of the text width took
# three). As many as fit one page in every edition of a book
# (`shared_layout`): the measure tries four, then three, then two. Until
# 2026-12-09 six in three columns (docs/History.md).
WORDS_PER_PAGE = (4, 3, 2)
# Six solved grids a page, two columns of three (owner, 2026-12-09: nine
# were cramped for 7x7 and 8x8; Gemini's review). Nine until then.
SOLUTIONS_PER_PAGE = 6
SOLUTION_COLUMNS = 2
# A chapter's objects on two pages since 2026-12-09 (owner, TODO 286: "so
# that the images would appear slightly larger. Some of the images have two
# variants and they appear quite small"): first what one can be on, then
# what fills its square, with the areas. One page until then.
SEE_PAGES = 2
# The columns of a page of objects by how many drawings it holds (a tile
# with two drawn variants is as wide as two), so that the drawings are as
# large as the page allows.
SEE_COLUMNS = ((20, 4), (30, 5), (10 ** 6, 7))
# Drawings in the row under a chapter's list of cases.
VIGNETTE = 6

# How far a page's type may shrink below the design's largest (the "fit"
# sizes of book_style.css), for the pages that are fitted one by one.
FIT_MIN = {'see': 0.55, 'howto': 0.7, 'stuck': 0.7, 'contents': 0.7}

# The case's code for the app on the heading line, right-aligned (owner,
# 2026-12-09, B8), in VT323 at most this size; smaller in a book whose
# longest wording would reach the centred level line.
CODE_MAX = 14.0
# Stands for a code while book.json has none, to keep its room.
CODE_SAMPLE = '888-888'

# The other books' names, to tell a line meant for another mode.
MODE_WORDS = {'detective': ('detective',), 'cat': ('cat',),
              'christmas': ('christmas', 'xmas')}

# The cards: one size for every one-page case and one for every spread's
# left page of a book, the largest that fits its wordiest case, and not
# under 14 points of VT323 (owner, 2026-12-08: "one size for all one-page
# cases", "the book reads consistently"). A one-page case that would need
# less becomes a spread. The largest sizes are the tokens named here. A
# spread's cards may go to 13.5 points ("about 14", the owner's words)
# since the place strips of 2026-12-08 took 11 mm of every page: the
# wordiest 9x9 cases of the Portuguese (Portugal) books did not fit at 14
# on Letter.
CARD_FLOOR = {'case1': 14.0, 'cards': 13.5}
CARD_TOKENS = {'case1': '--t-card-one', 'cards': '--t-card'}


# The line of page numbers under a case, in points at most (VT323), and
# the faces whose widths measure it.
FOOT_MAX = 13.0
TEXT_FACE = os.path.join(ROOT, 'assets', 'fonts', 'VT323-Regular.ttf')
BOLD_FACE = os.path.join(ROOT, 'assets', 'fonts', 'Jersey15-Regular.ttf')


@functools.lru_cache(maxsize=None)
def _advances(face):
    from fontTools.ttLib import TTFont
    font = TTFont(face)
    widths, cmap = font['hmtx'], font.getBestCmap()
    upm = font['head'].unitsPerEm
    return {code: widths[name][0] / upm for code, name in cmap.items()}


def advance(face, text):
    """The width of [text] in [face], in ems."""
    widths = _advances(face)
    return sum(widths.get(ord(c), widths[32]) for c in printable(text))


# The band at the top of every page (owner, 2026-12-08): on a chapter's
# pages the strip of its place, the game's own over a case
# (assets/art/ui/place_tops/<place>.png, `placeTopOf` in
# lib/widgets/ui_art.dart: the file is named by the place's id, as the
# chapter is; a copy in another period with no strip of its own takes its
# base's, book.json's 'strip', GEN-095, 2026-12-11); elsewhere the mode's own top (lib/theme/mode_look.dart), and
# for the detective, which has none, a band of its oxblood (book_style.css).
PLACE_TOPS = os.path.join(ART, 'ui', 'place_tops')
# The name in the middle of the foot of a page outside a chapter: the line
# of book.json that heads its section (owner, 2026-12-08 night).
SECTIONS = {'contents': 'contents', 'howto': 'howToPlay', 'stuck': 'stuck',
            'words': 'wordsTitle', 'sols': 'solutions'}
MODE_TOPS = {'cat': 'ui/top_cat.png', 'christmas': 'ui/top_christmas_snow.png'}
# The height of the mode's top outside the chapters, in millimetres.
MODE_TOP_H = 9.0
# How near the paper's top edge the band may come, in millimetres: KDP's
# least margin without bleed is 0.25 inch (6.35 mm); 1.65 mm more for the
# trim's tolerance.
BANNER_TOP = 8.0


def place_strip(place):
    """The strip of a place; a book whose place has none fails the run."""
    path = os.path.join(PLACE_TOPS, place + '.png')
    if not os.path.exists(path):
        raise SystemExit('no strip for the place %s: %s' % (place, path))
    return path


@functools.lru_cache(maxsize=None)
def css_tokens():
    """The design's variables of tool/book_style.css, as text: the card
    sizes and the books' colours are read from there, not repeated."""
    css = open(STYLE, encoding='utf-8').read()
    root = re.search(r':root\s*\{([^}]*)\}', css).group(1)
    tokens = dict(re.findall(r'(--[\w-]+):\s*([^;]+);', root))
    for book, block in re.findall(
            r'body\[data-book="(\w+)"\]\s*\{([^}]*)\}', css):
        for name, value in re.findall(r'(--[\w-]+):\s*([^;]+);', block):
            tokens['%s%s' % (book, name)] = value.strip()
    return tokens


def card_colour(person):
    """The colour of a person's card as the stylesheet mixes it: their
    colour --card-tint into white, the thing to find's --silent-card."""
    tokens = css_tokens()
    if person['silent']:
        return tokens['--silent-card'].strip()
    keep = float(tokens['--card-tint'].rstrip('%')) / 100
    return '#' + ''.join(
        '%02x' % round(255 - (255 - int(person['colour'][i:i + 2], 16)) * keep)
        for i in (1, 3, 5))


def card_min(kind):
    points = float(css_tokens()[CARD_TOKENS[kind]].rstrip('pt'))
    return round(CARD_FLOOR[kind] / points, 3)


# The first pictures of words a newcomer needs, on the rules page.
TIPS = ('tip1', 'tip2', 'tip3', 'tip4', 'tip5', 'tip6', 'lastTip')
# The rules page printed the cards of three words ("Row and column", "On",
# "Beside") under its example until 2026-12-10 (owner, TODO 295: three
# worked examples instead, one per step; the words stay on their pages).

# The website, a link wherever a line names it (owner, 2026-12-10, TODO
# 296 and 298: "find out more on jini.solutions/ruby").
WEBSITE = 'jini.solutions/ruby'
# The year of the copyright page (owner, 2026-12-10, TODO 298), put in
# place of {year} in its lines; the first edition's.
YEAR = 2026


def app_version(pubspec=None):
    """The version of the app whose cases the book prints, from
    pubspec.yaml ("1.1.0+2" gives "1.1.0": the build number is the store's
    own). Owner, 2026-12-12: "the books must match the app. When the app is
    released, the books get released afterwards, and should reference the
    compatible app version at the time of their release"
    (docs/features/Books.md). The copyright page prints it."""
    path = pubspec or os.path.join(ROOT, 'pubspec.yaml')
    with open(path, encoding='utf-8') as f:
        for line in f:
            m = re.match(r'version:\s*([^\s+#]+)', line)
            if m:
                return m.group(1)
    raise SystemExit('no version in %s' % path)

PAGE_MARK = '{page}'
BLANK = ('data:image/gif;base64,'
         'R0lGODlhAQABAIAAAAAAAP///yH5BAEAAAAALAAAAAABAAEAAAIBRAA7')


def file_code(code):
    """A language as a file name has it: "ro", "en-us"."""
    return code.lower()


def printable(text):
    """The narrow no-break space French sets before a colon is in none of
    the game's faces: Chrome would set it in a face of its own."""
    return text.replace('\u202f', '\u00a0')


def esc(text):
    """Text for the page, the sign × in the bold face (owner, 2026-12-08:
    VT323 draws it as a capital X, "3X3")."""
    return html.escape(printable(text)).replace(
        '\u00d7', '<span class="times">\u00d7</span>')


def line_or(lines, key, fallback=''):
    """A book line of book.json, or [fallback] while the wording does not
    have it yet (2026-12-08: the lines of the design review wait for the
    wording layer; the page then shows no word of its own)."""
    return lines.get(key) or fallback


def mode_line(lines, key, book):
    """The book line [key] as [book]'s mode says it (owner, 2026-12-09, B4:
    "Cats can be on:", "No character can be on:"): a line whose name starts
    with [key] and names this book's mode, or the one such line that names
    no other mode; else [key] itself. *Why:* the wording layer adds the
    per-mode lines under names of its own; until then the plain line."""
    mine = [k for k in lines if k.startswith(key) and k != key and lines[k]]
    other = [w for b, ws in MODE_WORDS.items() if b != book for w in ws]
    named = [k for k in mine if any(w in k.lower() for w in MODE_WORDS[book])]
    if named:
        return lines[named[0]]
    free = [k for k in mine if not any(w in k.lower() for w in other)]
    return lines[free[0]] if len(free) == 1 else lines[key]


def code_line(lines):
    """The line that prints a case's code, "App code {code}" (B8): the
    book line whose words hold {code}; empty while there is none."""
    for key in sorted(lines):
        if '{code}' in (lines[key] or '') and not key.startswith('stuck'):
            return lines[key]
    return ''


def stuck_line(lines):
    """The tip that sends a stuck reader to the app ("Stuck? In the game,
    open the Book door ...", B8): a book line named stuck-something, not
    the heading "stuck" itself; empty while there is none."""
    for key in sorted(lines):
        if key.startswith('stuck') and key != 'stuck' and lines[key]:
            return lines[key]
    return ''


def url(path):
    return 'file:///' + urllib.parse.quote(path.replace('\\', '/'), safe=':/')


def marked(text):
    """Text with ** round its bold words."""
    return ''.join('<b>%s</b>' % esc(part) if i % 2 else esc(part)
                   for i, part in enumerate(text.split('**')) if part)


def linked(text):
    """[text] escaped, the website in it a link (TODO 296, 298)."""
    return esc(text).replace(
        WEBSITE, '<a class="web" href="https://%s">%s</a>' % (WEBSITE, WEBSITE))


def anchor(name):
    return 'a-' + re.sub(r'[^A-Za-z0-9_-]', '-', name)


# ----------------------------------------------------------------- pictures

class Pictures:
    """The pictures of one target, made once into output/book_proof/_cache
    and kept between runs. In the measuring pass every picture is a blank:
    the stylesheet gives every picture its size."""

    def __init__(self, target, measure=False):
        self.spec = TARGETS[target]
        self.dir = os.path.join(CACHE, target)
        self.measure = measure

    def _cached(self, source, name, make):
        if self.measure:
            return BLANK
        # The widths and quality in the folder's name: a change of them
        # makes the pictures again.
        px = self.spec['px']
        path = os.path.join(self.dir, '%d_%d_%d_%d_%d_q%d' % (
            px['map'], px['practice'], px['solved'], px['term'], px['face'],
            self.spec['q']) + ('_png%d' % self.spec['practice_png']
                               if self.spec.get('practice_png') else ''),
            name)
        if (not os.path.exists(path)
                or os.path.getmtime(path) < os.path.getmtime(source)):
            os.makedirs(os.path.dirname(path), exist_ok=True)
            # Made under another name and moved: books made side by side
            # share the faces.
            temp = '%s.%d%s' % (path[:-4], os.getpid(), path[-4:])
            make(temp)
            try:
                os.replace(temp, path)
            except PermissionError:
                # Another book made it at the same time and Windows holds
                # it open: theirs is the same picture.
                os.remove(temp)
        return url(path)

    @staticmethod
    def _flat(source):
        image = Image.open(source).convert('RGBA')
        white = Image.new('RGBA', image.size, 'white')
        return Image.alpha_composite(white, image).convert('RGB')

    @staticmethod
    def _narrow(image, width):
        if image.width > width:
            image = image.resize(
                (width, round(image.height * width / image.width)),
                Image.LANCZOS)
        return image

    def _jpeg(self, rel, kind):
        source = os.path.join(SRC, rel)

        def make(path):
            image = self._narrow(self._flat(source), self.spec['px'][kind])
            image.save(path, quality=self.spec['q'], optimize=True)
        return self._cached(source, kind + '/' + rel.replace('/', '_')[:-4]
                            + '.jpg', make)

    def map(self, rel):
        return self._jpeg(rel, 'map')

    def solved(self, rel):
        return self._jpeg(rel, 'solved')

    def term(self, rel):
        return self._jpeg(rel, 'term')

    def practice(self, rel):
        """The practice grid (under the pencil): the case's unlit map
        (`maps_plain/`, drawn by test/book/book_test.dart without the shade
        indoors and the light of lamps and windows, APP-UX-037) in grey,
        stretched to full contrast, sharpened, then inked: dark lines,
        walls and numbers at full ink, a floor at 45%.

        *Why:* owner, 2026-12-18/19, style "A: grey, more contrast": made
        from the lit colour map, with a floor kept at 22% of its ink (owner,
        2026-12-02 and 2026-12-08), the grid was "too high brightness such
        that the details can no longer be seen" and its contours blurry
        after the PDF's downsizing. Only the grey grid is sharpened (owner's
        choice); the maps and solved maps are as before."""
        source = os.path.join(SRC, rel)
        if not self.measure and not os.path.exists(source):
            sys.exit('no unlit map %s: draw the pictures again (book_test '
                     'draws maps_plain/ since 2026-12-19)' % source)

        def ink(v):
            keep = 1.0 if v <= 90 else 0.45 if v >= 170 else (
                1.0 - (v - 90) / 80 * 0.55)
            return round(255 - (255 - v) * keep)

        def make(path):
            image = self._flat(source).convert('L')
            image = self._narrow(image, self.spec['px']['practice'])
            image = ImageOps.autocontrast(image, cutoff=0.5)
            image = image.filter(
                ImageFilter.UnsharpMask(radius=1.0, percent=120, threshold=2))
            image = image.point(ink)
            greys = self.spec.get('practice_png')
            if greys:
                # Few greys: Chrome embeds a PNG as raw pixels packed with
                # Flate, 14 MB a book at 256 greys and 3.9 MB at 16
                # (2026-12-08; eight from 2026-12-09, TODO 291; six since
                # 2026-12-19, TARGETS); the walls, lines and numbers stay
                # sharp. Equal bins of 256 / greys, which for six is not a
                # whole number.
                image.point(lambda v: v * greys // 256 * 255 // (
                    greys - 1)).save(path, compress_level=6)
            else:
                image.save(path, quality=self.spec['q'], optimize=True)
        # 'practice2': the unlit, sharpened grid of 2026-12-19, not the
        # pictures cached before it.
        return self._cached(source, 'practice2/' + rel.replace('/', '_')[:-4]
                            + ('.png' if self.spec.get('practice_png')
                               else '.jpg'), make)

    def face(self, rel, back):
        """A head on a card, bare and as large as its square allows: the
        drawing's own box, made square (owner, 2026-12-02: no circle), on the
        card's own colour [back] ("#rrggbb") and saved as a JPEG. *Why:*
        Chrome embeds a picture once for every card it is on, and the heads
        as PNG files took 3.5 MB of an Etsy cats book (2026-12-08)."""
        source = os.path.join(SRC, rel)

        def make(path):
            image = Image.open(source).convert('RGBA')
            box = image.getchannel('A').point(
                lambda v: 255 if v > 24 else 0).getbbox() or (
                0, 0, image.width, image.height)
            image = image.crop(box)
            side = round(max(image.size) * 1.04)
            fill = tuple(int(back[i:i + 2], 16) for i in (1, 3, 5)) + (255,)
            square = Image.new('RGBA', (side, side), fill)
            square.alpha_composite(image, ((side - image.width) // 2,
                                           (side - image.height) // 2))
            width = self.spec['px']['face']
            square.resize((width, width), Image.LANCZOS).convert('RGB').save(
                path, quality=88, optimize=True)
        return self._cached(source, 'face/%s_%s.jpg' % (
            rel.replace('/', '_')[:-4], back[1:]), make)

    def zoom(self):
        """How many times a strip is enlarged pixel for pixel: three, or
        what the target says (Etsy twice since 2026-12-09, TODO 291: the
        twelve strips of a book were 1.7 MB of a download)."""
        return self.spec.get('strip_zoom', 3)

    def _zoomed(self, name):
        """A cache name that tells the enlargement apart from the usual
        three times, so that the KDP pictures keep their names."""
        z = self.zoom()
        return name if z == 3 else '%s_x%d%s' % (name[:-4], z, name[-4:])

    def strip(self, path):
        """A place's strip, enlarged three times pixel for pixel (nearest
        neighbour): pixel art stays crisp in print and in a viewer that
        smooths what it enlarges (owner, 2026-12-08: "pixel-crisp")."""
        z = self.zoom()

        def make(out):
            image = Image.open(path).convert('RGBA')
            image.resize((image.width * z, image.height * z),
                         Image.NEAREST).save(out)
        return self._cached(path, self._zoomed(
            'strip/' + os.path.basename(path)), make)

    def tiled(self, path, width_mm, height_mm):
        """The mode's top repeated across [width_mm] at [height_mm], whole
        pixels three times enlarged, as the game repeats it along its bar."""
        z = self.zoom()

        def make(out):
            tile = Image.open(path).convert('RGBA')
            tile = tile.resize((tile.width * z, tile.height * z),
                               Image.NEAREST)
            width = round(tile.height * width_mm / height_mm)
            image = Image.new('RGBA', (width, tile.height))
            for x in range(0, width, tile.width):
                image.alpha_composite(tile, (x, 0))
            image.save(out)
        return self._cached(path, self._zoomed('tiled/%s_%d.png' % (
            os.path.basename(path)[:-4], round(width_mm * 10))), make)

    def thing(self, art):
        source = os.path.join(ART, art + '.png')

        def make(path):
            image = Image.open(source).convert('RGBA')
            image.thumbnail((260, 260), Image.LANCZOS)
            image.save(path)
        return self._cached(source, 'thing/' + art.replace('/', '_') + '.png',
                            make)

    def asset(self, rel):
        return BLANK if self.measure else url(os.path.join(ART, rel))

    def book_art(self, rel):
        """A drawing of the books' own, in tool/book_art/ (not shipped with
        the app): the pencil over the practice grid."""
        return BLANK if self.measure else url(os.path.join(ROOT, 'tool',
                                                           'book_art', rel))


# --------------------------------------------------------------------- book

class Book:
    """One book of one language in one target and size: its plan and the
    HTML of its pages."""

    def __init__(self, lang, book, target, size, shared=None):
        self.lang, self.book, self.target, self.size = lang, book, target, size
        self.data = json.load(open(os.path.join(SRC, lang, book, 'book.json'),
                                   encoding='utf-8'))
        self.text = self.data['words']
        self.lines = self.text['lines']
        # The cases in the generator's order until `plan`, which puts them
        # in page order and numbers them so (2026-12-09, TODO 279).
        self.cases = self.data['cases']
        self.number = {c['id']: i + 1 for i, c in enumerate(self.cases)}
        used = {'rowcol'}
        for case in self.cases:
            used.update(case['terms'])
        self.terms = [t for t in self.data['terms'] if t['id'] in used]
        self.links = {t['id'] for t in self.terms}
        for chapter in self.data['chapters']:
            place_strip(chapter.get('strip', chapter['id']))
        spec = TARGETS[target]
        self.page_w, self.page_h = SIZES[size]
        m = spec['margins']
        self.margins = m
        self.text_w = self.page_w - m['inside'] - m['outside']
        self.text_h = self.page_h - m['top'] - m['bottom']
        self.foot_pt = self.foot_points()
        self.code_words = code_line(self.lines)
        self.code_pt = self.code_points()
        self.pics = Pictures(target)
        self.fits = {}
        # 6x6 cases laid out as a spread (`measure`, `shared_layout`).
        shared = shared or {}
        self.spreads = set(shared.get('spreads', ()))
        self.words_per = shared.get('words_per', WORDS_PER_PAGE[0])
        self.plan()

    # -- the plan

    def layout(self, case):
        side = max(case['rows'], case['cols'])
        if side <= ONE_PAGE_SIDE and case['id'] not in self.spreads:
            return 'one'
        return 'spread' if side <= SPREAD_SIDE else 'three'

    def of_chapter(self, index):
        """The cases of a chapter in page order (`self.cases`)."""
        return [c for c in self.cases if c['chapter'] == index + 1]

    def pages_of(self, case):
        return {'one': 1, 'spread': 2, 'three': 3}[self.layout(case)]

    def in_page_order(self, cases, page):
        """The cases of one chapter in the order they are printed, the
        first starting on [page] (owner, 2026-12-09, TODO 279: "Instead of
        the Notes pages ... add at convenient places where Notes pages used
        to be, simply the one-page puzzles"). A case of two or three pages
        must start on a left (even) page; the order is the one with the
        fewest gaps, and among those the one nearest the generator's: at
        each step the earliest case still to come that leaves the fewest
        gaps (so a one-page case fills the page before a spread, or follows
        a spread that would otherwise start on a right page). The cases are
        numbered in this order. Where every order leaves a gap (a chapter
        of spreads only, whose three first pages put its first spread on a
        right page), a Notes page fills it (`plan`), and the run names it.
        The search is over the chapter's cases as a set and the side of the
        page (a chapter has few cases: 2^n states)."""
        sizes = [self.pages_of(c) for c in cases]
        n, done = len(cases), (1 << len(cases)) - 1

        @functools.lru_cache(maxsize=None)
        def gaps(mask, odd):
            """The fewest Notes pages for the cases not in [mask], the next
            starting on a right page when [odd]."""
            if mask == done:
                return 0
            return min(step(mask, odd, i)[0] for i in range(n)
                       if not mask >> i & 1)

        def step(mask, odd, i):
            gap = 1 if sizes[i] > 1 and odd else 0
            after = (odd + gap + sizes[i]) % 2
            return gap + gaps(mask | 1 << i, after), after

        out, mask, odd = [], 0, page % 2
        while mask != done:
            least = gaps(mask, odd)
            for i in range(n):
                if mask >> i & 1:
                    continue
                total, after = step(mask, odd, i)
                if total == least:
                    out.append(cases[i])
                    mask, odd = mask | 1 << i, after
                    break
        return out

    def plan(self):
        """Every page of the book in order, as (kind, argument), and the
        page of every anchor. A spread starts on a left (even) page; where
        it would not, a one-page case of the chapter is printed before it
        (owner, 2026-12-09, TODO 279), and only where the chapter has none
        left a ruled Notes page (owner, 2026-12-07 and 2026-12-08), which
        the run names. Since 2026-12-09 the cases are numbered in page order
        (`self.cases`, `self.number`)."""
        pages, at = [], {}
        ordered, self.gaps, self.moved = [], [], []

        def add(kind, arg=None):
            pages.append((kind, arg))
            return len(pages)

        add('title')
        # Its verso, the copyright page (owner, 2026-12-10, TODO 298).
        add('copyright')
        at['contents'] = add('contents')
        at['howto'] = add('howto')
        at['stuck'] = add('stuck')
        self.word_pages = self.words_split()
        for k in range(len(self.word_pages)):
            n = add('words', k)
            at.setdefault('words', n)
            for term in self.word_pages[k]:
                at['t-' + term['id']] = n
        for i in range(len(self.data['chapters'])):
            mine = [c for c in self.data['cases'] if c['chapter'] == i + 1]
            if not mine:
                continue
            at['chapter-%d' % (i + 1)] = add('chapter', i)
            # The objects of the place on two pages (owner, 2026-12-09,
            # TODO 286); one until then.
            for part in range(SEE_PAGES):
                add('see', (i, part))
            order = self.in_page_order(mine, len(pages) + 1)
            self.moved += [c['id'] for c, was in zip(order, mine)
                           if c['id'] != was['id']]
            ordered += order
            for case in order:
                kind = self.layout(case)
                if kind == 'one':
                    at['case-%s' % case['id']] = add('case1', case)
                    continue
                if (len(pages) + 1) % 2 == 1:
                    add('notes', case['chapter'] - 1)
                    self.gaps.append(case['id'])
                at['case-%s' % case['id']] = add('cards', case)
                if kind == 'spread':
                    add('stack', case)
                else:
                    add('grid', case)
                    add('practice', case)
        # The cases in page order, and their numbers: "Case 12" is the
        # twelfth case a reader meets (owner, 2026-12-09, TODO 279).
        self.cases = ordered
        self.number = {c['id']: i + 1 for i, c in enumerate(ordered)}
        per = SOLUTIONS_PER_PAGE
        for k in range(0, len(self.cases), per):
            n = add('sols', k)
            at.setdefault('solutions', n)
            for case in self.cases[k:k + per]:
                at['sol-%s' % case['id']] = n
        self.pages, self.at = pages, at
        return pages

    def words_split(self):
        """The words over their pages: as many pages as `words_per` a page
        need, the words shared out so that no page is nearly empty (owner,
        2026-12-09, TODO 281: the rows of a page stand at even spacing, so
        a last page of one word would spread it over the page)."""
        per = self.words_per
        count = -(-len(self.terms) // per)
        out, start = [], 0
        for k in range(count):
            size = len(self.terms) // count + (
                1 if k < len(self.terms) % count else 0)
            out.append(self.terms[start:start + size])
            start += size
        return out

    # -- small pieces

    def foot_points(self):
        """The size of the line of page numbers under a case: one line in
        every language (2026-12-08: "...Solution: / page 129." wrapped on a
        spread's cards page), at most FOOT_MAX points, measured on the faces'
        own advance widths with three-digit page numbers."""
        page = self.text['pageAfter'].replace(PAGE_MARK, '888')
        plain = '%s %s ' % (self.lines['onePerLine'], page + page)
        bold = self.lines['wordsTitle'] + self.lines['solution']
        ems = (advance(TEXT_FACE, plain)
               + advance(BOLD_FACE, bold) * 0.92) * 1.04
        return round(min(FOOT_MAX, self.text_w / IN * 72 / ems), 2)

    def code_text(self, case):
        """"App code 482-913" (B8), or '' while book.json has no code."""
        if not self.code_words or not case.get('code'):
            return ''
        return self.code_words.replace('{code}', case['code'])

    def code_points(self):
        """The size of the code on a case's heading line (B8): the level
        line is centred on the text width, so the code has half of what the
        widest level line leaves, less the 4 mm gap; at most CODE_MAX
        points. Measured on the faces' own widths over every case of the
        book, with CODE_SAMPLE where a case has no code yet, so that the
        room is kept before the codes come."""
        words = self.code_words or 'App code {code}'
        mm = IN / 72
        least = self.text_w
        for case in self.cases:
            sub = '%s · %d×%d · %s' % (
                case['tier'], case['rows'], case['cols'], case['cast'])
            # Jersey 15 in capitals with .06 em letter spacing, 12.5 points.
            sub_mm = (advance(BOLD_FACE, sub.upper()) + 0.06 * len(sub)
                      ) * 12.5 * mm
            code = words.replace('{code}', case.get('code') or CODE_SAMPLE)
            room = (self.text_w - sub_mm) / 2 - 4 - 1
            least = min(least, room / (advance(TEXT_FACE, code) * mm))
        return round(min(CODE_MAX, least), 2)

    def place_of(self, case):
        return self.chapter_of(case)['name']

    def chapter_of(self, case):
        return self.data['chapters'][case['chapter'] - 1]

    def strip_size(self, chapter):
        """The width and height in pixels of a chapter's place strip."""
        with Image.open(place_strip(chapter.get('strip', chapter['id']))) as image:
            return image.size

    def banner(self, chapter=None):
        """The band at the top of a page in place of the running head (owner,
        2026-12-08: "in the whole chapter in the case and everywhere"): on a
        chapter's pages the strip of its place, as the game shows it over a
        case, as wide as the text area; elsewhere the mode's own top, or for
        the detective, which has none, a slim band of its oxblood."""
        if chapter is not None:
            w, h = self.strip_size(chapter)
            return ('<div class="banner" style="--bh:%.2fmm"><img src="%s">'
                    '</div>' % (self.text_w * h / w,
                                self.pics.strip(place_strip(chapter.get('strip', chapter['id'])))))
        top = MODE_TOPS.get(self.book)
        if not top:
            return '<div class="banner band"></div>'
        return ('<div class="banner" style="--bh:%.2fmm"><img src="%s">'
                '</div>' % (MODE_TOP_H, self.pics.tiled(
                    os.path.join(ART, top), self.text_w, MODE_TOP_H)))

    def case_head(self, case):
        n = self.number[case['id']]
        return self.text['caseHeads'][n - 1]

    def page_ref(self, page):
        return esc(self.text['page'].replace(PAGE_MARK, str(page)))

    def case_pages(self, case):
        """"page 10", or "pages 50-51" for a case of more than one page
        (owner, 2026-12-08, after the design review)."""
        first = self.at['case-%s' % case['id']]
        last = first + {'one': 0, 'spread': 1, 'three': 2}[self.layout(case)]
        if last == first:
            return self.page_ref(first)
        span = line_or(self.lines, 'pagesRange')
        if span:
            return esc(span.replace('{from}', str(first)).replace(
                '{to}', str(last)))
        return esc(self.text['page'].replace(
            PAGE_MARK, '%d–%d' % (first, last)))

    def page_after(self, page):
        before, _, after = self.text['pageAfter'].partition(PAGE_MARK)
        return '%s%d%s' % (esc(before), page, esc(after))

    def name(self):
        return ' \u00b7 '.join((self.text['title'], self.text['mode'],
                                self.text['volume'], self.text['language']))

    @staticmethod
    def levels(cases, field='tier'):
        out = []
        for c in cases:
            if c[field] not in out:
                out.append(c[field])
        return out

    def spans(self, pieces):
        """A statement's pieces: bold ones in the bold face, key words
        linked to their explanation (not blue, not underlined)."""
        out = []
        for p in pieces:
            t = esc(p['t'])
            if p['b']:
                t = '<b>%s</b>' % t
            if p.get('term') in self.links:
                t = '<a href="#%s">%s</a>' % (anchor('t-' + p['term']), t)
            out.append(t)
        return ''.join(out)

    def section(self, n, kind, body, place=None, head=True):
        side = 'left' if n % 2 == 0 else 'right'
        attrs = ''
        if kind in FIT_MIN:
            attrs += ' data-min="%s"' % FIT_MIN[kind]
        elif kind in CARD_TOKENS:
            attrs += ' data-min="%s"' % card_min(kind)
        fit = self.fits.get('p%d' % n)
        if fit is not None and fit < 1:
            attrs += ' style="--fit:%s"' % fit
        run = folio = ''
        if head:
            run = self.banner(place)
            # The page number in the outer corner, the place or the
            # section in the middle (owner, 2026-12-08 night).
            middle = (place['name'] if place is not None
                      else self.lines.get(SECTIONS.get(kind, ''), ''))
            folio = ('<div class="folio"><span class="n">%d</span>'
                     '<span class="where">%s</span><span class="n">%d</span>'
                     '</div>' % (n, esc(middle), n))
        return ('<section class="page k-%s %s" id="p%d"%s>%s'
                '<div class="body">%s</div>%s</section>'
                % (kind, side, n, attrs, run, body, folio))

    # -- front matter

    def page_title(self, n, _):
        case = self.cases[len(self.cases) * 2 // 3]
        body = (
            '<h1>%s</h1><div class="name">%s</div><div class="sub">%s</div>'
            '<div class="cover"><img src="%s"></div>'
            '<div class="counts">%s</div><div class="story">%s</div>' % (
                esc(self.text['title']),
                esc(' \u00b7 '.join((self.text['mode'], self.text['volume'],
                                     self.text['language']))),
                esc(self.lines['sub']), self.pics.map(case['maps'][0]),
                esc(self.text['titleCounts']), esc(self.lines['story'])))
        return self.section(n, 'title', body, head=False)

    def page_copyright(self, n, _):
        """The verso of the title page (owner, 2026-12-10, TODO 298; the
        holder "Jini Solutions" by the owner's ruling; the lines read by
        ChatGPT and Gemini the same day): the book's name and edition, the
        copyright line, the rights, on a download the personal-use licence,
        and the website; since 2026-12-12 the app version the book matches
        (owner: "the books must match the app"), since 2026-12-13 right
        above the website and pointing to it (owner, midday). The engine's note, the faces' credit and the
        publisher line stood between the licence and the website for one
        batch; the owner struck them the same day (TODO 301). No band, no
        page number, as the title page; the lines low on the page, as a
        verso is set."""
        year = str(YEAR)
        lines = [self.lines[k].replace('{year}', year)
                 for k in ('rights', 'noCopy')]
        if self.target == 'etsy':
            # The download, not the paperback.
            lines.append(self.lines['pdfLicence'])
        # The app version the book matches (owner, 2026-12-12), since
        # 2026-12-13 right above the website, which its second sentence
        # sends the reader to (owner, midday: "The cases match version
        # {version} of the app. Find more about the app on our website.").
        version = self.lines['appVersion'].replace('{version}',
                                                   app_version())
        body = ('<div class="name">%s</div><div class="edition">%s</div>'
                '%s<div class="version">%s</div>'
                '<div class="web">%s</div>' % (
                    esc(self.name()),
                    esc(self.lines['firstEdition'].replace('{year}', year)),
                    ''.join('<p>%s</p>' % linked(l) for l in lines),
                    esc(version),
                    linked(WEBSITE)))
        return self.section(n, 'copyright', body, head=False)

    def page_contents(self, n, _):
        rows = []

        # The page number, then the part; a chapter by its place's name
        # alone, no strip and no number before it (owner, 2026-12-09, B2;
        # "1. Home" and a small strip of the place until then).
        def line(text, key, after='', cls=''):
            rows.append('<span class="pg">%d</span>'
                        '<span><a class="%s" href="#%s">%s</a>%s</span>' % (
                            self.at[key], cls, anchor(key), esc(text), after))

        line(self.lines['howToPlay'], 'howto')
        line(self.lines['wordsTitle'], 'words')
        for i, chapter in enumerate(self.data['chapters']):
            mine = self.of_chapter(i)
            if not mine:
                continue
            line(chapter['name'], 'chapter-%d' % (i + 1),
                 ' <span class="lv">(%s)</span>' % esc(', '.join(
                     self.levels(mine, 'level'))), 'ch')
        line(self.lines['solutions'], 'solutions')
        body = '<h1>%s</h1><div class="toc">%s</div>' % (
            esc(self.lines['contents']), ''.join(rows))
        return self.section(n, 'contents', body)

    def term_card(self, term, linked=True):
        ident = ' id="%s"' % anchor('t-' + term['id']) if linked else ''
        out = ['<div class="term%s"%s><h3>%s</h3>' % (
            ' wide' if term['wide'] else '', ident, esc(term['title']))]
        if term['picture']:
            out.append('<img class="pic" src="%s">'
                       % self.pics.term(term['picture']))
            if term.get('example'):
                out.append('<p class="ex">%s</p>' % marked(term['example']))
        out.append('<p class="tx">%s</p></div>' % marked(term['text']))
        return ''.join(out)

    def page_howto(self, n, _):
        steps = ''.join('<div class="num">%d</div><p>%s</p>' % (i + 1, marked(t))
                        for i, t in enumerate(self.data['howToPlay']))
        # Three worked examples under a heading, one per step, after step 3
        # on the same page (owner, 2026-12-10, TODO 295); one example and
        # the cards of three words until then. The numbers of the steps
        # again, so that each example says which step it shows.
        examples = ''
        pictures = self.data.get('examples') or []
        if pictures:
            examples = '<h2 class="examples">%s</h2>%s' % (
                esc(self.lines['examples']),
                ''.join(
                    '<div class="example"><div class="num">%d</div>'
                    '<img src="%s"><p>%s</p></div>' % (
                        i + 1, self.pics.term(rel), marked(self.lines[key]))
                    for i, (rel, key) in enumerate(zip(
                        pictures, ('exampleRead', 'examplePlace', 'example')))))
        body = ('<h1 id="%s">%s</h1><p class="lead">%s</p>'
                '<div class="steps">%s</div>%s'
                % (anchor('howto'), esc(self.lines['howToPlay']),
                   esc(self.lines['story']), steps, examples))
        return self.section(n, 'howto', body)

    def page_stuck(self, n, _):
        # The last tip sends the reader to the app's hint and the website,
        # and names the first page of the solutions (owner, 2026-12-10,
        # TODO 296; from 2026-12-09 it told how to type the case's code,
        # B8), when the wording has that line.
        tips = [esc(self.lines[t]) for t in TIPS]
        last = stuck_line(self.lines)
        if last:
            tips.append(linked(last.replace(
                PAGE_MARK, str(self.at['solutions']))))
        body = '<h1>%s</h1><ul class="tips">%s</ul>' % (
            esc(self.lines['stuck']),
            ''.join('<li>%s</li>' % t for t in tips))
        return self.section(n, 'stuck', body)

    def term_row(self, term):
        """A word on a page of words (owner, 2026-12-09, B3): its picture a
        third of the text width on the left; its title, example and
        explanation on the right."""
        pic = ('<img class="pic" src="%s">' % self.pics.term(term['picture'])
               if term['picture'] else '')
        ex = ('<p class="ex">%s</p>' % marked(term['example'])
              if term['picture'] and term.get('example') else '')
        return ('<div class="term-row" id="%s"><div class="side">%s</div>'
                '<div class="words"><h3>%s</h3>%s<p class="tx">%s</p></div>'
                '</div>' % (anchor('t-' + term['id']), pic, esc(term['title']),
                            ex, marked(term['text'])))

    def page_words(self, n, k):
        head = '<h1%s>%s</h1>' % (
            ' id="%s"' % anchor('words') if k == 0 else '',
            esc(self.lines['wordsTitle']))
        body = '%s<p class="words-note">%s</p><div class="term-rows">%s</div>' % (
            head, esc(self.lines['wordsNote']),
            ''.join(self.term_row(t) for t in self.word_pages[k]))
        return self.section(n, 'words', body)

    # -- chapters

    def page_chapter(self, n, i):
        chapter = self.data['chapters'][i]
        mine = self.of_chapter(i)
        rows = ''.join(
            '<span class="pg">%s</span><span class="sz">%s</span>'
            '<a href="#%s">%s</a><span class="lv">%s</span>' % (
                self.case_pages(c), esc('%d\u00d7%d' % (c['rows'], c['cols'])),
                anchor('case-%s' % c['id']), esc(self.case_head(c)),
                # The level after the case (owner, 2026-12-08 night), the
                # words of its own level line.
                esc(c['tier']))
            for c in mine)
        # A row of the place's drawings (owner, 2026-12-08: the page was
        # mostly empty): the first one-square objects that have one.
        arts = [o['art'] for o in chapter['objects']
                if o['art'] and o['squares'] == [1]][:VIGNETTE]
        vignette = ('<div class="vignette">%s</div>' % ''.join(
            '<img src="%s">' % self.pics.thing(a) for a in arts)
            if arts else '')
        body = ('<div class="kicker">%s</div><h1 id="%s">%s</h1>'
                '<div class="levels">%s</div><div class="cases">%s</div>%s' % (
                    esc(self.text['chapterHeads'][i]),
                    anchor('chapter-%d' % (i + 1)), esc(chapter['name']),
                    esc(' \u00b7 '.join(self.levels(mine))), rows, vignette))
        return self.section(n, 'chapter', body, chapter)

    def page_see(self, n, arg):
        """"What you will see on the grid", on two pages since 2026-12-09
        (owner, TODO 286: "so that the images would appear slightly larger.
        Some of the images have two variants and they appear quite small"):
        the first page the objects one can be on, the second the objects
        that fill their square and the areas. A tile with two drawn variants
        is as wide as two tiles, each variant at the full size (until then
        the two shared one tile's width); the columns of a page follow how
        many drawings it holds (SEE_COLUMNS)."""
        i, part = arg
        chapter = self.data['chapters'][i]
        out = ['<h2>%s</h2>' % esc(self.lines['seeTitle'])]
        on, title, note = ((True, 'canBeOnTitle', 'canBeOnNote'),
                           (False, 'nobodyOnTitle', 'nobodyOnNote'))[part]
        things = [o for o in chapter['objects'] if o['on'] == on]
        if things:
            tiles, units = [], 0
            for thing in things:
                arts = ([thing['art']] + list(thing.get('more') or [])
                        if thing['art'] else [])
                pics = ''.join('<img src="%s">' % self.pics.thing(a)
                               for a in arts)
                units += max(1, len(arts))
                tiles.append(
                    '<div class="tile" style="--n:%d"><div class="arts">%s</div>'
                    '<div class="nm">%s</div>%s</div>' % (
                        max(1, len(arts)), pics,
                        esc(thing.get('said') or thing['name']),
                        '<div class="sq">%s</div>' % esc(thing['squaresNote'])
                        if thing.get('squaresNote') else ''))
            cols = next(c for most, c in SEE_COLUMNS if units <= most)
            out.append('<h3>%s</h3><p class="note">%s</p>'
                       '<div class="tiles" style="--cols:%d">%s</div>' % (
                           esc(self.lines[title]), esc(self.lines[note]),
                           cols, ''.join(tiles)))
        if part == SEE_PAGES - 1 and chapter.get('openings'):
            # The doors and windows of the chapter's cases, each a piece of
            # one of its maps (owner, 2026-12-19: "shown inside the walls,
            # in a small sub section of their own"; among the objects, in
            # the board's fallback drawings, from 2026-12-11 until then).
            out.append('<h3>%s</h3><p class="note">%s</p>'
                       '<div class="openings">%s</div>' % (
                           esc(self.lines['doorsTitle']),
                           esc(self.lines['doorsNote']),
                           ''.join('<div class="opening"><img src="%s">'
                                   '<div class="nm">%s</div></div>' % (
                                       self.pics.term(o['picture']),
                                       esc(o['said']))
                                   for o in chapter['openings'])))
        if part == SEE_PAGES - 1:
            out.append('<h3>%s</h3><p class="areas">%s.</p>'
                       '<p class="note">%s</p>'
                       % (esc(self.lines['areasTitle']),
                          esc(', '.join(chapter['areas'])),
                          esc(self.lines['areasNote'])))
        return self.section(n, 'see', ''.join(out), chapter)

    # -- cases

    def sub_line(self, case):
        return esc('%s \u00b7 %d\u00d7%d \u00b7 %s' % (
            case['tier'], case['rows'], case['cols'], case['cast']))

    def case_top(self, case):
        """The heading line: "Case 12" on the left, its level, size and cast
        centred, its code for the app on the right (owner, 2026-12-09, B8;
        nothing there while book.json has no code). Then a gap, and the
        lightbulb lines: where one may be, in the mode's words (B4), and the
        case's rules, each behind the app's lightbulb (B5), and the
        statements about everyone behind a lightbulb too (owner,
        2026-12-10, TODO 302; in a yellow box under the lines from
        2026-12-07 until then). The gaps
        between the parts are the page's (B7, `page_case1`, `page_cards`):
        this returns the heading and the lines apart."""
        bulb = '<img class="bulb" src="%s">' % self.pics.asset(
            'ui/icon_hint.png')
        lines = []
        for on, lead in ((True, 'canBeOnLead'), (False, 'nobodyOnLead')):
            names = [k.get('said') or k['name'] for k in case['kinds']
                     if k['on'] == on]
            if names:
                lines.append('<p>%s<span><b>%s</b> %s.</span></p>' % (
                    bulb, esc(mode_line(self.lines, lead, self.book)),
                    esc(', '.join(names))))
        for rule in case['rules'] + case['general']:
            lines.append('<p>%s<span>%s</span></p>' % (bulb, self.spans(rule)))
        code = self.code_text(case)
        head = ('<div class="case-head"><h1 id="%s">%s</h1><div class="sub">%s'
                '</div><div class="code" style="font-size:%.2fpt">%s</div>'
                '</div>' % (anchor('case-%s' % case['id']),
                            esc(self.case_head(case)), self.sub_line(case),
                            self.code_pt, esc(code)))
        block = ''
        if lines:
            block = '<div class="head-block"><div class="head-lines">%s</div>' \
                '</div>' % ''.join(lines)
        return head, block

    @staticmethod
    def gapped(*parts):
        """[parts] with an equal gap between each two (owner, 2026-12-09,
        B7: "center the hints vertically"), the empty ones left out."""
        return '<div class="gap"></div>'.join(p for p in parts if p)

    def card(self, person):
        badge = ''
        if person['hasLetter'] and not person['lettered']:
            badge = '<div class="badge"><span>%s</span></div>' % esc(
                person['letter'])
        looks = (' <span class="looks">%s</span>' % esc(person['traitsNote'])
                 if person['traitsNote'] else '')
        says = ''.join('<p>%s</p>' % self.spans(s) for s in person['says'])
        return ('<div class="card%s" style="--c:%s"><div class="face">'
                '<img src="%s">%s</div><div><div class="who">%s%s</div>'
                '<div class="says">%s</div></div></div>' % (
                    ' silent' if person['silent'] else '',
                    person['colour'],
                    self.pics.face(person['face'], card_colour(person)), badge,
                    esc(person['name']), looks, says))

    def cards(self, case):
        return '<div class="cards">%s</div>' % ''.join(
            self.card(p) for p in case['people'])

    def ask(self, case):
        return '<div class="ask"><span>%s</span><span class="dots"></span></div>' \
            % esc(case['ask'])

    def foot(self, case):
        """The rules line at the foot of a page of cards: the rule of one a
        row and column, the words, the solution (owner, 2026-12-08 night:
        at the bottom of every page that carries the cards). The arrows
        between the pages of a spread went the same night."""
        return ('<p class="foot" style="font-size:%.2fpt">%s <a href="#%s">'
                '%s</a>%s <a href="#%s">%s</a>%s</p>' % (
                    self.foot_pt,
                    esc(self.lines['onePerLine']), anchor('words'),
                    esc(self.lines['wordsTitle']),
                    self.page_after(self.at['words']),
                    anchor('sol-%s' % case['id']), esc(self.lines['solution']),
                    self.page_after(self.at['sol-%s' % case['id']])))

    def pencil(self):
        """Over the practice grid, a pencil and no words (owner, 2026-12-19,
        output/scratch/more125/pencil_options.png: "C: PixelLab 2", "Pencil
        alone"; the words "Try ideas here" until then): it reads the same in
        every language."""
        return '<img class="pencil" src="%s" alt="">' % self.pics.book_art(
            'pencil.png')

    def page_case1(self, n, case):
        """Up to 6x6: one page, the cards on top, the grid and the practice
        grid side by side under them, the pencil over the grey one,
        the answer line under both (owner, 2026-12-08). At most 10 mm over
        the cards and 12 mm over the grids; the rest of the room under the
        page's last line (owner, 2026-12-08, after the design review: "a
        wide empty band between cards and grids on Case 1" first, then
        three floating blocks). Since 2026-12-09 (B7) the top part has the
        spread's equal gaps: heading, lightbulb lines, cards and grids one
        gap apart, each gap at most 10 mm; the rest stays at the bottom."""
        rel = case['maps'][0]
        head, block = self.case_top(case)
        grids = ('<div class="grids"><div></div><div class="practice-label">'
                 '%s</div><img src="%s"><img src="%s"></div>' % (
                     self.pencil(), self.pics.map(rel),
                     self.pics.practice(case['plain'][0])))
        body = (self.gapped(head, block, self.cards(case), grids)
                + '<div class="gap-end"></div>' + self.ask(case)
                + self.foot(case))
        return self.section(n, 'case1', body, self.chapter_of(case))

    def page_cards(self, n, case):
        """The left page of a spread (and the first of three pages); at the
        foot the answer line and under it the rules line (owner, 2026-12-08
        night: "The 'Who found the .......' line should be one line above
        the 'At most one .....' at the bottom"). The room the cards leave is
        shared out in three equal gaps (owner, 2026-12-09, B7, the Cats
        book's case 26: "center the hints vertically"): the heading line to
        the lightbulb lines, those to the cards, the cards to the answer
        line. Until then the cards stood under the lines and the room was
        left white below them."""
        head, block = self.case_top(case)
        body = (self.gapped(head, block, self.cards(case))
                + '<div class="gap"></div>' + self.ask(case) + self.foot(case))
        return self.section(n, 'cards', body, self.chapter_of(case))

    def page_stack(self, n, case):
        """The right page of a spread: the grid, then the pencil and
        the practice grid, the same size (owner, 2026-12-08). No head and no
        answer line: the grids take their room (owner, 2026-12-08 night; the
        answer line is on the cards page)."""
        rel = case['maps'][0]
        body = ('<div class="stack two"><img src="%s">'
                '<div class="practice-label">%s</div><img src="%s"></div>' % (
                    self.pics.map(rel), self.pencil(),
                    self.pics.practice(case['plain'][0])))
        return self.section(n, 'stack', body, self.chapter_of(case))

    def page_grid(self, n, case):
        """From 10x10, the second of three pages: the grid alone."""
        body = ('<div class="stack one"><img src="%s"></div>'
                % self.pics.map(case['maps'][0]))
        return self.section(n, 'grid', body, self.chapter_of(case))

    def page_practice(self, n, case):
        """From 10x10, the third of three pages: the practice grid."""
        body = ('<div class="stack labelled"><div class="practice-label">%s'
                '</div><img src="%s"></div>' % (
                    self.pencil(),
                    self.pics.practice(case['plain'][0])))
        return self.section(n, 'practice', body, self.chapter_of(case))

    def page_notes(self, n, i):
        """A ruled page before a spread that would start on a right page
        (owner, 2026-12-07), under the chapter's banner with its place in the
        foot, no subtitle (owner, 2026-12-08, after the design review). The
        four drawings of the place beside the heading went on 2026-12-09
        (owner, B1)."""
        chapter = self.data['chapters'][i]
        # More lines than the page holds: the stylesheet clips them at the
        # foot of the ruled room (--rule-gap apart).
        lines = int(self.text_h // 8)
        body = '<h1>%s</h1><div class="ruled">%s</div>' % (
            esc(self.lines['notes']), '<div></div>' * lines)
        return self.section(n, 'notes', body, chapter)

    def page_sols(self, n, k):
        cells = []
        for case in self.cases[k:k + SOLUTIONS_PER_PAGE]:
            # "Case 48 · page 98 · App code 482-913" over the grid, centred,
            # the first two a link back to the case (owner, 2026-12-10,
            # TODO 297: "Case # page # and App Code nnn-nnn" on top, the
            # code under the grid gone). From 2026-12-09 (TODO 278) the
            # bare code stood under the grid; before that night "Case 48"
            # on the left and "page 98" on the right (2026-12-08).
            to = anchor('case-%s' % case['id'])
            code = ('<span class="dot">·</span><span class="code">%s</span>'
                    % esc(self.code_words.replace('{code}', case['code']))
                    if case.get('code') and self.code_words else '')
            cells.append(
                '<div class="sol" id="%s"><div class="h"><a href="#%s">%s</a>'
                '<span class="dot">·</span><a class="pg" href="#%s">%s</a>'
                '%s</div>'
                '<figure><div class="sq"><img src="%s"></div></figure></div>' % (
                    anchor('sol-%s' % case['id']), to,
                    esc(self.case_head(case)), to,
                    self.page_ref(self.at['case-%s' % case['id']]), code,
                    self.pics.solved(case['solved'][0])))
        head = '<h1%s>%s</h1>' % (
            ' id="%s"' % anchor('solutions') if k == 0 else '',
            esc(self.lines['solutions']))
        return self.section(n, 'sols', head + '<div class="sols" style="'
                            '--scols:%d;--srows:%d">%s</div>' % (
                                SOLUTION_COLUMNS,
                                -(-SOLUTIONS_PER_PAGE // SOLUTION_COLUMNS),
                                ''.join(cells)))

    # -- the document

    def coded(self, n):
        """The cases whose app code page [n] prints, as (number, id) in
        reading order: a case's heading line, or its solution (TODO 270 (b),
        checked against the code list since 2026-12-11)."""
        kind, arg = self.pages[n - 1]
        mine = ([arg] if kind in ('case1', 'cards') else
                self.cases[arg:arg + SOLUTIONS_PER_PAGE] if kind == 'sols'
                else [])
        return [(self.number[c['id']], c['id']) for c in mine]

    def page(self, n):
        kind, arg = self.pages[n - 1]
        return getattr(self, 'page_' + kind)(n, arg)

    def geometry(self, width=None, height=None):
        m = self.margins
        w, h = width or self.page_w, height or self.page_h
        return (':root{--pw:%.2fmm;--ph:%.2fmm;--mt:%.2fmm;--mb:%.2fmm;'
                '--mi:%.2fmm;--mo:%.2fmm;--banner-top:%.2fmm}'
                '@page{size:%.2fmm %.2fmm;margin:0}'
                % (w, h, m['top'], m['bottom'], m['inside'], m['outside'],
                   BANNER_TOP, w, h))

    def document(self, pages, measure=False, style=None):
        script = ('<script src="%s"></script>' % url(
            os.path.join(TOOL, 'book_fit.js'))) if measure else ''
        return ('<!doctype html><html lang="%s"><head><meta charset="utf-8">'
                '<title>%s</title><link rel="stylesheet" href="%s">'
                '<style>%s</style></head><body data-book="%s"%s>%s%s'
                '</body></html>' % (
                    esc(self.lang), html.escape(printable('%s: %s' % (
                        self.name(), self.lines['sub']))),
                    url(os.path.join(TOOL, 'book_style.css')),
                    style or self.geometry(), self.book,
                    ' class="measure"' if measure else '', ''.join(pages),
                    script))

    def grids_of(self, n):
        """The grids a page shows to solve on, as (columns, map): two on a
        one-page case and on the right page of a spread, one on each of the
        last two pages of a three-page case."""
        kind, case = self.pages[n - 1]
        count = {'case1': 2, 'stack': 2, 'grid': 1, 'practice': 1}.get(kind, 0)
        if not count:
            return []
        return [(case['cols'], case['maps'][0])] * count


# ------------------------------------------------------------------- chrome

def chrome(source, *args):
    """Runs headless Chrome on [source] with a profile of its own beside
    it, so that books made side by side do not share one.

    Chrome's own scratch goes beside the profile too, and is removed after
    the run (owner, 2026-12-09, TODO 293). Until then every run left a
    `scoped_dir<pid>_*` folder with a CRX_INSTALL tree and an 8.5 MB `.tmp`
    download in %TEMP%: the component updater fires on every fresh profile
    and the process ends before it tidies up; two days of builds left 3562
    folders and 7727 files, 57 GB. The updater, extensions and the other
    background networking are switched off as well, so there is nothing to
    download in the first place."""
    beside = os.path.dirname(source)
    profile = os.path.join(beside, 'chrome')
    scratch = os.path.join(beside, 'chrome_tmp')
    os.makedirs(scratch, exist_ok=True)
    env = dict(os.environ, TEMP=scratch, TMP=scratch, TMPDIR=scratch)
    command = [CHROME, '--headless=new', '--disable-gpu', '--no-first-run',
               '--no-default-browser-check', '--allow-file-access-from-files',
               '--hide-scrollbars', '--disable-component-update',
               '--disable-extensions', '--disable-background-networking',
               '--disable-sync', '--disable-default-apps', '--no-pings',
               '--user-data-dir=' + profile
               ] + list(args) + [url(source)]
    try:
        done = subprocess.run(command, capture_output=True, timeout=600,
                              env=env)
    finally:
        shutil.rmtree(scratch, ignore_errors=True)
    if done.returncode:
        sys.exit('chrome failed: %s' % done.stderr.decode('utf-8', 'replace'))
    return done.stdout.decode('utf-8', 'replace')


def print_pdf(source, pdf):
    chrome(source, '--no-pdf-header-footer',
           '--virtual-time-budget=30000', '--print-to-pdf=' + pdf)


def fit_report(book, numbers, work):
    """Lays pages [numbers] of [book] out in Chrome without their pictures
    and returns tool/book_fit.js's report: for each page its id, the type
    size that fits (`fit`) and whether it does not fit even at its smallest
    (`over`). A page is fitted on its own, so a part of the book measures
    as the whole does."""
    book.pics.measure = True
    pages = [book.page(n) for n in numbers]
    book.pics.measure = False
    source = os.path.join(work, 'measure.html')
    with open(source, 'w', encoding='utf-8') as f:
        f.write(book.document(pages, measure=True))
    dom = chrome(source, '--virtual-time-budget=20000', '--dump-dom')
    found = re.search(r'<pre id="fit-report">(.*?)</pre>', dom, re.S)
    if not found:
        sys.exit('the measuring pass wrote no report')
    return json.loads(html.unescape(found.group(1)))


def built_languages(name):
    """The languages whose book [name] has its words and pictures under
    output/book (`<lang>/<name>/book.json`), in order of their codes."""
    return [d for d in sorted(os.listdir(SRC))
            if os.path.isfile(os.path.join(SRC, d, name, 'book.json'))]


def union_spreads(name, work):
    """The one-page cases of book [name] that are spreads in EVERY language:
    those whose cards do not fit one page in any edition of any language
    built (owner, 2026-12-09: "Volume 1 · Case 48" has to be the same case in
    every language and in the app, so the page order, which follows the
    spreads, is one for all; until then each language decided its own and
    numbered its cases differently). Measured on the one-page case pages
    alone, one Chrome pass per language and edition. Returns the languages
    taken in and the ids."""
    langs = built_languages(name)
    spreads = set()
    for lang in langs:
        for target in TARGETS:
            for size in TARGETS[target]['sizes']:
                book = Book(lang, name, target, size)
                numbers = [n for n, (kind, _) in enumerate(book.pages, 1)
                           if kind == 'case1']
                if not numbers:
                    continue
                here = os.path.join(work, 'union_%s_%s_%s' % (
                    file_code(lang), target, size))
                os.makedirs(here, exist_ok=True)
                for r in fit_report(book, numbers, here):
                    if r['over']:
                        spreads.add(book.pages[int(r['id'][1:]) - 1][1]['id'])
    return {'langs': langs, 'spreads': sorted(spreads)}


def order_path(name):
    return os.path.join(SRC, 'order', name + '.txt')


def page_order(name, union):
    """The cases of book [name] in page order, from the union's spreads
    alone: the same list for every language, edition and run (the words a
    page and the codes play no part in it). The first language built reads
    the plan; any would give the same order."""
    book = Book(union['langs'][0], name, 'kdp', 'a4',
                {'spreads': union['spreads']})
    return [c['id'] for c in book.cases]


def write_order(name, union):
    """The page order of [name]'s cases, one generator id a line, into
    output/book/order/<name>.txt, for tool/number_book.dart to number the
    cases as the books do (owner, 2026-12-09: "Volume 1 · Case 48"
    is the same case in every language and in the app). The header names
    the languages whose spreads the order was made from."""
    path = order_path(name)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, 'w', encoding='utf-8', newline='\n') as f:
        f.write('# page order, union of 6x6 spreads over: %s\n' % ','.join(
            union['langs']))
        for case_id in page_order(name, union):
            f.write(case_id + '\n')
    return path


def read_order(name):
    """The ids of output/book/order/<name>.txt, or [] while there is none."""
    path = order_path(name)
    if not os.path.exists(path):
        return []
    with open(path, encoding='utf-8') as f:
        return [line.strip() for line in f
                if line.strip() and not line.startswith('#')]


def order_only(books):
    """`--order-only`: the shared page order of each of [books] from every
    language's book.json present, written to output/book/order/, nothing
    laid out and no code needed (owner, 2026-12-09: the cases are numbered
    in page order before the PDFs print the codes, so the build runs cases,
    pictures and words, this, the numbering, then the PDFs)."""
    work = os.path.join(ROOT, 'output', 'book_proof', '_work', 'order')
    ok = True
    for name in books:
        if not built_languages(name):
            print('no <lang>/%s/book.json under %s' % (name, SRC))
            ok = False
            continue
        union = union_spreads(name, os.path.join(work, name))
        path = write_order(name, union)
        print('%s: %d cases in page order; 6x6 spreads in every language: '
              '%s; from %s' % (
                  os.path.relpath(path, ROOT), len(read_order(name)),
                  ', '.join(union['spreads']) or 'none',
                  ', '.join(union['langs'])), flush=True)
    shutil.rmtree(work, ignore_errors=True)
    return ok


def measure(book, work):
    """Lays the whole book out in Chrome without its pictures and keeps
    each page's fitted size. A one-page 6x6 case that does not fit becomes
    a spread, a page of words that does not fit takes fewer words; the book
    is planned and measured again until nothing changes. Returns the pages
    that still do not fit."""
    over = []
    for _ in range(5):
        report = fit_report(book, range(1, len(book.pages) + 1), work)
        book.fits = {r['id']: r['fit'] for r in report}
        over = [int(r['id'][1:]) for r in report if r['over']]
        changed = False
        kinds = {book.pages[n - 1][0] for n in over}
        for n in over:
            kind, arg = book.pages[n - 1]
            if kind == 'case1':
                book.spreads.add(arg['id'])
                changed = True
        # One step fewer words a page per round, however many ran over.
        if 'words' in kinds and book.words_per != WORDS_PER_PAGE[-1]:
            book.words_per = WORDS_PER_PAGE[
                WORDS_PER_PAGE.index(book.words_per) + 1]
            changed = True
        if not changed:
            break
        book.plan()
        book.fits = {}
    # One size of cards for each kind of case page: the smallest any page
    # of the kind needs (owner, 2026-12-08).
    tokens = css_tokens()
    book.card_pt = {}
    for kind, token in CARD_TOKENS.items():
        ids = ['p%d' % n for n, (k, _) in enumerate(book.pages, 1) if k == kind]
        if not ids:
            continue
        least = min(book.fits[i] for i in ids)
        for i in ids:
            book.fits[i] = least
        book.card_pt[kind] = least * float(tokens[token].rstrip('pt'))
    return [(n, book.pages[n - 1][0]) for n in over]


# -------------------------------------------------------------------- proof

def words_in(case):
    return sum(len(p['t']) for person in case['people'] for s in person['says']
               for p in s) + sum(len(p['t']) for g in case['general'] for p in g)


def proof_pages(book, extra=()):
    """The key pages for the owner (phase 1): the front matter, the first
    page of words, the first chapter's three pages, a 4x4 and a 5x5 case,
    the 6x6 case with the most words, the first one-page case moved before a
    spread, the first Notes page if any, an 8x8 spread, the 9x9 spread with
    the most words and the page of solutions that holds it."""
    kinds = [k for k, _ in book.pages]
    first = {}
    for n, (kind, arg) in enumerate(book.pages, 1):
        first.setdefault(kind, n)
    chosen = {first['title'], first['copyright'], first['contents'],
              first['howto'], first['stuck'], first['words'], first['chapter'],
              # The last page of words too (2026-12-09): the books' own
              # pictures of three words are on it.
              first['words'] + len(book.word_pages) - 1}
    chosen.update(first['chapter'] + 1 + k for k in range(SEE_PAGES))
    if 'notes' in kinds:
        chosen.add(first['notes'])

    def case_page(pick):
        for n, (kind, arg) in enumerate(book.pages, 1):
            if kind in ('case1', 'cards') and arg['id'] == pick['id']:
                return n

    def side(case):
        return max(case['rows'], case['cols'])

    picks = []
    for size in (4, 5):
        small = [c for c in book.cases if side(c) == size
                 and book.layout(c) == 'one']
        if small:
            picks.append(small[0])
    six = [c for c in book.cases if side(c) == 6
           and book.layout(c) == 'one']
    if six:
        picks.append(max(six, key=words_in))
    moved = [c for c in book.cases if c['id'] in book.spreads]
    if moved:
        picks.append(moved[0])
    # The first one-page case printed before a spread in place of a Notes
    # page (2026-12-09, TODO 279), and the page before it.
    forward = [c for c in book.cases if c['id'] in book.moved
               and book.layout(c) == 'one']
    if forward:
        picks.append(forward[0])
        chosen.add(case_page(forward[0]) - 1)
    eight = [c for c in book.cases if side(c) == 8]
    if eight:
        picks.append(max(eight, key=lambda c: (len(c['general']), words_in(c))))
    nine = [c for c in book.cases if side(c) == 9]
    if nine:
        picks.append(max(nine, key=words_in))
    # Cases asked for by number (--case), before the last pick, whose
    # page of solutions the proof shows.
    for number in extra:
        if 1 <= number <= len(book.cases):
            picks.insert(max(0, len(picks) - 1), book.cases[number - 1])
    for case in picks:
        n = case_page(case)
        chosen.add(n)
        if book.layout(case) != 'one':
            chosen.update((n + 1,) if book.layout(case) == 'spread'
                          else (n + 1, n + 2))
    if picks:
        chosen.add(book.at['sol-%s' % picks[-1]['id']])
    return sorted(chosen), picks


def promo(book, shots, work, out_pdf, out_jpg):
    """One promo square for the shop (proof): the spread of the 8x8 case,
    under the books' own line for it."""
    import fitz
    style = book.geometry(PROMO_SIDE, PROMO_SIDE)
    body = ('<section class="promo"><div class="frame"></div><h1>%s</h1>'
            '<div class="shots">%s</div><div class="tag">%s</div></section>' % (
                esc(book.lines['promoSpread']),
                ''.join('<img src="%s">' % url(s) for s in shots),
                esc(book.lines['promoSpreadSub'])))
    source = os.path.join(work, 'promo.html')
    with open(source, 'w', encoding='utf-8') as f:
        f.write(book.document([body], style=style))
    print_pdf(source, out_pdf)
    doc = fitz.open(out_pdf)
    zoom = 2000 / doc[0].rect.width
    doc[0].get_pixmap(matrix=fitz.Matrix(zoom, zoom)).pil_save(
        out_jpg, quality=90)
    doc.close()


def bookmarks(book, chosen, pdf):
    """The PDF's bookmarks: the main parts, each chapter and under it its
    cases (owner, 2026-12-08, after the design review: a tablet reader
    finds the other half of a spread and the next chapter by them)."""
    import fitz
    at = {n: i + 1 for i, n in enumerate(chosen)}
    marks = [(1, book.lines['contents'], book.at['contents']),
             (1, book.lines['howToPlay'], book.at['howto']),
             (1, book.lines['stuck'], book.at['stuck']),
             (1, book.lines['wordsTitle'], book.at['words'])]
    for i, chapter in enumerate(book.data['chapters']):
        mine = book.of_chapter(i)
        if not mine:
            continue
        # The place's name alone, as in the contents (owner, 2026-12-09;
        # "1. Home" until then).
        marks.append((1, chapter['name'], book.at['chapter-%d' % (i + 1)]))
        marks += [(2, book.case_head(c), book.at['case-%s' % c['id']])
                  for c in mine]
    marks.append((1, book.lines['solutions'], book.at['solutions']))
    toc, level = [], 0
    for depth, title, n in marks:
        if n in at and depth <= level + 1:
            toc.append([depth, printable(title), at[n]])
            level = depth
    doc = fitz.open(pdf)
    doc.set_toc(toc)
    doc.saveIncr()
    doc.close()


def print_book(book, chosen, pdf, work):
    """Prints pages [chosen] of [book] to [pdf] and checks it. Returns the
    problems, the notes of the check and the pages as the check saw them."""
    source = os.path.join(work, 'book.html')
    with open(source, 'w', encoding='utf-8') as f:
        f.write(book.document([book.page(n) for n in chosen]))
    print_pdf(source, pdf)
    bookmarks(book, chosen, pdf)
    pages = [{'n': n, 'kind': book.pages[n - 1][0],
              'grids': [(cols, grid_fraction(os.path.join(SRC, rel)))
                        for cols, rel in book.grids_of(n)],
              'cases': book.coded(n)}
             for n in chosen]
    geometry = {'w': book.page_w, 'h': book.page_h, 'margins': book.margins,
                'mirror': TARGETS[book.target]['mirror'],
                'grid_px': (TARGETS[book.target]['px']['map'],
                            TARGETS[book.target]['px']['practice']),
                'banner_top': BANNER_TOP}
    problems, notes = check_pdf(pdf, pages, geometry, MIN_SQUARE)
    # Every code printed is the code list's for its case (owner,
    # 2026-12-11, TODO 270 (b): "check it against the code list").
    edition, listed = code_list(CODE_LIST, int(
        book.data['words'].get('volumeNumber', 1)))
    more, said = check_codes(pdf, pages, listed, edition)
    return problems + more, said + notes, pages


def summary(book, over):
    """What a run says of a book beside the check: its pages, the sizes of
    its cards and the cases that became spreads."""
    spreads = sorted(book.number[i] for i in book.spreads)
    lines = ['%d pages; words a page: %d; app code %.1f pt%s; cards %s; '
             '6x6 cases moved to a spread (in every language): %s' % (
                 len(book.pages), book.words_per, book.code_pt,
                 '' if book.code_words and book.cases[0].get('code')
                 else ' (room kept, no code yet)',
                 ', '.join('%s %.1f pt' % (
                     {'case1': 'one-page', 'cards': 'spreads'}[k], v)
                     for k, v in sorted(book.card_pt.items())),
                 ', '.join(map(str, spreads)) or 'none')]
    # The cases printed out of the generator's order to fill the gap
    # before a spread, by their new numbers, and the gaps no one-page case
    # was left to fill, where a Notes page stays (2026-12-09, TODO 279).
    moved = sorted(book.number[i] for i in book.moved)
    gaps = sorted(book.number[i] for i in book.gaps)
    lines.append('cases out of the generator\'s order (page order): %s; '
                 'Notes pages: %d%s' % (
                     ', '.join(map(str, moved)) or 'none', len(gaps),
                     ' (before case %s)' % ', '.join(map(str, gaps))
                     if gaps else ''))
    problems = ['page %d (%s) does not fit at the smallest type' % o
                for o in over]
    return lines, problems


def shared_layout(lang, name, work, union=None):
    """What every edition of a book shares, so that all have the same pages
    and page numbers (owner, 2026-12-08, on the pages of words): the 6x6
    cases that are spreads (those whose cards do not fit one page in any
    target and size; the first whole batch had Letter books two to eight
    pages longer, their 6x6 cases moved where A4 kept them on one), the
    words a page (the fewest any edition holds; until 2026-12-10 also
    whether the rules page showed its three pictures of words, which went
    with TODO 295). The spreads start from [union],
    those of every language built (`union_spreads`), so that every language
    prints the cases in one order (owner, 2026-12-09); a language measures
    nothing more than the union, which was measured on the same pages."""
    union = union or union_spreads(name, work)
    spreads, per = set(union['spreads']), WORDS_PER_PAGE[0]
    for target in TARGETS:
        for size in TARGETS[target]['sizes']:
            edition = Book(lang, name, target, size, {'spreads': spreads})
            here = os.path.join(work, 'shared_%s_%s' % (target, size))
            os.makedirs(here, exist_ok=True)
            measure(edition, here)
            spreads |= edition.spreads
            per = min(per, edition.words_per)
    return {'spreads': sorted(spreads), 'words_per': per, 'union': union}


def proof(lang, book_name, target, size, extra=()):
    started = time.time()
    name = '%s_%s_%s_%s' % (file_code(lang), book_name, target, size)
    work = os.path.join(OUT, '_work', name)
    os.makedirs(work, exist_ok=True)
    shared = shared_layout(lang, book_name, work)
    book = Book(lang, book_name, target, size, shared)
    over = measure(book, work)
    write_order(book_name, shared['union'])
    measured = time.time() - started
    chosen, picks = proof_pages(book, extra)
    pdf = os.path.join(OUT, name + '.pdf')
    problems, notes, pages = print_book(book, chosen, pdf, work)
    lines, more = summary(book, over)
    problems += more
    folder = os.path.join(OUT, name)
    sheet = os.path.join(OUT, name + '_sheet.png')
    shots = contact_sheet(pdf, pages, folder, sheet)
    spread = [p for p in picks if max(p['rows'], p['cols']) == 8]
    if spread:
        n = book.at['case-%s' % spread[0]['id']]
        promo(book, [shots[chosen.index(n)], shots[chosen.index(n + 1)]],
              work, os.path.join(OUT, name + '_promo.pdf'),
              os.path.join(OUT, name + '_promo.jpg'))
    # The paperback's cover, from the whole book's page count (TODO 307).
    if target == 'kdp':
        from book_cover import make_cover, settings_text
        cover_pdf = os.path.join(OUT, name + '_cover.pdf')
        g, more = make_cover(book, len(book.pages), work, cover_pdf,
                             os.path.join(OUT, name + '_cover_guide.png'),
                             size)
        problems += more
        with open(os.path.join(OUT, name + '_kdp_settings.txt'), 'w',
                  encoding='utf-8') as f:
            f.write(settings_text(book, g, cover_pdf, pdf))
        lines.append('cover: %.2f x %.2f mm, spine %.2f mm for %d pages, '
                     '%.1f MB; %s' % (g['width'], g['height'], g['spine'],
                                      g['pages_kdp'], g['mb'], cover_pdf))
    print('%s: %d in the proof (%s); measured in %.1f s, all in %.1f s' % (
        name, len(chosen), ', '.join(map(str, chosen)), measured,
        time.time() - started))
    for line in lines + notes:
        print('  ' + line)
    for line in problems:
        print('  PROBLEM: ' + line)
    print('  %s\n  %s' % (pdf, sheet))
    return not problems


def undrawn(book):
    """The objects of a book that have no drawing, and the cases whose map
    shows one: a book is not for sale while there is one."""
    names, cases = set(), []
    for case in book.cases:
        chapter = book.data['chapters'][case['chapter'] - 1]
        art = {o['name']: o['art'] for o in chapter['objects']}
        missing = [k['name'] for k in case['kinds'] if not art.get(k['name'])]
        if missing:
            names.update(missing)
            cases.append(case['id'])
    return sorted(names), cases


def volume_of(lang, name):
    """The volume number of book [name] (owner, 2026-12-08 night: Detective
    1, Cats 2, Christmas 3), as book.json gives it; 1 while it does not."""
    with open(os.path.join(SRC, lang, name, 'book.json'),
              encoding='utf-8') as f:
        return int(json.load(f)['words'].get('volumeNumber', 1))


def make_one(lang, name, target, size, out, shared=None, keep=False):
    """One whole book into the batch [out]: out/<lang>/<target>_pdf/
    <book>_<code>_vol<N>_<size>.pdf (owner, 2026-12-08), checked; the promo
    squares from the Etsy Letter PDF. Returns (lines to print, failed)."""
    started = time.time()
    code = file_code(lang)
    base = '%s_%s_vol%d' % (name, code, volume_of(lang, name))
    work = os.path.join(out, '_work', '%s_%s_%s_%s' % (code, name, target,
                                                       size))
    home = os.path.join(out, lang)
    os.makedirs(work, exist_ok=True)
    os.makedirs(os.path.join(home, target + '_pdf'), exist_ok=True)
    book = Book(lang, name, target, size, shared)
    over = measure(book, work)
    pdf = os.path.join(home, target + '_pdf', '%s_%s.pdf' % (base, size))
    problems, notes, _ = print_book(
        book, list(range(1, len(book.pages) + 1)), pdf, work)
    lines, more = summary(book, over)
    problems += more
    # Every language prints the cases in the one page order of
    # output/book/order/<book>.txt (owner, 2026-12-09), and a book for sale
    # prints every case's code: a case without one is not the app's case.
    order = read_order(name)
    if order and [c['id'] for c in book.cases] != order:
        problems.append('the cases are not in the page order of %s' % (
            os.path.relpath(order_path(name), ROOT)))
    without = [book.number[c['id']] for c in book.cases if not c.get('code')]
    if without:
        problems.append('%d cases without a code (stale or not numbered): '
                        '%s' % (len(without), ', '.join(map(str, without))))
    mb = os.path.getsize(pdf) / 1e6
    if target == 'etsy' and mb >= ETSY_LIMIT_MB:
        problems.append('%.1f MB, over Etsy\'s %d MB a file' % (
            mb, ETSY_LIMIT_MB))
    # The paperback's cover and KDP's settings sheet beside it (owner,
    # 2026-12-10, TODO 307 and 308: "generated together with the books").
    if target == 'kdp':
        from book_cover import make_cover, settings_text
        folder = os.path.join(home, 'kdp_cover')
        cover_pdf = os.path.join(folder, '%s_%s_cover.pdf' % (base, size))
        g, more = make_cover(
            book, len(book.pages), work, cover_pdf,
            os.path.join(folder, '%s_%s_cover_guide.png' % (base, size)),
            size)
        problems += more
        with open(os.path.join(folder, '%s_%s_kdp_settings.txt' % (base, size)),
                  'w', encoding='utf-8') as f:
            f.write(settings_text(book, g, cover_pdf, pdf))
        lines.append('cover: %.2f x %.2f mm, spine %.2f mm for %d pages, '
                     '%.1f MB' % (g['width'], g['height'], g['spine'],
                                  g['pages_kdp'], g['mb']))
    if target == 'etsy' and size == TARGETS['etsy']['sizes'][-1]:
        from book_promo import promo as promo_squares
        folder = os.path.join(home, 'etsy_promo_pdf')
        n = promo_squares(book, pdf, os.path.join(folder, base + '_promo.pdf'),
                          os.path.join(folder, 'images'))
        lines.append('promo: %d square pages' % n)
    names, cases = undrawn(book)
    if cases:
        lines.append('%d grids show an object without a drawing: %s' % (
            len(cases), ', '.join(names)))
    head = '%s %s %s %s: %.1f MB in %.0f s' % (
        lang, name, target, size, mb, time.time() - started)
    text = [head] + ['  ' + l for l in lines + notes[:3]] + [
        '  PROBLEM: ' + p for p in problems[:8]] + (
        ['  ... and %d more problems' % (len(problems) - 8)]
        if len(problems) > 8 else [])
    # This book's work files go as soon as its PDF is checked, not at the
    # end of the batch (owner, 2026-12-09, TODO 293: a batch's _work grew to
    # 6 GB and the drive ran out); kept with --keep or when something is
    # wrong, so it can be looked at.
    if not keep and not problems:
        shutil.rmtree(work, ignore_errors=True)
    return '\n'.join(text), bool(problems), len(book.pages)


# Etsy's largest file, in megabytes.
ETSY_LIMIT_MB = 20


def batch(args):
    """Every book of the languages asked for, in every target and size, side
    by side in [args.jobs] processes, into output/<yyyymmdd_hhmmss>/. After a
    whole run that went well, _work and every older batch are deleted (owner,
    2026-12-08: "keep only the latest generated batch")."""
    import datetime
    from concurrent.futures import ProcessPoolExecutor
    from book_files import folder_size, languages, tidy
    started = time.time()
    langs = languages(args.lang, SRC)
    books = args.books.split(',')
    # Absolute: Chrome opens the work files by file:// URL (2026-12-09: a
    # relative --into made every Chrome run fail without a word).
    out = os.path.abspath(args.into or os.path.join(
        ROOT, 'output', datetime.datetime.now().strftime('%Y%m%d_%H%M%S')))
    os.makedirs(out, exist_ok=True)
    units = [(lang, name, target, size) for lang in langs for name in books
             for target in args.targets.split(',')
             for size in sizes_of(target, args.sizes)]
    print('%d books into %s, %d at a time' % (len(units), out, args.jobs),
          flush=True)
    failed = False
    with ProcessPoolExecutor(max_workers=args.jobs) as pool:
        # First the one-page cases that are spreads in every language built
        # (one case order for all, owner 2026-12-09), then what every
        # edition of a language's book shares.
        unions = {name: pool.submit(union_spreads, name, os.path.join(
            out, '_work', 'union_' + name)) for name in books}
        unions = {name: run.result() for name, run in unions.items()}
        pairs = sorted({(lang, name) for lang, name, _, _ in units})
        shared = {}
        for pair, run in [(pair, pool.submit(
                shared_layout, *pair, os.path.join(
                    out, '_work', 'shared_%s_%s' % pair), unions[pair[1]]))
                for pair in pairs]:
            shared[pair] = run.result()
        for name in books:
            path = write_order(name, unions[name])
            print('%s: the page order of %s, from the spreads of %s' % (
                os.path.relpath(path, ROOT), name,
                ', '.join(unions[name]['langs'])), flush=True)
        runs = [pool.submit(make_one, *unit, out, shared[unit[:2]], args.keep)
                for unit in units]
        counts = {}
        for unit, run in zip(units, runs):
            text, bad, pages = run.result()
            print(text, flush=True)
            failed = failed or bad
            counts.setdefault(unit[:2], set()).add(pages)
    for pair, pages in sorted(counts.items()):
        if len(pages) > 1:
            print('PROBLEM: %s %s has editions of %s pages' % (
                pair + (sorted(pages),)), flush=True)
            failed = True
    for lang in langs:
        print('%s: %.0f MB' % (lang, folder_size(os.path.join(out, lang)) / 1e6))
    whole = (not args.lang and set(books) == set(BOOKS)
             and set(args.targets.split(',')) == set(TARGETS)
             and (args.sizes is None
                  or set(args.sizes.split(',')) == set(SIZES)))
    if failed:
        print('FAILED: nothing deleted')
    elif args.keep:
        print('kept _work and the older batches (--keep)')
    elif whole:
        tidy(out)
    else:
        shutil.rmtree(os.path.join(out, '_work'), ignore_errors=True)
    print('all in %.1f min' % ((time.time() - started) / 60))
    return failed


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n\n')[0])
    parser.add_argument('--proof', action='store_true',
                        help='the key pages only, into output/book_proof/')
    parser.add_argument('--lang', default='',
                        help='languages, as "ro,en-US"; every language '
                             'output/book holds when left out (en-US for '
                             'a proof)')
    parser.add_argument('--books', '--book', default=','.join(BOOKS))
    parser.add_argument('--targets', '--target', default='kdp,etsy')
    parser.add_argument('--sizes', '--size', default=None,
                        help='page sizes, as "a4,letter"; each target\'s own '
                             'when left out (KDP A4, Etsy A4 and Letter); '
                             'named, a target\'s extra sizes are made too '
                             '(KDP Letter, TODO 202)')
    parser.add_argument('--jobs', type=int, default=4,
                        help='books made side by side')
    parser.add_argument('--into', default=None,
                        help='the batch folder (a new time stamp if left out)')
    parser.add_argument('--case', default='',
                        help='a proof: case numbers to show too, as "26,40"')
    parser.add_argument('--keep', action='store_true',
                        help='keep _work and the older batches')
    parser.add_argument('--order-only', action='store_true',
                        help='write the shared page order of each book '
                             '(output/book/order/<book>.txt) from every '
                             'language built, lay out nothing, and stop')
    args = parser.parse_args()
    if args.order_only:
        sys.exit(0 if order_only(args.books.split(',')) else 1)
    if not args.proof:
        sys.exit(1 if batch(args) else 0)
    ok = True
    for lang in (args.lang or 'en-US').split(','):
        for book in args.books.split(','):
            for target in args.targets.split(','):
                for size in sizes_of(target, args.sizes):
                    ok = proof(lang, book, target, size, [
                        int(c) for c in args.case.split(',') if c]) and ok
    sys.exit(0 if ok else 1)


if __name__ == '__main__':
    main()
