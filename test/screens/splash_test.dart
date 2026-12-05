// The way into the game (owner, 2026-12-04, input/problem71: "there is a
// period when the screen appears 3 blank boxes when the modes are supposed
// to be ... maybe a splash screen"; APP-UX-021): the doors wait for their
// art and for the splash; the splash plays only when its file is there and
// ends exactly once, at the end, on a tap, on a failure or at its watchdog.
// The watchdog's and the slack's lessons are amethyst's
// (test/screens/splash_completion_test.dart there).
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/home_screen.dart';
import 'package:ruby/screens/splash_screen.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';

/// A bundle whose list of assets is [assets], or that fails to give one.
class _Bundle extends CachingAssetBundle {
  _Bundle(this.assets);

  final List<String>? assets;

  @override
  Future<ByteData> load(String key) async {
    final list = assets;
    if (list == null || key != 'AssetManifest.bin') {
      throw FlutterError('no $key');
    }
    return const StandardMessageCodec().encodeMessage(<Object?, Object?>{
      for (final a in list)
        a: <Object?>[
          <Object?, Object?>{'asset': a},
        ],
    })!;
  }
}

final Finder _door = find.byKey(const ValueKey<String>('door-detective'));

Future<void> _home(WidgetTester tester) async {
  tester.view.physicalSize = const Size(411, 914);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      builder: (context, child) => SplashOverlay(child: child!),
      home: const HomeScreen(),
    ),
  );
}

void main() {
  setUp(() => Progress.init(MemoryStore()));
  tearDown(() {
    Art.loading.value = false;
    SplashScreen.showing.value = false;
  });

  testWidgets('APP-UX-021 while the art loads the doors are not shown; '
      'they land once it has loaded', (tester) async {
    Art.loading.value = true;
    await _home(tester);
    await tester.pump(const Duration(seconds: 2));
    expect(_door, findsNothing, reason: 'no door before its art');
    expect(_door.hitTestable(), findsNothing);
    Art.loading.value = false;
    await tester.pump();
    expect(_door, findsOneWidget);
    // Landing now: the doors' motion ticks, then rests.
    await tester.pump(const Duration(milliseconds: 50));
    expect(tester.binding.transientCallbackCount, greaterThan(0));
    await tester.pumpAndSettle();
    expect(tester.binding.transientCallbackCount, 0);
  });

  testWidgets('APP-UX-021 the doors wait four seconds for the art at most', (
    tester,
  ) async {
    Art.loading.value = true;
    await _home(tester);
    await tester.pump(HomeScreen.artWait - const Duration(milliseconds: 100));
    expect(_door, findsNothing);
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();
    expect(_door, findsOneWidget);
  });

  testWidgets('APP-UX-021 the doors wait for the splash, and land as it '
      'goes', (tester) async {
    SplashScreen.showing.value = true;
    tester.view.physicalSize = const Size(411, 914);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));
    await tester.pump(const Duration(seconds: 2));
    expect(_door, findsNothing);
    SplashScreen.showing.value = false;
    await tester.pump();
    expect(_door, findsOneWidget);
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(_door).dx, HomeScreen.margin.left);
  });

  testWidgets('APP-UX-021 a splash that cannot play ends at once and fades '
      'out over the main page, whose doors then land', (tester) async {
    SplashScreen.showing.value = true;
    await _home(tester);
    // No video platform in a test: the player fails at once.
    await tester.pump();
    await tester.pump();
    expect(SplashScreen.showing.value, isFalse);
    expect(find.byType(SplashScreen), findsOneWidget, reason: 'fading');
    await tester.pumpAndSettle();
    expect(find.byType(SplashScreen), findsNothing);
    expect(tester.getTopLeft(_door).dx, HomeScreen.margin.left);
    expect(tester.takeException(), isNull);
  });

  testWidgets('APP-UX-021 the splash ends exactly once: a failure, then its '
      'watchdog, then a tap', (tester) async {
    var finished = 0;
    await tester.pumpWidget(
      MaterialApp(home: SplashScreen(onFinished: () => finished++)),
    );
    await tester.pump();
    expect(finished, 1);
    await tester.pump(SplashScreen.ceiling + const Duration(seconds: 1));
    await tester.tap(find.byType(SplashScreen));
    await tester.pump();
    expect(finished, 1);
  });

  test('APP-UX-021 the watchdog outlasts a clip of five seconds and its '
      'first frame, and is not one nobody would wait for', () {
    // The hang itself (initialize never completing) needs a fake video
    // platform, which is not a dependency (as in amethyst).
    expect(SplashScreen.ceiling, greaterThan(const Duration(seconds: 6)));
    expect(
      SplashScreen.ceiling,
      lessThanOrEqualTo(const Duration(seconds: 10)),
    );
  });

  test('APP-UX-021 the end of the video: within the slack of its end, or '
      'stopped after starting; never before it starts', () {
    const total = Duration(seconds: 4);
    bool done(Duration at, {bool playing = true, bool ready = true}) =>
        splashPlaybackFinished(
          isInitialized: ready,
          position: at,
          duration: total,
          isPlaying: playing,
        );
    expect(done(total, playing: false), isTrue);
    expect(done(const Duration(milliseconds: 3900)), isTrue);
    expect(done(const Duration(seconds: 2), playing: false), isTrue);
    expect(done(const Duration(seconds: 2)), isFalse);
    expect(done(Duration.zero, playing: false), isFalse);
    expect(done(Duration.zero, playing: false, ready: false), isFalse);
    expect(SplashScreen.slack, lessThan(const Duration(milliseconds: 500)));
  });

  test(
    'APP-UX-021 the splash plays only when its file is in the bundle',
    () async {
      expect(await hasSplash(_Bundle(<String>[splashAsset])), isTrue);
      expect(
        await hasSplash(_Bundle(<String>['assets/art/ui/paper.png'])),
        isFalse,
      );
      expect(await hasSplash(_Bundle(null)), isFalse);
      // The game's own bundle has none yet (the video is not made).
      expect(await hasSplash(), isFalse);
    },
  );

  testWidgets('APP-UX-021 the first frame waits for the art, four seconds at '
      'most', (tester) async {
    var held = 0;
    void defer() => held++;
    void allow() => held--;
    final busy = ValueNotifier<bool>(true);
    holdFirstFrame(
      busy,
      most: const Duration(seconds: 1),
      defer: defer,
      allow: allow,
    );
    expect(held, 1);
    busy.value = false;
    expect(held, 0);
    busy.value = true;
    busy.value = false;
    await tester.pump(const Duration(seconds: 2));
    expect(held, 0, reason: 'let go once only');
    // Never held when nothing is loading.
    holdFirstFrame(busy, defer: defer, allow: allow);
    expect(held, 0);
    // A load that never ends is waited for [most] only.
    busy.value = true;
    holdFirstFrame(
      busy,
      most: const Duration(seconds: 1),
      defer: defer,
      allow: allow,
    );
    expect(held, 1);
    await tester.pump(const Duration(seconds: 2));
    expect(held, 0);
    expect(firstFrameWait, const Duration(seconds: 4));
  });
}
