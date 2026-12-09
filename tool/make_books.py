"""Makes the printed books in every language of the game, end to end
(docs/features/Books.md; owner, 2026-12-08: "the tooling to produce the
books in all supported languages"; APP-L10N-004):

    1. dart run tool/make_book_cases.dart [--force]     the 60 cases a book,
       the same in every language          -> output/book/cases/
    2. flutter test test/book/book_test.dart            pictures and words,
       per language (RUBY_BOOK_LANGS)      -> output/book/<lang>/
    3. py -3 tool/make_book.py --lang ...               pages and PDFs,
       laid out in HTML and printed by Chrome (since 2026-12-08)
                                           -> output/<yyyymmdd_hhmmss>/<lang>/

    py -3 tool/make_books.py [--lang ro,en-US] [--force-cases]
                             [--books ...] [--sizes ...]
                             [--skip-cases] [--skip-pictures]
                             [--reuse-pictures] [--targets kdp] [--jobs 4]
                             [--keep]

Without --lang every language of the menu is made. It only runs the three
steps one after the other and stops at the first that fails; what each
does is in its own file. First the room on the drive (TODO 292,
2026-12-09): a whole run removes the older batches of books before it
builds, and no run starts with under FREE_GB gigabytes free.
"""

import argparse
import os
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tool'))
from book_files import free_gb, remove_batches  # noqa: E402

# The least free space a build starts with, in gigabytes (TODO 292).
FREE_GB = 15


def step(title, command, env=None):
    print('==', title, flush=True)
    print('  ', ' '.join(command), flush=True)
    result = subprocess.run(command, cwd=ROOT, env=env,
                            shell=os.name == 'nt')
    if result.returncode != 0:
        raise SystemExit('%s failed (exit %d)' % (title, result.returncode))


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--lang', default='',
                        help='languages, as "ro,en-US"; every language of '
                             'the menu when left out')
    parser.add_argument('--force-cases', action='store_true',
                        help='make the cases again (after a change to the '
                             'generator or the rules)')
    parser.add_argument('--skip-cases', action='store_true')
    parser.add_argument('--skip-pictures', action='store_true')
    parser.add_argument('--reuse-pictures', action='store_true',
                        help='keep the pictures already drawn, write the '
                             'words afresh (after a change of the books\' '
                             'own words only)')
    parser.add_argument('--books', default=None)
    parser.add_argument('--sizes', default=None)
    parser.add_argument('--targets', default=None,
                        help='kdp, etsy or both')
    parser.add_argument('--jobs', type=int, default=4,
                        help='books made side by side, each with a Chrome '
                             'of its own')
    parser.add_argument('--keep', action='store_true',
                        help='keep _work and the older batches')
    args = parser.parse_args()

    # The room on the drive first (TODO 292, 2026-12-09: a batch of the
    # 120-case books in ten languages is about 9 GB, and with the morning's
    # batch still there the drive ran out of space in the middle of the
    # build): a whole run removes the older batches BEFORE it builds, and
    # no run starts with under FREE_GB free. A run of one language, book,
    # target or size keeps the older batches: one of them may hold the only
    # copy of the rest.
    output = os.path.join(ROOT, 'output')
    os.makedirs(output, exist_ok=True)
    whole = not (args.lang or args.books or args.sizes or args.targets)
    if whole:
        remove_batches(output)
    free = free_gb(output)
    print('%.1f GB free on the drive' % free, flush=True)
    if free < FREE_GB:
        raise SystemExit('only %.1f GB free: the books need %d GB (a batch of '
                         'ten languages is about 9 GB)' % (free, FREE_GB))

    if not args.skip_cases:
        step('the cases', ['dart', 'run', 'tool/make_book_cases.dart']
             + (['--force'] if args.force_cases else []))
    if not args.skip_pictures:
        env = dict(os.environ)
        env['RUBY_BOOK'] = 'output/book'
        env['RUBY_BOOK_LANGS'] = args.lang
        if args.reuse_pictures:
            env['RUBY_BOOK_REUSE'] = '1'
        step('the pictures and words', [
            'flutter', 'test', 'test/book/book_test.dart',
            '--reporter=expanded', '--timeout=none'], env=env)
    command = [sys.executable, 'tool/make_book.py', '--jobs', str(args.jobs)]
    if args.lang:
        command += ['--lang', args.lang]
    if args.keep:
        command.append('--keep')
    if args.books:
        command += ['--books', args.books]
    if args.sizes:
        command += ['--sizes', args.sizes]
    if args.targets:
        command += ['--targets', args.targets]
    step('the pages', command)
    return 0


if __name__ == '__main__':
    sys.exit(main())
