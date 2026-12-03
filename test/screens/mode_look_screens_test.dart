// The look of each mode on the real screens (APP-UX-015): the case list, a
// case with its hint note, and the solved card, in each mode at two phone
// sizes. The ornaments never cover the grid, a line of text or a button,
// stay on the screen and take no touch. Pictures of the same screens are
// written when RUBY_SHOTS names a folder:
//
//   RUBY_SHOTS=output/shots/themes flutter test test/screens/mode_look_screens_test.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/tier.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/screens/home_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';
import 'package:ruby/widgets/case_grid.dart';
import 'package:ruby/widgets/ui_art.dart';

import '../support/fonts.dart';
import '../support/taps.dart';

final GlobalKey _boundary = GlobalKey();

/// Every ornament on the screen: the band of the bar and the corners.
final Finder _ornaments = find.byWidgetPredicate((Widget w) {
  final key = w.key;
  return key is ValueKey<String> &&
      (key.value == 'bar-ornaments' || key.value.startsWith('ornament-'));
});

/// The corner ornaments only.
final Finder _corners = find.byWidgetPredicate((Widget w) {
  final key = w.key;
  return key is ValueKey<String> && key.value.startsWith('ornament-');
});

/// What no ornament may cover: the grid, every line of text (an icon is
/// text too), every button.
List<(String, Rect)> _covered(WidgetTester tester) => <(String, Rect)>[
  for (final e in find.byType(CaseGrid).evaluate())
    ('the grid', tester.getRect(find.byWidget(e.widget))),
  for (final type in <Type>[
    RichText,
    IconButton,
    TextButton,
    PixelButton,
    PopupMenuButton<String>,
  ])
    for (final e in find.byType(type).evaluate())
      if (find
          .ancestor(of: find.byWidget(e.widget), matching: _ornaments)
          .evaluate()
          .isEmpty)
        ('$type', _shownRect(tester, e)),
];

/// The part of [e] that is on show: inside every scrolling list round it
/// (a card scrolled out of a list is under nothing).
Rect _shownRect(WidgetTester tester, Element e) {
  var rect = _rectOf(e);
  e.visitAncestorElements((Element a) {
    if (a.widget is Scrollable) {
      final view = _rectOf(a);
      rect = rect.overlaps(view) ? rect.intersect(view) : Rect.zero;
    }
    return true;
  });
  return rect;
}

Rect _rectOf(Element e) {
  final box = e.renderObject! as RenderBox;
  return MatrixUtils.transformRect(
    box.getTransformTo(null),
    Offset.zero & box.size,
  );
}

/// Each ornament: on the screen, over nothing of [_covered], and never the
/// target of a touch.
int _checkOrnaments(WidgetTester tester, String where) {
  final screen = Offset.zero & tester.view.physicalSize / 3;
  final covered = _covered(tester);
  var seen = 0;
  for (final e in _ornaments.evaluate()) {
    seen++;
    // What is on show of it: a list that scrolls clips what it holds.
    final rect = _shownRect(tester, e);
    if (rect.isEmpty) continue;
    final name = (e.widget.key! as ValueKey<String>).value;
    expect(
      screen.inflate(0.5).contains(rect.topLeft) &&
          screen.inflate(0.5).contains(rect.bottomRight),
      isTrue,
      reason: '$where: $name $rect leaves the screen $screen',
    );
    for (final (what, other) in covered) {
      expect(
        rect.overlaps(other.deflate(0.5)),
        isFalse,
        reason: '$where: $name $rect covers $what $other',
      );
    }
    final hits = HitTestResult();
    tester.binding.hitTestInView(hits, rect.center, tester.view.viewId);
    final own = e.renderObject;
    expect(
      hits.path.any((HitTestEntry h) => identical(h.target, own)),
      isFalse,
      reason: '$where: $name takes touches',
    );
  }
  return seen;
}

Future<void> _save(WidgetTester tester, String? dir, String name) async {
  if (dir == null) return;
  await tester.runAsync(() async {
    final boundary =
        _boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 3);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    File('$dir/$name.png')
      ..createSync(recursive: true)
      ..writeAsBytesSync(bytes!.buffer.asUint8List());
  });
}

