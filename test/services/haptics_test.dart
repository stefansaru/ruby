// The phone's buzz (APP-UX-018; owner, 2026-12-03): very light on taps,
// light on a right placement, a stronger short one on a wrong placement;
// a "Vibration" switch in the menu next to Sound, on at first. With a
// buzzer that only writes down what it was asked for.
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/engine/case_text.dart';
import 'package:ruby/engine/model.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/screens/app_menu.dart';
import 'package:ruby/screens/case_screen.dart';
import 'package:ruby/services/haptics.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/sounds.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/ui_art.dart';

import '../support/taps.dart';

class _Felt implements Buzzer {
  final List<Buzz> buzzes = <Buzz>[];

  @override
  Future<void> buzz(Buzz buzz) async => buzzes.add(buzz);
}

void main() {
  late _Felt felt;
  late DateTime clock;

  setUp(() async {
    Progress.init(MemoryStore());
    felt = _Felt();
    Haptics.buzzer = felt;
    clock = DateTime(2026, 12, 3);
    // Each buzz a second after the last: none are taken as one, unless a
    // test says so.
    Haptics.now = () => clock = clock.add(const Duration(seconds: 1));
    await Sounds.load(assets: const <String>[]);
  });

  tearDown(() {
    Haptics.reset();
    Sounds.reset();
  });

  test('APP-UX-018 a tap is a tick, a right placement light, a wrong one '
      'strong; an effect that answers no touch of its own buzzes nothing', () {
    expect(Sfx.right.buzz, Buzz.light);
    expect(Sfx.caseSolved.buzz, Buzz.light);
    expect(Sfx.wrong.buzz, Buzz.strong);
    for (final sfx in <Sfx>[
      Sfx.tap,
      Sfx.lift,
      Sfx.button,
      Sfx.menuOpen,
      Sfx.menuClose,
      Sfx.toggleOn,
      Sfx.toggleOff,
      Sfx.hintOpen,
      Sfx.hintStep,
      Sfx.lessonNext,
      Sfx.errorBlocked,
      Sfx.randomStart,
    ]) {
      expect(sfx.buzz, Buzz.tick, reason: sfx.file);
    }
    for (final sfx in <Sfx>[
      Sfx.place,
      Sfx.targetFound,
      Sfx.magnifierPop,
      Sfx.magnifierOut,
      Sfx.randomReady,
    ]) {
      expect(sfx.buzz, isNull, reason: sfx.file);
    }
  });

  test('APP-UX-018 the buzz comes with the sound off too, and never with '
      'the vibration off', () {
    Progress.setSound(value: false);
    Sounds.play(Sfx.wrong);
    expect(felt.buzzes, <Buzz>[Buzz.strong]);
    Progress.setVibration(value: false);
    Sounds.play(Sfx.wrong);
    Sounds.play(Sfx.tap);
    expect(felt.buzzes, hasLength(1));
    Progress.setVibration(value: true);
    Sounds.play(Sfx.tap);
    expect(felt.buzzes, <Buzz>[Buzz.strong, Buzz.tick]);
  });

  test('APP-UX-018 two buzzes of one touch are one, the stronger', () {
    final at = DateTime(2026, 12, 3);
    var ms = 0;
    Haptics.now = () => at.add(Duration(milliseconds: ms));
    Haptics.feel(Buzz.tick);
    ms = 10;
    Haptics.feel(Buzz.strong); // stronger: felt
    ms = 20;
    Haptics.feel(Buzz.tick); // weaker, at once: not felt
    ms = 200;
    Haptics.feel(Buzz.tick); // later: felt
    expect(felt.buzzes, <Buzz>[Buzz.tick, Buzz.strong, Buzz.tick]);
  });

  test('APP-UX-018 the switch is on at first, saved and restored', () {
    final store = MemoryStore();
    Progress.init(store);
    expect(Progress.vibration.value, isTrue);
    Progress.setVibration(value: false);
    expect(store.read('vibration'), 'off');
    Progress.init(store);
    expect(Progress.vibration.value, isFalse);
    Progress.setVibration(value: true);
    Progress.init(store);
    expect(Progress.vibration.value, isTrue);
  });

  test('APP-UX-018 a buzzer that fails is nothing, not an error', () async {
    Haptics.buzzer = _Broken();
    Haptics.feel(Buzz.tick);
    await Future<void>.delayed(Duration.zero);
  });

  testWidgets("APP-UX-018 Android asks the game's own vibration channel "
      "(the phone's touch-feedback setting cannot silence it, as in "
      'amethyst, 2026-12-04): tick, light, strong; iOS its short system '
      'effects, never the long buzz', (tester) async {
    final calls = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (MethodCall call) async {
        if (call.method == 'HapticFeedback.vibrate') {
          calls.add('${call.arguments}');
        }
        return null;
      },
    );
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      PlatformBuzzer.androidChannel,
      (MethodCall call) async {
        calls.add('${call.method} ${(call.arguments as Map)['type']}');
        return true;
      },
    );
    addTearDown(() {
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      );
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        PlatformBuzzer.androidChannel,
        null,
      );
    });
    const real = PlatformBuzzer();
    for (final platform in <TargetPlatform>[
      TargetPlatform.android,
      TargetPlatform.iOS,
    ]) {
      debugDefaultTargetPlatformOverride = platform;
      for (final buzz in Buzz.values) {
        await real.buzz(buzz);
      }
    }
    debugDefaultTargetPlatformOverride = null;
    expect(calls, <String>[
      'vibrate tick',
      'vibrate light',
      'vibrate strong',
      'HapticFeedbackType.selectionClick',
      'HapticFeedbackType.lightImpact',
      'HapticFeedbackType.heavyImpact',
    ]);
  });

  testWidgets('APP-UX-018 on the case screen: choosing a person ticks, a '
      "wrong square buzzes strong, a right one light; the menu's "
      '"Vibration", next to "Sound", turns it off', (tester) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final pack = <String>[
      casePacks.values.expand((List<String> p) => p).firstWhere((String t) {
        final c = parseCase(t);
        return c.grids.length == 1 && c.grids.first.cols <= 5;
      }),
    ];
    final c = parseCase(pack.single);
    final answer = c.solution!;
    await tester.pumpWidget(
      MaterialApp(home: CaseScreen(pack: pack, index: 0)),
    );
    await tester.pumpAndSettle();
    List<Buzz> since() {
      final got = List<Buzz>.of(felt.buzzes);
      felt.buzzes.clear();
      return got;
    }

    expect(since(), isEmpty);
    final wrong = c.cells
        .map((Cell x) => x.index)
        .firstWhere((int x) => c.canOccupy(x) && !answer.contains(x));
    await tapSquare(tester, c, wrong);
    expect(since(), <Buzz>[Buzz.strong]);
    await tapSquare(tester, c, wrong);
    expect(since(), <Buzz>[Buzz.tick]);
    await tapSquare(tester, c, answer[0]);
    expect(since(), <Buzz>[Buzz.light]);
    final card = find.byKey(ValueKey<String>('person-${c.people[1].id}'));
    await tester.ensureVisible(card);
    await tester.pumpAndSettle();
    await tester.tapAt(tester.getTopLeft(card) + const Offset(30, 30));
    await tester.pumpAndSettle();
    expect(since(), <Buzz>[Buzz.tick]);

    // The menu: "Vibration" right after "Sound", ticked.
    await tester.tap(find.byType(AppMenu));
    await tester.pumpAndSettle();
    expect(since(), <Buzz>[Buzz.tick]);
    final sound = tester.getTopLeft(find.text(words.soundLabel));
    final vibration = tester.getTopLeft(find.text(words.vibrationLabel));
    expect(vibration.dy, greaterThan(sound.dy));
    expect(vibration.dy - sound.dy, lessThan(60));
    final item = find.ancestor(
      of: find.text(words.vibrationLabel),
      matching: find.byType(CheckedPopupMenuItem<String>),
    );
    expect(tester.widget<CheckedPopupMenuItem<String>>(item).checked, isTrue);
    expect(vibrationIcon(tester), UiArt.vibration);
    await tester.tap(find.text(words.vibrationLabel), warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(Progress.vibration.value, isFalse);
    expect(since(), isEmpty);
    await tapSquare(tester, c, wrong);
    await tapSquare(tester, c, wrong);
    expect(since(), isEmpty);

    // On again: felt again. Off, the menu showed the phone struck through.
    await tester.tap(find.byType(AppMenu));
    await tester.pumpAndSettle();
    expect(vibrationIcon(tester), UiArt.vibrationOff);
    await tester.tap(find.text(words.vibrationLabel), warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(Progress.vibration.value, isTrue);
    expect(since(), <Buzz>[Buzz.tick]);
    expect(tester.takeException(), isNull);
  });
}

/// The name of the drawing the open menu shows beside "Vibration"
/// (APP-UX-018: on and off, as the sound's, 2026-12-04).
String vibrationIcon(WidgetTester tester) => tester
    .widget<UiIcon>(
      find.descendant(
        of: find.ancestor(
          of: find.text(words.vibrationLabel),
          matching: find.byType(CheckedPopupMenuItem<String>),
        ),
        matching: find.byType(UiIcon),
      ),
    )
    .name;

class _Broken implements Buzzer {
  @override
  Future<void> buzz(Buzz buzz) async => throw StateError('no vibrator');
}
