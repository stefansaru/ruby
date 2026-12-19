"""The PDF's bookmarks of a book (tool/make_book.py). Out of make_book.py on
2026-12-19, when the doors and windows part of "What you will see" and the
pencil over the practice grid took the book tool past its 2100 lines
(test/architecture_test.dart)."""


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
            # The narrow no-break space French sets before a colon is in none of
            # the game's faces (`printable` in make_book.py).
            toc.append([depth, title.replace('\u202f', '\u00a0'), at[n]])
            level = depth
    doc = fitz.open(pdf)
    doc.set_toc(toc)
    doc.saveIncr()
    doc.close()
