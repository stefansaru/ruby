// Rating and feedback, Share the game, the store's review card and the
// Tutorial first for a new player (owner, 2026-12-19, on the testers'
// report; APP-UX-083 to APP-UX-086).
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/about_card.dart';
import 'package:ruby/screens/app_menu.dart';
import 'package:ruby/screens/feedback_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/review_ask.dart';
import 'package:ruby/services/store.dart';

void main() {
  setUp(() => Progress.init(MemoryStore()));

  /// Stand-ins for the plugins: what was opened, and what the phone says.
  late List<Uri> opened;
  late bool Function(Uri) opens;
  setUp(() {
    opened = <Uri>[];
    opens = (Uri _) => true;
    final versionBefore = readVersion;
    final linkBefore = openLink;
    final phoneBefore = readPhoneModel;
    addTearDown(() {
      readVersion = versionBefore;
      openLink = linkBefore;
      readPhoneModel = phoneBefore;
    });
    readVersion = () async => ('1.2.3', '45');
    readPhoneModel = () async => 'Google Pixel 8 (Android 15, SDK 35)';
    openLink = (Uri uri) async {
      opened.add(uri);
      return opens(uri);
    };
  });

  Future<void> openMenu(WidgetTester tester) async {
    tester.view.physicalSize = const Size(411, 914);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const DetectiveSudokuApp());
    await tester.pumpAndSettle();
    await tester.tap(find.byType(AppMenu));
    await tester.pumpAndSettle();
  }

  Future<void> openPage(WidgetTester tester) async {
    await openMenu(tester);
    await tester.tap(find.text(words.feedbackLabel));
    await tester.pumpAndSettle();
  }

  /// The body of a mailto link, decoded.
  String bodyOf(Uri mail) =>
      Uri.decodeComponent(mail.toString().split('&body=').last);

  testWidgets('APP-UX-083 APP-UX-084 the menu has "Rating and feedback" and '
      '"Share the game" between the glossary and the licences', (tester) async {
    await openMenu(tester);
    final feedback = tester.getRect(find.text('Rating and feedback'));
    final share = tester.getRect(find.text('Share the game'));
    expect(
      feedback.top,
      greaterThan(tester.getRect(find.text(words.glossaryLabel)).top),
    );
    expect(share.top, greaterThan(feedback.top));
    expect(
      tester.getRect(find.text(words.licensesLabel)).top,
      greaterThan(share.top),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('APP-UX-083 the page says the address, the three ticks on, '
      'and "Write an email" opens a mailto with the subject and every '
      'detail', (tester) async {
    await openPage(tester);
    expect(find.byType(FeedbackScreen), findsOneWidget);
    expect(find.text(words.feedbackAsk), findsOneWidget);
    expect(find.text(feedbackAddress), findsOneWidget);
    for (final key in <String>[
      'feedback-version',
      'feedback-phone',
      'feedback-language',
    ]) {
      final tick = find.descendant(
        of: find.byKey(ValueKey<String>(key)),
        matching: find.byType(Checkbox),
      );
      expect(tester.widget<Checkbox>(tick).value, isTrue, reason: key);
    }
    await tester.tap(find.byKey(const ValueKey<String>('feedback-write')));
    await tester.pumpAndSettle();
    expect(opened, hasLength(1));
    final mail = opened.single;
    expect(mail.scheme, 'mailto');
    expect(mail.path, 'hello@jini.solutions');
    expect(
      mail.toString(),
      contains('subject=Ruby%20Detective%20Sudoku%20feedback'),
    );
    expect(mail.toString(), isNot(contains('+')));
    final body = bodyOf(mail);
    expect(body, contains('App version: 1.2.3 (45)'));
    expect(body, contains('Phone model: Google Pixel 8 (Android 15, SDK 35)'));
    expect(body, contains('Language used: English (UK) (en-GB)'));
    expect(tester.takeException(), isNull);
  });

  testWidgets('APP-UX-083 an unticked detail is left out of the email', (
    tester,
  ) async {
    await openPage(tester);
    await tester.tap(find.byKey(const ValueKey<String>('feedback-phone')));
    await tester.tap(find.byKey(const ValueKey<String>('feedback-language')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey<String>('feedback-write')));
    await tester.pumpAndSettle();
    final body = bodyOf(opened.single);
    expect(body, contains('App version: 1.2.3 (45)'));
    expect(body, isNot(contains('Phone model')));
    expect(body, isNot(contains('Language used')));
    // None ticked: no details at all.
    await tester.tap(find.byKey(const ValueKey<String>('feedback-version')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey<String>('feedback-write')));
    await tester.pumpAndSettle();
    expect(bodyOf(opened.last), isEmpty);
  });

  test('APP-UX-083 the email is in the language in use, its code said', () {
    Progress.setLanguage(Language.ro);
    final body = Uri.decodeComponent(
      feedbackMail(
        version: '1.0.0 (1)',
        language: 'Română (ro)',
      ).toString().split('&body=').last,
    );
    expect(body, contains('Versiunea aplicației: 1.0.0 (1)'));
    expect(body, contains('Limba folosită: Română (ro)'));
    expect(body, isNot(contains('Modelul telefonului')));
  });

  testWidgets('APP-UX-083 with no email app the page says so; the address '
      'can be copied', (tester) async {
    opens = (Uri uri) => uri.scheme != 'mailto';
    await openPage(tester);
    await tester.tap(find.byKey(const ValueKey<String>('feedback-write')));
    await tester.pumpAndSettle();
    expect(find.text(words.feedbackNoEmail), findsOneWidget);
    final copied = <Object?>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (MethodCall call) async {
        if (call.method == 'Clipboard.setData') copied.add(call.arguments);
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    await tester.tap(find.byKey(const ValueKey<String>('feedback-copy')));
    await tester.pumpAndSettle();
    expect(find.text(words.feedbackCopied), findsOneWidget);
    expect(copied, <Object?>[
      <String, Object?>{'text': 'hello@jini.solutions'},
    ]);
  });

  testWidgets('APP-UX-083 "Rate the game" opens the Store app, and the web '
      'page when there is none', (tester) async {
    await openPage(tester);
    final rate = find.byKey(const ValueKey<String>('feedback-rate'));
    await tester.ensureVisible(rate);
    await tester.tap(rate);
    await tester.pumpAndSettle();
    expect(opened, <Uri>[storeApp]);
    expect(storeApp.toString(), 'market://details?id=com.jinisolutions.ruby');
    opens = (Uri uri) => uri.scheme != 'market';
    await tester.tap(rate);
    await tester.pumpAndSettle();
    expect(opened.sublist(1), <Uri>[storeApp, storeWeb]);
    expect(
      storeWeb.toString(),
      'https://play.google.com/store/apps/details?id=com.jinisolutions.ruby',
    );
  });

  testWidgets('APP-UX-084 "Share the game" shares the one sentence and the '
      'store link', (tester) async {
    final shared = <String>[];
    final before = shareText;
    addTearDown(() => shareText = before);
    shareText = (String text) async => shared.add(text);
    await openMenu(tester);
    await tester.tap(find.text(words.shareLabel));
    await tester.pumpAndSettle();
    const sentence =
        'Ruby Detective Sudoku, a logic puzzle with a small mystery inside.';
    const link =
        'https://play.google.com/store/apps/details?id=com.jinisolutions.ruby';
    expect(shared, <String>['$sentence\n$link']);
  });

  group('APP-UX-085 the review card', () {
    late int asked;
    late bool available;
    setUp(() {
      asked = 0;
      available = true;
      final availableBefore = ReviewAsk.available;
      final requestBefore = ReviewAsk.request;
      addTearDown(() {
        ReviewAsk.available = availableBefore;
        ReviewAsk.request = requestBefore;
      });
      ReviewAsk.available = () async => available;
      ReviewAsk.request = () async => asked++;
    });

    test(
      'APP-UX-085 asked once at the tenth solved case, and never again',
      () async {
        for (var i = 1; i <= 9; i++) {
          Progress.markSolved('easy-${'$i'.padLeft(3, '0')}');
          expect(await ReviewAsk.leftSolvedCase(), isFalse, reason: '$i');
        }
        expect(asked, 0);
        Progress.markSolved('random-easy-1');
        expect(Progress.solves, 10);
        expect(await ReviewAsk.leftSolvedCase(), isTrue);
        expect(asked, 1);
        expect(Progress.reviewAsked, isTrue);
        Progress.markSolved('easy-011');
        expect(await ReviewAsk.leftSolvedCase(), isFalse);
        expect(asked, 1);
      },
    );

    test('APP-UX-085 lessons and a second solve of a case are not counted; '
        'a book case is, once', () {
      Progress.markSolved('lesson-01');
      Progress.markSolved('easy-001');
      Progress.markSolved('easy-001');
      Progress.markSolved('easy-002', book: '123456');
      Progress.markSolved('easy-002', book: '123456');
      expect(Progress.solves, 2);
    });

    test('APP-UX-085 not asked while the phone cannot show it; asked after '
        'a later solve when it can', () async {
      for (var i = 1; i <= 10; i++) {
        Progress.markSolved('easy-${'$i'.padLeft(3, '0')}');
      }
      available = false;
      expect(await ReviewAsk.leftSolvedCase(), isFalse);
      expect(Progress.reviewAsked, isFalse);
      available = true;
      expect(await ReviewAsk.leftSolvedCase(), isTrue);
      expect(asked, 1);
    });

    test('APP-UX-085 a plugin that fails never stops the game', () async {
      for (var i = 1; i <= 10; i++) {
        Progress.markSolved('easy-${'$i'.padLeft(3, '0')}');
      }
      ReviewAsk.available = () async => throw StateError('no plugin');
      expect(await ReviewAsk.leftSolvedCase(), isFalse);
    });

    test('APP-UX-085 the count starts from the ticks saved before it '
        'existed, and is kept', () {
      final store = MemoryStore()
        ..write('solved.detective', 'easy-001,easy-002')
        ..write('solved.cat', 'cat-easy-001')
        ..write('solved.lessons', 'lesson-01');
      Progress.init(store);
      expect(Progress.solves, 3);
      Progress.markSolved('easy-003');
      Progress.init(store);
      expect(Progress.solves, 4);
    });
  });

  test('APP-UX-086 a player is new to a mode until a tab of it is saved, a '
      'case of it is solved or a lesson is solved', () {
    expect(Progress.isNewIn(Mode.cat), isTrue);
    Progress.setLastTab(Mode.cat, 'easy');
    expect(Progress.isNewIn(Mode.cat), isFalse);
    Progress.init(MemoryStore());
    Progress.setMode(Mode.detective);
    Progress.markSolved('easy-001');
    expect(Progress.isNewIn(Mode.detective), isFalse);
    expect(Progress.isNewIn(Mode.cat), isTrue);
    Progress.markSolved('lesson-01');
    expect(Progress.isNewIn(Mode.cat), isFalse);
  });
}
