// The app icon (APP-AST-005): the question mark and the ruby, made by
// tool/cut_icon.py for Android, iOS, the web and the store. Reads the PNG
// files themselves (header, and the pixels of the adaptive foreground) with
// dart:io's zlib, so no image package is needed.
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';

const String res = 'android/app/src/main/res';
const Map<String, double> density = <String, double>{
  'mdpi': 1,
  'hdpi': 1.5,
  'xhdpi': 2,
  'xxhdpi': 3,
  'xxxhdpi': 4,
};

/// Width, height and PNG colour type (2 RGB, 6 RGBA) of [path].
(int, int, int) header(String path) {
  final b = File(path).readAsBytesSync();
  final d = ByteData.sublistView(b);
  expect(b.sublist(12, 16), ascii.encode('IHDR'), reason: '$path is not a PNG');
  return (d.getUint32(16), d.getUint32(20), b[25]);
}

/// The alpha of every pixel of an 8-bit RGBA PNG that is not interlaced,
/// row by row.
List<Uint8List> alphaOf(String path) {
  final b = File(path).readAsBytesSync();
  final d = ByteData.sublistView(b);
  final (w, h, type) = header(path);
  expect(type, 6, reason: '$path: RGBA expected');
  expect(b[24], 8, reason: '$path: 8 bits a channel expected');
  expect(b[28], 0, reason: '$path: not interlaced expected');
  final data = BytesBuilder();
  var at = 8;
  while (at < b.length) {
    final len = d.getUint32(at);
    final kind = ascii.decode(b.sublist(at + 4, at + 8));
    if (kind == 'IDAT') data.add(b.sublist(at + 8, at + 8 + len));
    at += 12 + len;
  }
  final raw = ZLibCodec().decode(data.takeBytes());
  const bpp = 4;
  final stride = w * bpp;
  var prev = Uint8List(stride);
  final rows = <Uint8List>[];
  for (var y = 0; y < h; y++) {
    final filter = raw[y * (stride + 1)];
    final line = Uint8List.fromList(
      raw.sublist(y * (stride + 1) + 1, (y + 1) * (stride + 1)),
    );
    for (var x = 0; x < stride; x++) {
      final a = x >= bpp ? line[x - bpp] : 0;
      final up = prev[x];
      final c = x >= bpp ? prev[x - bpp] : 0;
      final add = switch (filter) {
        0 => 0,
        1 => a,
        2 => up,
        3 => (a + up) >> 1,
        4 => paeth(a, up, c),
        _ => throw StateError('$path: filter $filter'),
      };
      line[x] = (line[x] + add) & 0xff;
    }
    rows.add(
      Uint8List.fromList(<int>[for (var x = 3; x < stride; x += 4) line[x]]),
    );
    prev = line;
  }
  return rows;
}

int paeth(int a, int b, int c) {
  final p = a + b - c;
  final pa = (p - a).abs();
  final pb = (p - b).abs();
  final pc = (p - c).abs();
  if (pa <= pb && pa <= pc) return a;
  return pb <= pc ? b : c;
}

void main() {
  test('APP-AST-005 every Android density has its legacy icon and its '
      'adaptive foreground, on a white background', () {
    density.forEach((String name, double k) {
      final legacy = header('$res/mipmap-$name/ic_launcher.png');
      expect((legacy.$1, legacy.$2), ((48 * k).round(), (48 * k).round()));
      final fg = header('$res/drawable-$name/ic_launcher_foreground.png');
      expect((fg.$1, fg.$2), ((108 * k).round(), (108 * k).round()));
      expect(fg.$3, 6, reason: 'the foreground is transparent round the mark');
    });
    final xml = File('$res/mipmap-anydpi-v26/ic_launcher.xml')
        .readAsStringSync();
    expect(xml, contains('@color/ic_launcher_background'));
    expect(xml, contains('@drawable/ic_launcher_foreground'));
    expect(xml, contains('android:inset="16%"'));
    expect(
      File('$res/values/colors.xml').readAsStringSync(),
      contains('<color name="ic_launcher_background">#FFFFFF</color>'),
    );
    expect(
      File('android/app/src/main/AndroidManifest.xml').readAsStringSync(),
      contains('android:icon="@mipmap/ic_launcher"'),
    );
  });

  test('APP-AST-005 the name under the icon is "Ruby" on Android and iOS '
      '(owner, 2026-12-07, problem 128: "Ruby Dete..." was cut)', () {
    expect(
      File('android/app/src/main/AndroidManifest.xml').readAsStringSync(),
      contains('android:label="Ruby"'),
    );
    final plist = File('ios/Runner/Info.plist').readAsStringSync();
    expect(
      RegExp(
        r'<key>CFBundleDisplayName</key>\s*<string>Ruby</string>',
      ).hasMatch(plist),
      isTrue,
    );
  });

  test('APP-AST-005 the adaptive foreground lies inside the 66 dp circle '
      'every launcher mask keeps', () {
    // Drawn 16% inset: the PNG covers the middle 68% of the 108 dp icon.
    for (final name in density.keys) {
      final path = '$res/drawable-$name/ic_launcher_foreground.png';
      final alpha = alphaOf(path);
      final side = alpha.length;
      final perDp = side / (108 * 0.68);
      var far = 0.0;
      for (var y = 0; y < side; y++) {
        for (var x = 0; x < side; x++) {
          if (alpha[y][x] > 40) {
            final dx = x + 0.5 - side / 2;
            final dy = y + 0.5 - side / 2;
            far = math.max(far, math.sqrt(dx * dx + dy * dy));
          }
        }
      }
      expect(far / perDp, lessThanOrEqualTo(33), reason: path);
      // And not shrunk to a speck: it reaches most of the way.
      expect(far / perDp, greaterThan(28), reason: path);
    }
  });

  test('APP-AST-005 the iOS icons have their sizes and no alpha; the web and '
      'store icons have theirs', () {
    const set = 'ios/Runner/Assets.xcassets/AppIcon.appiconset';
    final contents = jsonDecode(
      File('$set/Contents.json').readAsStringSync(),
    ) as Map<String, dynamic>;
    var seen = 0;
    for (final e
        in (contents['images'] as List<dynamic>).cast<Map<String, dynamic>>()) {
      final file = e['filename'] as String?;
      if (file == null) continue;
      final pt = double.parse((e['size'] as String).split('x').first);
      final scale = int.parse((e['scale'] as String).replaceAll('x', ''));
      final (w, h, type) = header('$set/$file');
      expect(
        (w, h),
        ((pt * scale).round(), (pt * scale).round()),
        reason: file,
      );
      expect(type, 2, reason: '$file: no alpha (the App Store refuses it)');
      seen++;
    }
    expect(seen, greaterThan(10));
    for (final side in <int>[192, 512]) {
      for (final f in <String>['Icon-$side', 'Icon-maskable-$side']) {
        final (w, h, _) = header('web/icons/$f.png');
        expect((w, h), (side, side), reason: f);
      }
    }
    final fav = header('web/favicon.png');
    expect((fav.$1, fav.$2), (16, 16));
  });
}
