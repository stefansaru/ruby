# Release procedure

How a release of Ruby goes out: the app on Google Play, the Sapphire Sprite Pack on
itch.io, the printed books on KDP and the printable books on Etsy, and the website.
Written on 2026-12-19 from that day's release (bravo, then charlie 1.1.1), at the owner's
request: "Please define a release procedure outlining what we've discussed so far". The
codenames, versions and builds themselves are in [Releases.md](Releases.md).

## The rules (each with its reason)

1. **One version for everything.** The app, the Sapphire Sprite Pack and the books of a
   release carry the same number (owner, 2026-12-19: "1 version \"release\" across all
   digital media"). *Why:* one number tells a buyer which pack and which books match the app.
2. **The version is written in few places, never in a picture** (owner, 2026-12-19, "Text
   only, few places"). Ruby: `pubspec.yaml`; Sapphire: `VERSION`; the tools read them. It is
   written only in the app's About (read from the app), the books' copyright line, and in
   Sapphire the zip and folder names, README, CHANGELOG, index.html and the Credits line of
   the itch text. *Why:* a one-pixel fix (the fireplace's stockings) meant redrawing every
   picture that printed "v1.1.0".
3. **One codename per Play upload**, NATO order (owner, 2026-12-07; Releases.md). A patch
   gets the next codename too (charlie = 1.1.1, owner 2026-12-19).
4. **The build number is the commit count** (`git rev-list --count HEAD`) and only grows.
   Play refuses a build number twice, even from a discarded draft: if Play says "Version
   code N has already been used", the bundle is already in the Play library: **Add from
   library** instead of uploading again (2026-12-19, charlie 721).
5. **The owner's word before**: tagging and building a Play bundle, publishing the website,
   every player-facing text (store text, release notes, captions, listing texts), every
   picture that goes to a store (screenshots, feature graphic, icon). The agent proposes,
   with pictures and multiple choice; the owner chooses.
6. **The books follow the app**: built from the same tagged commit, after the bundle, so
   their copyright line prints the app's version (owner, 2026-12-12; Releases.md).
7. **Sapphire is not pushed** by the agent (owner's rule); it is committed and tagged
   locally, and the owner uploads the zips.

## The steps

### A. Before the release

1. Every change the release carries is merged on `main`, and every owner request of it is
   in `TODO.md`.
2. **Version:** set the same number in ruby `pubspec.yaml` (`version: X.Y.Z+fallback`) and
   Sapphire `VERSION`; add the release's row to Releases.md (codename, version, what it
   carries) and Sapphire's CHANGELOG entry.
3. **The five gates** (CLAUDE.md), all green.
4. **Tag and bundle:** annotated tag with the codename on the commit; build the bundle in a
   clean worktree of the tag with `android/key.properties` copied in and removed after
   (Releases.md, "How a release bundle is made"); copy to `output/play/ruby-X.Y.Z+N.aab`.
5. **Checks on the build:**
   - the signing certificate is the release key's (`keytool -printcert -jarfile`, the same
     SHA-256 as alpha's);
   - the permissions (`aapt dump permissions` on the release APK): no INTERNET; anything new
     goes into the privacy policy and the Data safety form before the release.
6. **The phone:** the release APK installed on the owner's phone (`adb install -r`; never
   `flutter install`; a clean install only when the owner agrees).

### B. The pictures

7. **Store screenshots** from the real build on an emulator (never the owner's phone):
   - phone 1080 x 1920; 7-inch tablet 1080 x 1920; 10-inch tablet 1440 x 2560; foldable
     1:1, 4:3 and 10:16 (Play needs one of each, at most 8 in all); `wm size` and
     `wm density` on the `shot_tablet` AVD make the formats;
   - the same moments in every format: mid-solve, a hint, a glossary card, a wrong piece,
     solved, the other stories, a very hard case;
   - before captioning, check every face: no head behind a wall cut or hidden (the depth
     rules), no layout cut; avoid a known fault, report it, and let the owner rule;
   - captions approved by the owner, drawn in the game's font on the mode's colour, RGB
     PNG (no alpha), exact sizes.
8. **Feature graphic** 1024 x 500: drawn by the game itself (`test/explore/feature_shots.dart`,
   scene mode: no crosses, no area tags), a board where no head has anything in front of it
   (`test/explore/zorder_audit.dart`'s `sortsOf`), the name and the headline on the left.
9. **App icon:** `tool/cut_icon.py` from `sprites/icon_question.png`; the store icon is
   `sprites/store_icon.png` (512 x 512).

### C. The texts

10. **Release notes** in the ten languages, in Play's tag format (`<en-US>...</en-US>` and so
    on), under 500 characters each, the English approved by the owner.
11. **Store listing translations** (short and full description) in the nine other
    languages, with the game's own words (mode names, terms), under 80 and 4000 characters.
12. **Etsy listing texts** (title, description, 13 tags per volume), proposed for approval.

### D. Sapphire

13. Run Sapphire's tools: `make_category_sheets.py`, `make_page_kit.py gifs`, `compose.py`,
    `make_showcase.py`, `build_zip.py`, `build_sample_zip.py`; check the sheets and GIFs
    (animated frames: no part blinking, e.g. a white cut out as background).
14. Commit and tag `vX.Y.Z` locally.

### E. The books

15. From the tag: `make_book_cases`, the pictures pass, `--order-only`, `number_book`
    (no code drawn or withdrawn; else stop and ask), the words pass, `make_book.py --jobs 2`
    (docs/features/Books.md). Check: 0 PROBLEM lines, every Etsy file under 20 MB, a few pages
    looked at.
16. KDP: one English edition per volume, **en-US** (owner, 2026-12-19). Etsy: per volume
    A4 (en-GB) and US Letter (en-US).

### F. The release folder

17. `output/<yyyymmdd>_release/`, in the order the owner uses it (owner, 2026-12-19):
    - `NOTES.md`: what the release carries, what was decided, what is left;
    - `01_play_console/`: README (the steps), the bundle, the release notes, the store texts
      and their translations, the icon, the feature graphic, `screenshots/phone`,
      `tablet_7in`, `tablet_10in`, `foldable`;
    - `02_itch/`: README, `uploads/` (the two zips), `page/` (cover, gallery, theme, the
      description and the pictures it names, in the paths of its placeholders);
    - `03_kdp/`: README, per volume the interior PDF, the cover PDF, the cover guide and the
      settings sheet;
    - `04_etsy/`: README, per volume the A4 and Letter PDFs and the listing pictures, the
      listing texts.
    Its name is not a book batch's (`yyyymmdd_hhmmss`), so a book build never deletes it.

### G. Publishing (the owner, guided by the READMEs)

18. **Play Console:** a new release on the closed testing track (a new release does not
    reset the testers' fourteen days), the store listing, Data safety; after the fourteen
    days, production access, then the release promoted to production.
19. **itch.io:** the uploads (the old version's files hidden), the page, the theme, a devlog.
20. **KDP:** per volume the details, the content (free ISBN: the agent then rebuilds the
    interior with the ISBN on the copyright page), pricing, a printed proof first.
21. **Etsy:** per volume a digital listing with the two PDFs.
22. **Website** (amethyst's `lib/wizard/website/` into `jini.github.io`): facts, pictures and
    privacy brought up to date; shown to the owner, pushed on the owner's yes. "Coming soon
    to Google Play" becomes the Play button once the app is in production.

### H. After

23. `TODO.md` ticked, `docs/process/DoneLog.md` written, Releases.md's row filled in (build,
    commit, state), the next codename's row opened.
