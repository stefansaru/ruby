"""The checks of a printed book's PDF against the plan its layout made
(docs/features/Books.md, "How it is made"): every case, chapter and Notes
page where the plan put it, the case that ran over, and how far a practice
grid sits off the middle of its room. With the small helpers the plan and
the checks share. Split from tool/make_book.py on 2026-12-08, when the books
in every language took it past the 2000 lines a Python tool may have
(test/architecture_test.dart).
"""

import re


def has_case_head(text, head):
    """Whether [text] holds the head of a case, "Case 1", and not of case
    10."""
    return re.search(r'(?<!\w)%s(?!\d)' % re.escape(head),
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
        head = book.case_head(n)
        at = book.at[case['id']]
        first = page(at)
        if not (has_case_head(first, head)
                and flat(book.subline(case)) in first):
            wrong.append('%s not on page %d' % (head, at))
            continue
        if flat(book.lines['practice']) not in first:
            wrong.append('%s: no practice grid on page %d' % (head, at))
        if one_page(case):
            if flat(case['ask']) not in first:
                wrong.append('%s: its grid is not on page %d' % (head, at))
            continue
        if at % 2 == 1:
            wrong.append('%s opens on the right page %d' % (head, at))
        facing = page(at + 1)
        if not has_case_head(facing, head) or flat(case['ask']) not in facing:
            wrong.append('%s: its grid is not on page %d' % (head, at + 1))
        off = practice_offset(doc[at - 1], book)
        if off is not None:
            offsets.append((off[0], head, case['id'], off[1]))
    for at in book.fillers:
        if flat(book.lines['notes']) not in page(at):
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
            row = flat('%s %s %s' % (book.page_words(book.at[case['id']]),
                                     size_of(case), book.case_head(n)))
            if not re.search(re.escape(row) + r'(?!\d)', listing):
                wrong.append('chapter page %d: no "%s"' % (at, row))
    for text, anchor in ((book.lines['howToPlay'], 'howto'),
                         (book.lines['solutions'], 'solutions')):
        if anchor in book.at and flat('%d %s' % (book.at[anchor], text)) \
                not in contents:
            wrong.append('contents: no "%d %s"' % (book.at[anchor], text))
    return len(doc), wrong, offsets


def ran_over(pdf, book):
    """The case whose cards ran over in [pdf], as a list of its id: walking
    the chapters and cases in page order, the first that is not where the
    plan put it tells which part before it ran over. A case on its page
    whose grid is not where planned ran over itself; a chapter or a case
    off its page means the part before it did, the case before it if there
    is one; empty when it was a front page (the rules, the words)."""
    import fitz
    doc = fitz.open(pdf)
    texts = [flat(page.get_text()) for page in doc]

    def page(at):
        return texts[at - 1] if 0 < at <= len(texts) else ''

    parts = []
    for i, chapter in enumerate(book.data['chapters']):
        if book.of_chapter(i):
            parts.append((book.at['chapter_%d' % (i + 1)], 0, i))
    for case in book.cases:
        parts.append((book.at[case['id']], 1, case))
    before = None
    for at, kind, part in sorted(parts, key=lambda x: (x[0], x[1])):
        if kind == 0:
            if flat(book.text['chapterHeads'][part]) not in page(at):
                return [before['id']] if before else []
            continue
        case = part
        head = book.case_head(book.number[case['id']])
        # The head and the line under it: a chapter's list names the case
        # too, but not its level and cast.
        if not (has_case_head(page(at), head)
                and flat(book.subline(case)) in page(at)):
            return [before['id']] if before else []
        grid = page(at) if one_page(case) else page(at + 1)
        if flat(case['ask']) not in grid:
            return [case['id']]
        before = case
    return []


# A practice grid under the cards more than this far off the middle of its
# room (inches) after the second layout fails the run.
CENTRE_LIMIT = 0.15


def practice_offset(pg, book):
    """How far the practice grid under the cards of a case's left page
    sits below the middle of the room between the cards and the foot of
    the text area, and where the cards end below the top of the text
    area, in inches; None when it is beside the last card."""
    labels = pg.search_for(book.lines['practice'])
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
    margins = book.margins
    foot = pg.rect.height - margins[3] * 72
    top, bottom = label.y0 - cards, foot - grid[3]
    return (round((top - bottom) / 2 / 72, 2),
            (cards - margins[2] * 72) / 72)
