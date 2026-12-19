# APP-UX-087 — A Glossary Word's Example: "Example:", the Lightbulb, the Sentence in Quotes

**Tags:** UX, Glossary, Books, Wording
**Status:** 🟡 Built, not judged on a phone (written 2026-12-19)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`)
**NORM Sources:** (derived; no normative register exists yet)

## Requirement
Wherever a glossary word shows its example sentence, the line reads **Example:** (the language's label, `exampleLabel`), then the game's **lightbulb** (`icon_hint`), then the **sentence in the language's quote marks** (`quoteExample`): “She was on the **stool**.” The sentence keeps its bold words.

- **Where**: the app's glossary cards (`ExampleLine`), the books' "What the words mean" pages and the books' small word cards (`Book.example_line`).
- **The label words** (approved 2026-12-19): Example: (both Englishes), Beispiel:, Exemple : (a no-break space before the colon), Ejemplo:, Esempio:, Przykład:, Exemplo: (both Portugueses), Exemplu:.
- **The quote marks**: “…” in English and Brazilian Portuguese, „…“ in German, „…” in Polish and Romanian, « … » in French (no-break spaces inside), «…» in Spanish, Italian and European Portuguese.

## Why
Owner, 2026-12-19, of the books' "What the words mean": "I would like to have something like this, Example: [lightbulb] "She was on the stool" instead of She was on the stool". Asked with a mockup of three looks, the owner chose A (label, lightbulb, quotes), approved the label words, chose "Each language's own" quote marks, and asked for it on the words pages, the books' small word cards and the app's glossary too. *Why the label*: the bare sentence read as part of the explanation under it.

## Acceptance Criteria
- [x] The app's glossary card shows the label, the lightbulb and the quoted sentence (`test/widgets/example_line_test.dart`)
- [x] Every language has its label and its quote marks (`test/widgets/example_line_test.dart`, `test/lang/`)
- [x] The books' data carries the quoted sentence and the label (`test/book/book_test.dart`); seen in an English proof
- [ ] The seven label drafts read by native speakers (TODO 142)
- [ ] Judged on a phone and in a printed book by the owner

## Implementation
`exampleLabel` and `quoteExample` in `lib/engine/lang/words.dart` (English quotes in `WordingBase`, each language's own in its `*_ui.dart`, European Portuguese in `pt_pt.dart`); `ExampleLine` in `lib/widgets/term_picture.dart`; `Book.example_line` in `tool/make_book.py`, `.ex .lab` and `.ex img.bulb` in `tool/book_style.css`.

## Related Requirements
- [APP-UX-004](APP-UX-004.md) — Glossary and Object Guide in the Game

## Related Docs
- [features/Glossary.md](../../../features/Glossary.md)
- [features/Books.md](../../../features/Books.md)
