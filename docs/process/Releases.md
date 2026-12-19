# Releases: codenames, versions and builds

Every build that goes to Google Play gets a codename from the NATO alphabet, in order:
alpha, bravo, charlie, delta, echo, foxtrot, golf, hotel, india, juliett, kilo, lima,
mike, november, oscar, papa, quebec, romeo, sierra, tango, uniform, victor, whiskey,
x-ray, yankee, zulu. *Why:* owner, 2026-12-07: "please assign codename in NATO alphabet,
the first one version 1.0.0 build 1 shall be called "alpha" and is gonna go directly into
google play console. Everything we do after that we gonna be shoving into the "bravo",
next build, next version". A codename names one upload; the work done after it goes into
the next one.

The version is `version:` in `pubspec.yaml`; the build is the number of commits on the
branch, `git rev-list --count HEAD`, passed as `--build-number` by `tool/build_release.ps1`
and by the bundle command below (owner, 2026-12-15, after every build since bravo showed
"1.1.0 build 2" in About: "Auto build number"). It only grows, so About tells builds apart
and Play's versionCode, which is the build, grows with every upload; the `+2` in
pubspec.yaml is only the fallback of a plain `flutter build`. The commit an upload was
built from carries an annotated git tag with the codename, so the exact source of any
build in Play can be checked out.

| Codename | Version | Build | Commit (tag) | Where | State |
|---|---|---|---|---|---|
| alpha | 1.0.0 | 1 | `df3c604` (`alpha`) | Play Console, internal testing first | bundle built 2026-12-07: `output/play/ruby-1.0.0+1.aab`, store screenshots in `output/play/screenshots/` |
| bravo | 1.1.0 | 717 | `31c2eb53` (`bravo`) | Play Console, closed testing (alpha still in its testers' fourteen days) | bundle built 2026-12-19 from a clean worktree: `output/play/ruby-1.1.0+717.aab`, signed with the release key as alpha (same SHA-256); store screenshots in `output/play/screenshots_bravo/`, description draft 5. Everything since alpha: the 3600 cases, the tutorial and the lessons, the book door and codes, Rating and feedback, Share, the review card, the example line, the art of 2026-12-12 on. Cut on the owner's word of 2026-12-19 ("the play console, new release \"bravo\"") |
| charlie | 1.1.1 | (at the tag) | not yet | Play Console, closed testing, over bravo | the patch after bravo (owner, 2026-12-19: "The bravo app is already uploaded, so we will provide a patch v1.1.1"; codename by multiple choice, "charlie"): the red app icon, a head behind a wall seen through it (APP-UX-088), the fireplace's stockings; one version for the app, Sapphire and the books |
| delta | | | not yet | | the fifteen more languages of TODO 242 (owner, 2026-12-08: "These could go in charlie"; moved to delta on 2026-12-19 when charlie became the 1.1.1 patch) |

*Why 1.1.0 for bravo* (agent's choice, 2026-12-07, open to the owner): bravo adds
features since alpha (the review's wording, the mixed door sounds and what the
exploratory tests fix), so the minor number moves; Play itself only needs the build to
grow.

**One version across the app, Sapphire and the books, written in few places** (owner,
2026-12-19: "1 version \"release\" across all digital media", "let's limit the number of places
where we state the version number"; by multiple choice, "Text only, few places"). *Why:* a small,
local fix (the fireplace's stockings) meant regenerating every picture that printed the version.
So: each repository holds the number in one file its tools read (ruby: `pubspec.yaml`; Sapphire:
`VERSION`), and it is written only in: the app's About (read from the app), the books' copyright
line (`tool/make_book.py`, `app_version`), and in Sapphire the zip and folder names, README.md,
CHANGELOG.md, index.html and one line of the itch.io text. No picture carries a version (sheets,
GIFs, covers, screenshots), and no file name of a picture either.

**How a release bundle is made:** from a clean worktree of the tagged commit, never from a
tree other work is changing: `git worktree add <dir> <commit>`, copy `android/key.properties`
into it (never into git; docs/process/Building.md, "The release key"), `flutter build
appbundle --release --build-number=$(git rev-list --count HEAD)`, copy the `.aab` to `output/play/ruby-<version>+<build>.aab`, delete
the copied key.properties and remove the worktree. Done this way for alpha on 2026-12-07,
while agents were changing the main tree.

**Books after the app** (owner, 2026-12-12: "the books must match the app. When the app is
released, the books get released afterwards, and should reference the compatible app version
at the time of their release"): the books of a release are made from the same tagged commit
as its bundle, after it, so their cases are the app's and their copyright page prints its
version (docs/features/Books.md, "The books match the app"). Not yet a scripted step (TODO).

**Freezing the books** (owner, 2026-12-18, "Codes and cases"; GEN-108, docs/features/
Books.md, "The freeze"): the 360 book cases are frozen in `lib/data/books/frozen_cases.dart`
since 2026-12-18, before bravo, and every regeneration carries them verbatim, so the books
of any later release still match its app. Nothing is to do for bravo beyond the bundle and
then the books. For a later edition:

1. A new slot (a new case in a book): add it to the plan (`lib/gen/gen_book.dart`), run
   `dart run tool/generate_cases.dart` (only the new slot is made), then
   `dart run tool/freeze_books.dart` (the frozen cases kept, the new one added), then the
   numbering (docs/features/BookCodes.md, "Numbering"): the new slot gets a new code.
2. A printed case is never made again under its old id: every printed copy shows it with
   its code. A new edition that wants other grids gives them new slots (new ids, so new
   codes) and drops the old slots from the plan and the freeze; the owner rules on it.
3. A new rule that a frozen case breaks: the rule exempts the frozen cases and says so in
   its requirement, or the owner rules on a new edition as in 2.
4. Gates: `dart run tool/freeze_books.dart --check` and the test `GEN-108` hold the file to
   the packs.

**How the phone's APK is made:** `tool/build_release.ps1` since 2026-12-10 (TODO 52): the
release APK with the release key and `adb install -r` on the one connected device
([Building.md](Building.md), "The build scripts").
