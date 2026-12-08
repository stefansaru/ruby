"""The files around the printed books (docs/features/Books.md): Word exports
the PDFs with the game's faces made known to Windows for the time it works,
each PDF's faces are listed, and a whole run that went well deletes the
batches before it. Split from tool/make_book.py on 2026-12-08, when the
books in every language took it past the 2000 lines a Python tool may have
(test/architecture_test.dart).
"""

import io
import json
import os
import re
import shutil
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
FONTS = os.path.join(ROOT, 'assets', 'fonts')
TEXT_FILE = os.path.join(FONTS, 'VT323-Regular.ttf')
BOLD_FILE = os.path.join(FONTS, 'Jersey15-Regular.ttf')


def export_pdfs(pairs, work):
    """Has Word open each DOCX, fill in its page numbers, save it and
    export the PDF from it. The script it runs is written to [work]."""
    script = os.path.abspath(os.path.join(work, 'export.ps1'))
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
    parent = os.path.dirname(out)
    for name in sorted(os.listdir(parent)):
        path = os.path.join(parent, name)
        if path != out and is_batch(path):
            shutil.rmtree(path)
            print('removed the older batch', path)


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


def run_jobs(script, args, langs, out):
    """Makes [langs] in [args.jobs] processes side by side, each a run of
    [script] (tool/make_book.py) on its share of the languages into the
    batch [out], each with a Word of its own (2026-12-08: a batch of ten languages one after the
    other took three to four hours, most of it Word's export). True when
    one failed."""
    shares = [langs[i::args.jobs] for i in range(args.jobs)]
    runs = []
    for share in shares:
        if not share:
            continue
        cmd = [sys.executable, script, '--lang',
               ','.join(share), '--into', out, '--books', args.books,
               '--sizes', args.sizes, '--targets', args.targets]
        if args.sample:
            cmd += ['--sample', str(args.sample)]
        for flag in ('docx', 'no_pdf'):
            if getattr(args, flag):
                cmd.append('--' + flag.replace('_', '-'))
        log = open(os.path.join(out, '_work', 'job_%s.log' % share[0]), 'w',
                   encoding='utf-8')
        runs.append((share, subprocess.Popen(cmd, stdout=log,
                                             stderr=subprocess.STDOUT), log))
        print('job', ', '.join(share), flush=True)
    failed = False
    for share, run, log in runs:
        failed = run.wait() != 0 or failed
        log.close()
        print(open(log.name, encoding='utf-8').read(), flush=True)
    return failed
