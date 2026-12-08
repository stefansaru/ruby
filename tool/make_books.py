"""Makes the printed books in every language of the game, end to end
(docs/features/Books.md; owner, 2026-12-08: "the tooling to produce the
books in all supported languages"; APP-L10N-004):

    1. dart run tool/make_book_cases.dart [--force]     the 60 cases a book,
       the same in every language          -> output/book/cases/
    2. flutter test test/book/book_test.dart            pictures and words,
       per language (RUBY_BOOK_LANGS)      -> output/book/<lang>/
    3. py -3 tool/make_book.py --lang ...               pages and PDFs
                                           -> output/<yyyymmdd_hhmmss>/<lang>/

    py -3 tool/make_books.py [--lang ro,en-US] [--force-cases] [--docx]
                             [--sample N] [--books ...] [--sizes ...]
                             [--skip-cases] [--skip-pictures]
                             [--reuse-pictures] [--targets kdp] [--jobs 4]

Without --lang every language of the menu is made. It only runs the three
steps one after the other and stops at the first that fails; what each
does is in its own file.
"""

import argparse
import os
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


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
    parser.add_argument('--docx', action='store_true')
    parser.add_argument('--sample', type=int, default=None)
    parser.add_argument('--books', default=None)
    parser.add_argument('--sizes', default=None)
    parser.add_argument('--targets', default=None,
                        help='kdp, etsy or both')
    parser.add_argument('--jobs', type=int, default=1,
                        help='languages made side by side, each with a Word '
                             'of its own (2 tried on 2026-12-08)')
    args = parser.parse_args()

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
    command = [sys.executable, 'tool/make_book.py']
    if args.lang:
        command += ['--lang', args.lang]
    if args.docx:
        command.append('--docx')
    if args.sample:
        command += ['--sample', str(args.sample)]
    if args.books:
        command += ['--books', args.books]
    if args.sizes:
        command += ['--sizes', args.sizes]
    if args.targets:
        command += ['--targets', args.targets]
    if args.jobs > 1:
        command += ['--jobs', str(args.jobs)]
    step('the pages', command)
    return 0


if __name__ == '__main__':
    sys.exit(main())
