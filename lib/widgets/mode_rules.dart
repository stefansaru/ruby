/// The rules of a mode, one line per rule with the head of whom it is
/// about beside it (APP-UX-028), drawn inline on the mode's door of the
/// main page (owner, 2026-12-08: "the panels should contain the rules
/// inline below the characters"; APP-UX-017). Until 2026-12-08 the same
/// lines were a card opened from the three-dots menu.
library;

import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../engine/model.dart';
import '../engine/story.dart';
import '../theme/mode_look.dart';
import 'art.dart';

/// The drawings that may stand for [about] (a `modeRules` row's second
/// half) in [mode], the first one drawn wins: a detective's head for
/// 'person', a cat's for 'cat', the mouse, the reindeer and Frosty by their
/// own heads, a Christmas character's for 'friend' (or 'character'), and
/// the mode's first find for 'thing' (the ruby, the mouse, the present).
/// The heads are those of the doors of the main page where they can be
/// (APP-UX-017), so a player meets faces they know.
List<String> rulesHeads(String about, Mode mode) => switch (about) {
  'person' => const <String>['people_heads/anna', 'people_heads/ben'],
  'cat' => const <String>['cats_heads/woman_01', 'cats_heads/man_01'],
  'mouse' => <String>['cats_heads/$silentFigure', 'cats/$silentFigure'],
  'reindeer' => const <String>['christmas_heads/dasher'],
  'frosty' => const <String>['christmas_heads/frosty'],
  'friend' || 'character' => const <String>[
    'christmas_heads/juniper',
    'christmas_heads/santa',
  ],
  'thing' => <String>[findDrawing(firstFind(mode), mode)],
  _ => const <String>[],
};

/// The first find of [mode]: what its lessons are about.
Find firstFind(Mode mode) => switch (mode) {
  Mode.detective => detectiveFinds.first,
  Mode.cat => catFinds.first,
  Mode.christmas => lostFind(lostThings.first),
};

/// The lines of [mode]'s rules, [lines] as `Wording.modeRules` gives them
/// (the line, whom it is about), in the ink of the look where they stand.
class ModeRules extends StatelessWidget {
  const ModeRules({required this.mode, required this.lines, super.key});

  final Mode mode;
  final List<(String, String)> lines;

  /// The side of a head beside a rule, in logical pixels.
  static const double headSize = 40;

  /// The room between a head and its line.
  static const double headRoom = 10;

  /// The height of a line of a rule, in font sizes (owner, 2026-12-08:
  /// the rule lines "tighter", normal line spacing; 1.5, the theme's, until
  /// then).
  static const double lineHeight = 1.1;

  /// The room above and below each rule, so a small gap between two
  /// (owner, 2026-12-08; 4 until then).
  static const double ruleRoom = 2;

  @override
  Widget build(BuildContext context) {
    final ink = ModeLook.of(context).ink;
    // Normal line spacing inside a rule (owner, 2026-12-08: "tighter";
    // the theme's body text has half a line between lines).
    final style = Theme.of(
      context,
    ).textTheme.bodyLarge?.copyWith(color: ink, height: lineHeight);
    return ValueListenableBuilder<Art?>(
      valueListenable: Art.loaded,
      builder: (context, art, _) => Column(
        key: ValueKey<String>('rules-${mode.name}'),
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          for (final (int i, (String line, String about)) in lines.indexed)
            Padding(
              key: ValueKey<String>('rule-${mode.name}-$i'),
              padding: const EdgeInsets.symmetric(vertical: ruleRoom),
              child: Row(
                children: <Widget>[
                  SizedBox.square(
                    dimension: headSize,
                    child: _head(art, about),
                  ),
                  const SizedBox(width: headRoom),
                  Expanded(child: Text(line, style: style)),
                ],
              ),
            ),
        ],
      ),
    );
  }

  /// The drawing of [about], or a plain icon while the art is not there.
  Widget _head(Art? art, String about) {
    for (final key in rulesHeads(about, mode)) {
      final image = art?.drawing(key);
      if (image != null) return _Drawing(image, key: ValueKey<String>(key));
    }
    return Icon(
      switch (about) {
        'thing' || 'mouse' => Icons.search,
        'reindeer' || 'cat' => Icons.pets,
        'frosty' => Icons.ac_unit,
        _ => Icons.person,
      },
      key: ValueKey<String>('rule-icon-$about'),
      size: headSize * 0.7,
    );
  }
}

class _Drawing extends StatelessWidget {
  const _Drawing(this.image, {super.key});

  final ui.Image image;

  @override
  Widget build(BuildContext context) => RawImage(
    image: image,
    width: ModeRules.headSize,
    height: ModeRules.headSize,
    filterQuality: artFilter,
  );
}