/// A small case of one grid from the pack of [mode].
(List<String>, int, CaseDef) _case(Mode mode) {
  final pack = mode == Mode.christmas
      ? christmasPacks['easy']!
      : casePacks['easy']!;
  for (var i = 0; i < pack.length; i++) {
    final c = parseCase(pack[i]);
    if (c.grids.length == 1 && c.grids.first.cols <= 6) return (pack, i, c);
  }
  throw StateError('no small case');
}

Future<void> _put(WidgetTester tester, CaseDef c, int p, int cell) async {
  final card = find.byKey(ValueKey<String>('person-${c.people[p].id}'));
  await tester.ensureVisible(card);
  await tester.pumpAndSettle();
  await tester.tapAt(tester.getTopLeft(card) + const Offset(30, 30));
  await tester.pumpAndSettle();
  await tapSquare(tester, c, cell);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('APP-UX-015 in every mode at 360x780 and 411x914 the ornaments '
      'cover neither the grid, nor text, nor a button, and take no touch', (
    WidgetTester tester,
  ) async {
    final dir = Platform.environment['RUBY_SHOTS'];
    await tester.runAsync(Art.load);
    if (dir != null) await loadGameFonts(tester);
    addTearDown(tester.view.reset);
    addTearDown(() => Art.loaded.value = null);
    // The ornaments of each mode that were seen, by mode.
    final seen = <Mode, int>{};
    for (final (String size, Size logical) in <(String, Size)>[
      ('360', const Size(360, 780)),
      ('411', const Size(411, 914)),
    ]) {
      tester.view.physicalSize = logical * 3;
      tester.view.devicePixelRatio = 3;
      for (final mode in Mode.values) {
        Progress.init(MemoryStore());
        Progress.setMode(mode);
        final shot = '${mode.name}_$size';
        var shown = 0;
        Future<void> show(Widget home) async {
          await tester.pumpWidget(
            RepaintBoundary(
              key: _boundary,
              child: MaterialApp(
                key: ValueKey<String>('$shot-${shown++}'),
                debugShowCheckedModeBanner: false,
                theme: themeFor(lookFor(mode, Art.loaded.value)),
                home: home,
              ),
            ),
          );
          await tester.pumpAndSettle();
        }

        // The case list.
        await show(ModeListScreen(mode: Progress.mode.value));
        await tester.tap(find.text(words.tierLabel(Tier.easy)).first);
        await tester.pumpAndSettle();
        await _save(tester, dir, '${shot}_1_home');
        var n = _checkOrnaments(tester, '$shot home');

        // A case with two people placed, and its hint note.
        final (pack, index, c) = _case(mode);
        await show(CaseScreen(pack: pack, index: index));
        await _put(tester, c, 0, c.solution![0]);
        await _put(tester, c, 1, c.solution![1]);
        await _save(tester, dir, '${shot}_2_case');
        n += _checkOrnaments(tester, '$shot case');
        await tester.tap(find.byTooltip(words.hintButton));
        await tester.pumpAndSettle();
        expect(find.byKey(const ValueKey<String>('hint-bar')), findsOneWidget);
        await _save(tester, dir, '${shot}_3_hint');
        n += _checkOrnaments(tester, '$shot hint');

        // Solved: everybody in place, the solved card in view.
        await tester.tap(find.byKey(const ValueKey<String>('hint-close')));
        await tester.pumpAndSettle();
        for (var p = 2; p < c.people.length; p++) {
          await _put(tester, c, p, c.solution![p]);
        }
        final stamp = find.byType(SolvedStamp);
        expect(stamp, findsOneWidget);
        await tester.ensureVisible(stamp);
        await tester.pumpAndSettle();
        await _save(tester, dir, '${shot}_4_solved');
        n += _checkOrnaments(tester, '$shot solved');
        seen[mode] = (seen[mode] ?? 0) + n;
        // The detective has no corners, only the top of its bar (owner,
        // 2026-12-03: "hat + glass").
        if (mode == Mode.detective) {
          expect(_corners, findsNothing, reason: shot);
        }
      }
    }
    // Detective has the top of its bar once it is drawn (APP-UX-015, owner
    // 2026-12-03) and no corners; Christmas and the cats their bar and
    // their four corners.
    expect(
      seen[Mode.detective],
      Art.loaded.value?.ui_('top_detective') == null ? 0 : greaterThan(0),
    );
    expect(seen[Mode.christmas], greaterThan(0));
    expect(seen[Mode.cat], greaterThan(0));
    await tester.pumpWidget(const SizedBox());
  });
}
