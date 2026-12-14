/// The cats' names (owner, 2026-12-14, input/21.jpeg: "cats get common cat
/// names in each language (looked up online), else their breed's name
/// (amethyst's cats level has breeds translated), matched to the heads").
///
/// A cat case keeps people's names in its text (Anna, Adam: the packs and
/// the books did not change); the game lays a cat's name on each suspect
/// when it opens the case in Cats mode ([catCast]). A cat's name follows
/// its letter and sex, as its head does (`Art.catHeadNumber`: the woman's
/// head of letter A is woman_01, the man's man_02...), so a name can tell
/// its look: Amber is the ginger tabby, Inky the tuxedo, Luna the grey
/// long-hair, Biscuit the calico, Kipper the red and white. Each name
/// starts with its letter, the letter on the disc.
///
/// These are the English (UK) names and the keys of every language's
/// table (`WordingBase.catNames`), which says each in its own words. The
/// lists: popular cat names of each country looked up on 2026-12-14
/// (docs/features/Modes.md); reviewed with ChatGPT on 2026-12-14 at the
/// owner's request (typical, gentle pet-cat names, not people's names:
/// Ellie, Freya, Gracie, Josie, Alfie, Dexter, Ernie, Freddie, George and
/// Harvey went; docs/features/Translation.md, "Cat names"). A test keeps
/// them apart from every person's name of the three modes.
library;

import 'model.dart';
import 'story.dart' show Mode;

/// The English cats' names of the women's letters A to L.
const List<String> catWomen = <String>[
  'Amber', 'Bella', 'Coco', 'Daisy', 'Ebony', 'Fluffy', //
  'Goldie', 'Honey', 'Inky', 'Jewel', 'Kitty', 'Luna',
];

/// The English cats' names of the men's letters A to L.
const List<String> catMen = <String>[
  'Acorn', 'Biscuit', 'Casper', 'Dusty', 'Echo', 'Fudge', //
  'Gizmo', 'Humbug', 'Iggy', 'Jasper', 'Kipper', 'Loki',
];

/// Every cat's name, the women's then the men's.
const List<String> catNames = <String>[...catWomen, ...catMen];

/// The cat's name of a suspect lettered [id] of [gender], or null for a
/// letter past L (no suspect has one, GEN-030).
String? catNameOf(String id, Gender gender) {
  final n = id.isEmpty ? -1 : id.codeUnitAt(0) - 65;
  if (n < 0 || n >= catWomen.length) return null;
  return gender == Gender.female ? catWomen[n] : catMen[n];
}

/// [c] with a cat's name on every suspect ([catNameOf]); the silent piece
/// (the mouse, a thing) keeps its own. Opened in Cats mode, a case shows
/// these.
CaseDef catCast(CaseDef c) => c.withPeople(<Person>[
  for (final p in c.people)
    if (p.isSilent || catNameOf(p.id, p.gender) == null)
      p
    else
      Person(
        id: p.id,
        name: catNameOf(p.id, p.gender)!,
        gender: p.gender,
        traits: p.traits,
      ),
]);

/// [c] as a case told in [mode] shows it: with the cats' names in Cats
/// mode ([catCast]; a Christmas case is never told as a cat case).
CaseDef toldAs(CaseDef c, Mode mode) =>
    mode == Mode.cat && c.lost == null ? catCast(c) : c;
