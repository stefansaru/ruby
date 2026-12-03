// Does what a lesson's walkthrough asks for, the way a player would: Next
// on a step that is read; on a step that waits, the tap it waits for, at
// the place the screen shows it.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/lesson.dart';
import 'package:ruby/engine/wording.dart' show words;
import 'package:ruby/lessons/telling.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/widgets/walkthrough.dart';

import 'taps.dart';

/// A lesson's step on screen: its strip under the top bar (the words and
/// the buttons) and the dim over the page (what it lights), since
/// 2026-12-03 two widgets.
class Walkthrough {
  Walkthrough(this.strip, this.overlay);
  final WalkthroughStrip strip;
  final WalkthroughOverlay overlay;

  String get title => strip.title;
  String get text => strip.text;
  String get count => strip.count;

  /// Null while the step waits for a move.
  VoidCallback? get onNext => strip.onNext;
  VoidCallback? get onPrevious => strip.onPrevious;
  bool get last => strip.last;
  int get missed => strip.missed;

  /// What the step lights, in the overlay's coordinates.
  List<Rect> get holes => overlay.holes;

  /// The strip, in the overlay's coordinates.
  Rect? get clear => overlay.clear;
}

/// The step on screen, or null when no step is.
Walkthrough? walkthroughOf(WidgetTester tester) {
  final strip = find.byType(WalkthroughStrip);
  final overlay = find.byType(WalkthroughOverlay);
  if (strip.evaluate().isEmpty || overlay.evaluate().isEmpty) return null;
  return Walkthrough(
    tester.widget<WalkthroughStrip>(strip),
    tester.widget<WalkthroughOverlay>(overlay),
  );
}

/// The step of the lesson on screen, or null when its walkthrough is over.
LessonStep? lessonStepOf(WidgetTester tester) {
  final overlay = walkthroughOf(tester);
  if (overlay == null) return null;
  final screen = tester.widget<CaseScreen>(find.byType(CaseScreen));
  final lesson = screen.lessons![screen.index];
  return lesson.steps[int.parse(overlay.count.split('/').first.trim()) - 1];
}

/// Does what the step on screen asks for. Returns false when the
/// walkthrough is over.
///
/// The tap is made where the thing is (the square, the lamp), and must
/// fall inside what the step lights: a step that lit the wrong place
/// would fail here.
Future<bool> doLessonStep(WidgetTester tester) async {
  final overlay = walkthroughOf(tester);
  final step = lessonStepOf(tester);
  if (overlay == null || step == null) return false;
  final origin = tester.getTopLeft(find.byType(WalkthroughOverlay));
  Future<void> tapLit(Offset at) async {
    expect(
      overlay.holes.any((Rect hole) => hole.inflate(4).contains(at - origin)),
      isTrue,
      reason: '"${overlay.title}" does not light what it asks for',
    );
    await tester.tapAt(at);
  }

  switch (step.act) {
    case Act.next:
      await tester.tap(find.byKey(const ValueKey<String>('walkthrough-next')));
    case Act.place:
      final screen = tester.widget<CaseScreen>(find.byType(CaseScreen));
      final c = lessonCase(screen.lessons![screen.index], Progress.mode.value);
      await tapLit(squareCentre(tester, c, lessonSquare(c, step.square)));
    case Act.hint:
    case Act.hintNext:
      await tapLit(tester.getCenter(find.byTooltip(words.hintButton)));
    case Act.lift:
    case Act.select:
    case Act.more:
    case Act.restart:
      expect(overlay.holes, hasLength(1), reason: overlay.title);
      await tester.tapAt(origin + overlay.holes.single.center);
  }
  await tester.pumpAndSettle();
  return true;
}
