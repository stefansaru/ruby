"""The files around the printed books (docs/features/Books.md): the
languages to make, and the tidy after a whole run that went well, which
deletes the batches before it. Split from tool/make_book.py on 2026-12-08.
Until the books left Word the same day it also had Word export the PDFs,
made the game's faces known to Windows for that time, listed each PDF's
faces and ran a Word per process (docs/History.md).
"""

import io
import json
import os
import re
import shutil



# A batch folder of the books: output/<yyyymmdd_hhmmss>/.
BATCH = re.compile(r'^\d{8}_\d{6}$')


def is_batch(path):
    """Whether [path] is a folder of books: its name a time stamp, and in
    it the PDFs of a run, by language (since 2026-12-08) or not (until
    then). Nothing else in output/ is ever taken for one."""
    if not (os.path.isdir(path) and BATCH.match(os.path.basename(path))):
        return False
    names = os.listdir(path)
    if 'kdp_pdf' in names or 'etsy_pdf' in names:
        return True
    return any(os.path.isdir(os.path.join(path, n, 'kdp_pdf'))
               or os.path.isdir(os.path.join(path, n, 'etsy_pdf'))
               for n in names)


def tidy(out):
    """After a run that made everything: the batch's _work goes, and every
    older batch of books (owner, 2026-12-08: "We should keep only the latest
    generated batch of books in a timestamped folder, and remove the older
    folder after that. We can remove the intermediate _work after the books
    are generated.")."""
    shutil.rmtree(os.path.join(out, '_work'), ignore_errors=True)
    remove_batches(os.path.dirname(out), keep=out)


def older_batches(parent, keep=None):
    """The batches of books under [parent] (output/), [keep] left out."""
    return [os.path.join(parent, name) for name in sorted(os.listdir(parent))
            if os.path.join(parent, name) != keep
            and is_batch(os.path.join(parent, name))]


def remove_batches(parent, keep=None):
    """Removes every batch of books under [parent] but [keep]: before a
    whole build since 2026-12-09 (TODO 292: a batch of the 120-case books in
    ten languages is about 9 GB, and with the morning's batch still there
    the drive ran out of space in the middle of the build). A folder another
    program holds open stays (2026-12-08)."""
    for path in older_batches(parent, keep):
        shutil.rmtree(path, ignore_errors=True)
        if os.path.exists(path):
            print('could not remove the older batch (in use)', path)
        else:
            print('removed the older batch', path)


def free_gb(path):
    """The free space of the drive [path] is on, in gigabytes."""
    return shutil.disk_usage(path).free / 1e9


def folder_size(path):
    total = 0
    for root, _, files in os.walk(path):
        for f in files:
            total += os.path.getsize(os.path.join(root, f))
    return total


def languages(arg, src):
    """The languages to make: those --lang names ("ro,en-US", any case), or
    those the last export of test/book/book_test.dart made
    (output/book/langs.json)."""
    made = json.load(io.open(os.path.join(src, 'langs.json'),
                             encoding='utf-8'))
    if not arg:
        return made
    out = []
    for name in arg.split(','):
        name = name.strip()
        if not name:
            continue
        match = [m for m in made if m.lower() == name.lower()]
        if not match:
            raise SystemExit('no pictures and words for %s in %s: run '
                             'tool/make_books.py, or the test with '
                             'RUBY_BOOK_LANGS=%s' % (name, src, name))
        out.append(match[0])
    return out
