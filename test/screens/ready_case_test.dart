// "Generate" opens a case made ahead at once (owner, 2026-12-02;
// APP-GAM-018), and shows the line that a case is being made only when
// none is ready.
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/tier.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/random_case.dart';
import 'package:ruby/services/ready_cases.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/case_grid.dart';

import '../support/doors.dart';

void main() {
  setUp(() {
    Progress.init(MemoryStore());
    ReadyCases.reset();
  });
  tearDown(ReadyCases.reset);

  Future<void> openList(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const DetectiveSudokuApp());
    await tester.pumpAndSettle();
    await openDoor(tester, Mode.detective);
    // The random case is made under the levels, not the Tutorial tab
    // (owner, 2026-12-03).
    await tester.tap(find.text('Very easy'));
    await tester.pumpAndSettle();
  }

  testWidgets('APP-GAM-018 a case made ahead opens at once, without the '
      'line that says one is being made', (tester) async {
    var made = 0;
    ReadyCases.maker = (Tier tier, {required Mode mode}) async {
      made++;
      return RandomCases.make(tier, 7);
    };
    ReadyCases.wanted = () => <(Tier, Mode)>[(Tier.tutorial, Mode.detective)];
    // Long enough that the case screen settles before the next one is made
    // (the screens of 2026-12-05 take longer than a second to settle).
    ReadyCases.delay = const Duration(seconds: 30);
    ReadyCases.start();
    await openList(tester);
    await tester.pump(const Duration(seconds: 31));
    expect(ReadyCases.isReady(Tier.tutorial, mode: Mode.detective), isTrue);
    expect(made, 1);
    // The Very easy tab makes a very easy case.
    await tester.tap(find.byKey(const ValueKey<String>('random-tutorial')));
    await tester.pump();
    expect(find.text(randomMaking), findsNothing);
    await tester.pumpAndSettle();
    expect(find.byType(CaseGrid), findsOneWidget);
    expect(ReadyCases.isReady(Tier.tutorial, mode: Mode.detective), isFalse);
    // And the next one is made ahead while this one is played.
    await tester.pump(const Duration(seconds: 31));
    expect(made, 2);
    ReadyCases.reset();
  });

  testWidgets('APP-GAM-018 with none ready the button says a case is being '
      'made, as before', (tester) async {
    final waiting = Completer<String>();
    ReadyCases.maker = (Tier tier, {required Mode mode}) => waiting.future;
    await openList(tester);
    await tester.tap(find.byKey(const ValueKey<String>('random-tutorial')));
    await tester.pump();
    expect(find.text(randomMaking), findsOneWidget);
    waiting.complete(RandomCases.make(Tier.tutorial, 7));
    await tester.pumpAndSettle();
    expect(find.byType(CaseGrid), findsOneWidget);
  });
}
