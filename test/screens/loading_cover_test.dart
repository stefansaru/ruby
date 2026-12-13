// "Loading…" over the main page while the drawings load on a first start
// (owner, 2026-12-13 evening, output/scratch/more83/e_first_start.png),
// with a loader held back by the test.
import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/engine/lang/lang.dart' show dropTestWordings;
import 'package:ruby/engine/wording.dart';
import 'package:ruby/main.dart';
import 'package:ruby/screens/home_screen.dart';
import 'package:ruby/screens/loading_cover.dart';
import 'package:ruby/services/progress.dart';
import 'package:ruby/services/store.dart';
import 'package:ruby/widgets/art.dart';

import '../support/languages.dart';

/// A bundle whose list of assets comes when [list] is completed: an empty
/// list (no drawings), as slow as the test wants.
class _SlowBundle extends CachingAssetBundle {
  final Completer<void> list = Completer<void>();

  @override
  Future<ByteData> load(String key) async {
    await list.future;
    if (key == 'AssetManifest.bin') {
      return const StandardMessageCodec().encodeMessage(<Object?, Object?>{})!;
    }
    throw FlutterError('no $key');
  }
}

void main() {
  tearDown(() {
    dropTestWordings();
    Art.loaded.value = null;
    Art.loading.value = false;
  });

  testWidgets('APP-UX-021 a slow first start shows "Loading…" until the art '
      'has loaded, then the main page; taps do not reach it meanwhile', (
    tester,
  ) async {
    Progress.init(MemoryStore());
    speak(Language.enGb);
    final bundle = _SlowBundle();
    late Future<void> loading;
    await tester.runAsync(() async {
      loading = Art.load(bundle);
    });
    expect(Art.loading.value, isTrue);
    await tester.pumpWidget(const DetectiveSudokuApp());
    await tester.pump();
    expect(find.text('Loading…'), findsOneWidget);
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(
      find.byWidgetPredicate((w) => w is AbsorbPointer && w.absorbing),
      findsWidgets,
    );
    await tester.runAsync(() async {
      bundle.list.complete();
      await loading;
    });
    expect(Art.loading.value, isFalse);
    await tester.pump();
    expect(find.text('Loading…'), findsNothing);
    expect(find.byType(HomeScreen), findsOneWidget);
  });

  testWidgets('APP-UX-021 a load that hangs never wedges the start: the '
      'cover goes after LoadingCover.most', (tester) async {
    Progress.init(MemoryStore());
    speak(Language.enGb);
    Art.loading.value = true;
    await tester.pumpWidget(const DetectiveSudokuApp());
    await tester.pump();
    expect(find.text('Loading…'), findsOneWidget);
    await tester.pump(LoadingCover.most);
    expect(find.text('Loading…'), findsNothing);
  });

  testWidgets('APP-UX-021 a start whose art is ready at once never shows it', (
    tester,
  ) async {
    Progress.init(MemoryStore());
    speak(Language.enGb);
    await tester.runAsync(Art.load);
    await tester.pumpWidget(const DetectiveSudokuApp());
    await tester.pump();
    expect(find.text('Loading…'), findsNothing);
  });

  test('APP-UX-021 every language has its word for it', () {
    for (final language in Language.values) {
      speak(language);
      expect(words.loadingArt, endsWith('…'), reason: language.code);
    }
    speak(Language.enGb);
    expect(words.loadingArt, 'Loading…');
  });
}
