import 'dart:convert';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../data/christmas.dart';
import '../data/periods.dart';
import '../data/settings.dart';
import '../engine/model.dart';
import '../engine/objects.dart';
import '../engine/wording.dart' show Find, Mode;
import '../theme/mode_look.dart';
import '../theme/recolour.dart';
import 'board_decor.dart' show decorFloorDrawing;
import 'board_life.dart' show floatKinds;
import 'floor_styles.dart' show floorStyleName;
import 'life_frames.dart';
import 'perches.dart';
import 'top_spots.dart';

/// How the drawings of the grid, the pieces and their looks are sampled:
/// the nearest pixel, so their pixels stay hard edged instead of smoothed
/// (owner, 2026-12-04, problem 65: "Yes, crisp"; APP-UX-019). Medium
/// (smoothed) until that day. The screens' icons follow (`UiArt.iconFilter`);
/// the panels already did (`UiArt.panelFilter`).
const ui.FilterQuality artFilter = ui.FilterQuality.none;

/// The drawings of the game, decoded once and handed to the painters.
///
/// Every look-up may answer null: a kind without a drawing, or art that
/// has not been loaded (the tests, a broken bundle). The painters then
/// draw the placeholder shape, so the game never depends on a picture
/// to be playable.
class Art {
  Art(
    Map<String, ui.Image> images, {
    Map<String, PanelInsets> panels = const <String, PanelInsets>{},
    Map<String, Map<String, OrnamentSize>> ornaments =
        const <String, Map<String, OrnamentSize>>{},
    Map<String, ui.Image> tinted = const <String, ui.Image>{},
    Map<ui.Image, ui.Rect> figureBoxes = const <ui.Image, ui.Rect>{},
    Map<ui.Image, List<ui.Image>> frames = const <ui.Image, List<ui.Image>>{},
    Map<ui.Image, ui.Rect> faces = const <ui.Image, ui.Rect>{},
    Map<ui.Image, List<int>> feet = const <ui.Image, List<int>>{},
    Perches? perches,
    Map<String, List<ui.Offset>> topSpots = const <String, List<ui.Offset>>{},
  }) : perches = perches ?? Perches.none(),
       _topSpots = Map<String, List<ui.Offset>>.unmodifiable(topSpots),
       _faces = Map<ui.Image, ui.Rect>.unmodifiable(faces),
       _feet = Map<ui.Image, List<int>>.unmodifiable(feet),
       _frames = Map<ui.Image, List<ui.Image>>.unmodifiable(frames),
       _tinted = Map<String, ui.Image>.unmodifiable(tinted),
       _figureBoxes = Map<ui.Image, ui.Rect>.unmodifiable(figureBoxes),
       _images = Map<String, ui.Image>.unmodifiable(images),
       _panels = Map<String, PanelInsets>.unmodifiable(panels),
       _ornaments = Map<String, Map<String, OrnamentSize>>.unmodifiable(
         ornaments,
       );

  /// "objects/chair", "floors/wood", "people_heads/anna"... to its image.
  final Map<String, ui.Image> _images;

  /// Where the perching critters land on each drawing
  /// (`assets/art/perches.json`, `perches.dart`; owner, 2026-12-13).
  final Perches perches;

  /// The key of [image] ("objects/tree_2"), a frame of a drawing
  /// (`objects/tree_f2`, or one made by code) named as its drawing; null
  /// for an image that is no drawing of the art.
  String? keyOf(Object image) {
    final key = _keys[image] ?? _keys[_frameOf[image]];
    return key?.replaceFirst(_frameSuffix, '');
  }

  static final RegExp _frameSuffix = RegExp(r'_f\d+$');

  late final Map<Object, String> _keys = <Object, String>{
    for (final MapEntry(key: key, value: image) in _images.entries) image: key,
  };

  late final Map<Object, ui.Image> _frameOf = <Object, ui.Image>{
    for (final MapEntry(key: drawing, value: frames) in _frames.entries)
      for (final frame in frames) frame: drawing,
  };

  /// The nine-slice insets of the panels of the screens, as
  /// `assets/art/ui/panels.json` gives them ("panel_card" to its insets).
  final Map<String, PanelInsets> _panels;

  /// The ornaments of each mode that may be laid, by the mode's name and
  /// the ornament's ("christmas" to "lights" to its size): what the
  /// `ornaments.json` beside them lists (docs/Art.md 12.16). A drawing in
  /// the folder that the file does not list (a rejected one) is never laid.
  final Map<String, Map<String, OrnamentSize>> _ornaments;

  /// The panels of the kit recoloured for a mode (APP-UX-015; owner,
  /// 2026-12-03): `panel_bar@cat` is `panel_bar` in the cats' colours,
  /// `panel_bar@` in the detective's. Made by [load] from
  /// [ModeLook.tints].
  final Map<String, ui.Image> _tinted;

  /// The visible part of the drawings of the finds (`things/`, the
  /// Christmas `lost_` ones), as shares of the image (0 to 1 each way):
  /// the box of their pixels at least half opaque. Measured by [load].
  final Map<ui.Image, ui.Rect> _figureBoxes;

  /// The frames the game made of some drawings by changing their own
  /// colours (docs/ArtStyle.md 11; `life_frames.dart`): a flame's three
  /// states, the waterfall's four. The first is the drawing itself.
  final Map<ui.Image, List<ui.Image>> _frames;

  /// The frames of [image] ([_frames]), or null when it has none.
  List<ui.Image>? framesOf(ui.Image image) => _frames[image];

  /// The blink of the head [image]: its drawn frame `<name>_blink.png`
  /// (docs/ArtStyle.md 11 and 13), or null. None is drawn yet (2026-12-11):
  /// the hook the painter will use once they are in the folders.
  ui.Image? blinkOf(ui.Image image) => _blinks[image];

  late final Map<ui.Image, ui.Image> _blinks = <ui.Image, ui.Image>{
    for (final MapEntry(key: key, value: image) in _images.entries)
      if (_images['${key}_blink'] case final ui.Image blink) image: blink,
  };

  /// Whether the drawing [key] gets frames of its own colours, and which:
  /// 'flame' for a fire kind's drawing (`objects/candle`, `_2`, in any
  /// period's folder), 'falls' for the waterfall's; null for none. The
  /// water floor has none since 2026-12-11 (owner: "There is no need to
  /// blink the water"; calm waves drift on it, `floor_paint.dart`).
  static String? framesKind(String key) {
    final parts = key.split('/');
    if (parts.length < 2) return null;
    final folder = parts[parts.length - 2];
    final name = parts.last;
    if (folder != 'objects') return null;
    final base = name.replaceFirst(RegExp(r'_\d+$'), '');
    if (base == 'waterfall') return 'falls';
    return fireArt.contains(base) ? 'flame' : null;
  }

  /// The file names of the fire kinds' drawings (`board_life.dart`,
  /// `fireKinds`), every light kind among them since 2026-12-14.
  static const Set<String> fireArt = <String>{
    'fireplace',
    'campfire',
    'candle',
    'lantern',
    'stove',
    'bread_oven',
    'street_lamp',
    'floor_lamp',
    'reading_lamp',
    'fir_tree',
  };

  /// The visible part of the find's drawing [image] as shares of its width
  /// and height, or null when it was not measured (APP-GAM-016, owner
  /// 2026-12-04, problem 75: the glass fits the find by what shows of it).
  ui.Rect? figureBox(ui.Image image) => _figureBoxes[image];

  /// The top surface of a blank table's drawing [image] ([topFaceOf]), as
  /// shares of its width and height, or null when it was not measured
  /// (the tops are laid on it, the second phone review of 2026-12-11).
  ui.Rect? topFace(ui.Image image) => _faces[image];
  final Map<ui.Image, ui.Rect> _faces;

  /// Where the tops stand on the blank table's drawing [image]
  /// (`assets/art/top_spots.json`, `top_spots.dart`; owner, 2026-12-13), as
  /// shares of its width and height, or null when it has none.
  List<ui.Offset>? topSpots(ui.Image image) {
    final key = keyOf(image);
    final spots = key == null ? null : _topSpots[key];
    if (spots == null) return null;
    return <ui.Offset>[
      for (final s in spots) ui.Offset(s.dx / image.width, s.dy / image.height),
    ];
  }

  /// The top spots by drawing key, in art pixels ([topSpots]).
  final Map<String, List<ui.Offset>> _topSpots;

  /// Where a cornered drawing [image] stands, column by column of its
  /// pixels: the row under its lowest opaque pixel there, or -1 where the
  /// column is clear ([feetOf]); null when it was not measured. Each arm
  /// of an L casts its shadow from its own foot (the second phone review
  /// of 2026-12-11: "the shadow of the hedge looks off").
  List<int>? feet(ui.Image image) => _feet[image];
  final Map<ui.Image, List<int>> _feet;

  /// The name of an L drawing (`wide/hedge_ne1`, `..._se2_blank`).
  static final RegExp _ell = RegExp(r'_(ne|nw|se|sw)\d+(_blank)?$');

  /// Whether [load] measures the visible box of the drawing [key]: a
  /// find's ([isFindDrawing]), a blank table's, a top's, a plank bridge's
  /// and a float's (where its reflection starts: the second phone review
  /// of 2026-12-11, "objects (boat) should have a reflection in the
  /// water").
  static bool isMeasured(String key) {
    if (isFindDrawing(key) || key.endsWith(blankSuffix)) return true;
    if (key.startsWith('tops/') || key.contains('/tops/')) return true;
    // The L drawings: laid so that what shows of them reaches the top of
    // their squares (owner, 2026-12-14, input/kitchen_L_offset.png).
    if (key.startsWith('wide/') && _ell.hasMatch(key)) return true;
    if (key.startsWith('wide/snow_bank')) return true;
    // The heads: what may cover a head is measured on what shows of it
    // (docs/Borders.md 12, capped at a quarter).
    if (key.contains('_heads/')) return true;
    final name = key.split('/').last;
    return name.startsWith('plank_bridge') ||
        floatKinds.any((String k) => name.startsWith(artName(k)));
  }

  /// Whether the drawing [key] (`things/feather_toy`) is a find's, whose
  /// visible box [load] measures ([figureBox]).
  static bool isFindDrawing(String key) =>
      key.startsWith('things/') || key.startsWith('christmas/lost_');

  /// Which panel's face a panel's colours are measured from: a pressed
  /// button's from the raised one, so that it stays darker in every mode.
  static const Map<String, String> tintReference = <String, String>{
    'panel_button_pressed': 'panel_button',
  };

  /// The panels with a rim lighter than their face (the bar's wooden
  /// frame), measured half way down their top border.
  static const Set<String> rimmed = <String>{'panel_bar'};

  /// Where the insets of the panels are written (docs/Art.md 12.10).
  static const String panelsFile = '${_root}ui/panels.json';

  /// Where the perching critters land on each drawing (`perches.dart`).
  static const String perchesFile = '${_root}perches.json';

  /// Where the tops stand on each blank table's drawing (`top_spots.dart`).
  static const String topSpotsFile = '${_root}top_spots.json';

  /// Where the ornaments of a mode and their list are
  /// (`assets/art/ui/ornaments/<mode>/ornaments.json`; APP-UX-015).
  static final RegExp ornamentsFile = RegExp(
    r'^assets/art/ui/ornaments/([a-z_]+)/ornaments\.json$',
  );

  /// The loaded art, or null until [load] has finished.
  static final ValueNotifier<Art?> loaded = ValueNotifier<Art?>(null);

  /// True while [load] is reading the drawings, from its first line to its
  /// end, loaded or failed: the main page holds its doors back meanwhile
  /// (owner, 2026-12-04, problem 71: "3 blank boxes"; APP-UX-021).
  static final ValueNotifier<bool> loading = ValueNotifier<bool>(false);

  static const String _root = 'assets/art/';

  /// Reads every image under `assets/art/`. A failure to read the list
  /// of assets leaves [loaded] as it was: the game goes on with placeholder
  /// shapes. One file that cannot be read or decoded is left out alone, and
  /// whatever asks for it gets null and draws what the game drew before; a
  /// measure made from the drawings that fails is left out alone too
  /// (2026-12-13, stage 5: a missing or broken asset never throws).
  static Future<void> load([AssetBundle? from]) async {
    final bundle = from ?? rootBundle;
    loading.value = true;
    try {
      final manifest = await AssetManifest.loadFromAssetBundle(bundle);
      final images = <String, ui.Image>{};
      var panels = const <String, PanelInsets>{};
      Perches? perches;
      var topSpots = const <String, List<ui.Offset>>{};
      final ornaments = <String, Map<String, OrnamentSize>>{};
      final drawings = <String>[];
      for (final path in manifest.listAssets()) {
        try {
          if (path == panelsFile) {
            panels = readPanels(await bundle.loadString(path));
            continue;
          }
          if (path == perchesFile) {
            perches = Perches.read(await bundle.loadString(path));
            continue;
          }
          if (path == topSpotsFile) {
            topSpots = readTopSpots(await bundle.loadString(path));
            continue;
          }
          final listed = ornamentsFile.firstMatch(path);
          if (listed != null) {
            ornaments[listed.group(1)!] = readOrnaments(
              await bundle.loadString(path),
            );
            continue;
          }
        } on Object catch (e) {
          debugPrint('the list $path could not be read: $e');
          continue;
        }
        if (path.startsWith(_root) && path.endsWith('.png')) drawings.add(path);
      }
      // A few drawings read and decoded at a time, kept in the list's
      // order (2026-12-13, stage 5: one after the other held the main page
      // back for longer than its art wait on a slow phone).
      for (var at = 0; at < drawings.length; at += loadBatch) {
        final batch = drawings.skip(at).take(loadBatch).toList();
        final read = await Future.wait(<Future<ui.Image?>>[
          for (final path in batch) _decode(bundle, path),
        ]);
        for (final (i, path) in batch.indexed) {
          if (read[i] case final ui.Image image) {
            images[path.substring(_root.length, path.length - 4)] = image;
          }
        }
      }
      loaded.value = Art(
        images,
        panels: panels,
        ornaments: ornaments,
        tinted: await _orNone(
          'the tinted panels',
          () => _derive(images, panels),
        ),
        figureBoxes: await _orNone(
          'the figure boxes',
          () => _figureBoxesOf(images),
        ),
        faces: await _orNone('the table tops', () => _facesOf(images)),
        feet: await _orNone('the feet', () => _feetOf(images)),
        frames: await _orNone('the frames', () => _framesOf(images)),
        perches: perches,
        topSpots: topSpots,
      );
      Perches.source = () => Art.loaded.value?.perches;
    } on Object catch (e) {
      debugPrint('the art could not be loaded: $e');
    } finally {
      loading.value = false;
    }
  }

  /// How many drawings [load] reads and decodes at once.
  static const int loadBatch = 16;

  /// The drawing at [path] of [bundle], or null when it cannot be read or
  /// decoded: the game then draws what it drew before.
  static Future<ui.Image?> _decode(AssetBundle bundle, String path) async {
    try {
      final data = await bundle.load(path);
      final codec = await ui.instantiateImageCodec(data.buffer.asUint8List());
      final frame = await codec.getNextFrame();
      codec.dispose();
      return frame.image;
    } on Object catch (e) {
      debugPrint('the drawing $path could not be loaded: $e');
      return null;
    }
  }

  /// What [make] measures from the drawings, or nothing when it fails:
  /// the drawings themselves still load ([load]).
  static Future<Map<K, V>> _orNone<K, V>(
    String what,
    Future<Map<K, V>> Function() make,
  ) async {
    try {
      return await make();
    } on Object catch (e) {
      debugPrint('$what could not be made: $e');
      return <K, V>{};
    }
  }

  /// The visible boxes of the finds' drawings ([figureBox]).
  static Future<Map<ui.Image, ui.Rect>> _figureBoxesOf(
    Map<String, ui.Image> images,
  ) async {
    final out = <ui.Image, ui.Rect>{};
    for (final MapEntry(key: key, value: image) in images.entries) {
      if (!isMeasured(key)) continue;
      final data = await image.toByteData(
        format: ui.ImageByteFormat.rawStraightRgba,
      );
      if (data == null) continue;
      final box = opaqueBoxOf(
        data.buffer.asUint8List(),
        image.width,
        image.height,
      );
      if (box == null) continue;
      out[image] = ui.Rect.fromLTRB(
        box.left / image.width,
        box.top / image.height,
        box.right / image.width,
        box.bottom / image.height,
      );
    }
    return out;
  }

  /// The feet of the cornered drawings ([feet]).
  static Future<Map<ui.Image, List<int>>> _feetOf(
    Map<String, ui.Image> images,
  ) async {
    final out = <ui.Image, List<int>>{};
    for (final MapEntry(key: key, value: image) in images.entries) {
      if (!key.contains('wide/') || elbowOf(key) == null) continue;
      final data = await image.toByteData(
        format: ui.ImageByteFormat.rawStraightRgba,
      );
      if (data == null) continue;
      out[image] = feetOf(data.buffer.asUint8List(), image.width);
    }
    return out;
  }

  /// The top surfaces of the blank tables' drawings ([topFace]).
  static Future<Map<ui.Image, ui.Rect>> _facesOf(
    Map<String, ui.Image> images,
  ) async {
    final out = <ui.Image, ui.Rect>{};
    for (final MapEntry(key: key, value: image) in images.entries) {
      if (!key.endsWith(blankSuffix)) continue;
      final data = await image.toByteData(
        format: ui.ImageByteFormat.rawStraightRgba,
      );
      if (data == null) continue;
      final face = topFaceOf(
        data.buffer.asUint8List(),
        image.width,
        image.height,
        elbowOf(key),
      );
      if (face == null) continue;
      final (l, t, r, b) = face;
      out[image] = ui.Rect.fromLTRB(
        l / image.width,
        t / image.height,
        r / image.width,
        b / image.height,
      );
    }
    return out;
  }

  /// The frames of the flames and the waterfall ([framesOf]), made once at
  /// load: a dozen small drawings.
  static Future<Map<ui.Image, List<ui.Image>>> _framesOf(
    Map<String, ui.Image> images,
  ) async {
    final out = <ui.Image, List<ui.Image>>{};
    for (final MapEntry(key: key, value: image) in images.entries) {
      final kind = framesKind(key);
      if (kind == null) continue;
      final data = await image.toByteData(
        format: ui.ImageByteFormat.rawStraightRgba,
      );
      if (data == null) continue;
      final rgba = data.buffer.asUint8List();
      final made = kind == 'flame'
          ? lightFrames(rgba, image.width)
          : fallFrames(rgba, image.width);
      if (made == null) continue;
      out[image] = <ui.Image>[
        image,
        for (final bytes in made.skip(1))
          await _imageOf(bytes, image.width, image.height),
      ];
    }
    return out;
  }

  /// What [load] makes from the drawings: the panels in each mode's
  /// colours.
  static Future<Map<String, ui.Image>> _derive(
    Map<String, ui.Image> images,
    Map<String, PanelInsets> panels,
  ) async {
    final pixels = <String, (Uint8List, int, int)>{};
    Future<(Uint8List, int, int)?> read(String name) async {
      final known = pixels[name];
      if (known != null) return known;
      final image = images['ui/$name'];
      if (image == null) return null;
      final data = await image.toByteData(
        format: ui.ImageByteFormat.rawStraightRgba,
      );
      if (data == null) return null;
      return pixels[name] = (
        data.buffer.asUint8List(),
        image.width,
        image.height,
      );
    }

    int at((Uint8List, int, int) p, int x, int y) {
      final (bytes, w, _) = p;
      final i = (y * w + x) * 4;
      return 0xFF000000 | (bytes[i] << 16) | (bytes[i + 1] << 8) | bytes[i + 2];
    }

    final tinted = <String, ui.Image>{};
    for (final look in ModeLook.all) {
      for (final MapEntry(key: name, value: tint) in look.tints.entries) {
        final own = await read(name);
        final ref = await read(tintReference[name] ?? name);
        final insets = panels[name];
        if (own == null || ref == null || insets == null) continue;
        final (_, rw, rh) = ref;
        final rim = rimmed.contains(name)
            ? at(own, own.$2 ~/ 2, (insets.top / 2).floor())
            : null;
        final bytes = recolour(
          own.$1,
          face: at(ref, rw ~/ 2, rh ~/ 2),
          faceTo: tint.face.toARGB32(),
          rim: rim,
          rimTo: tint.rim?.toARGB32(),
        );
        tinted['$name@${look.name}'] = await _imageOf(bytes, own.$2, own.$3);
      }
      // A panel whose frame is the coloured part (the selected card's
      // red): its frame's hue, measured half way into its left border.
      for (final MapEntry(key: name, value: to) in look.frames.entries) {
        final own = await read(name);
        final insets = panels[name];
        if (own == null || insets == null) continue;
        final bytes = recolourHue(
          own.$1,
          from: at(own, (insets.left / 2).floor(), own.$3 ~/ 2),
          to: to.toARGB32(),
        );
        tinted['$name@${look.name}'] = await _imageOf(bytes, own.$2, own.$3);
      }
    }
    return tinted;
  }

  static Future<ui.Image> _imageOf(
    Uint8List rgba,
    int width,
    int height,
  ) async {
    final buffer = await ui.ImmutableBuffer.fromUint8List(rgba);
    final descriptor = ui.ImageDescriptor.raw(
      buffer,
      width: width,
      height: height,
      pixelFormat: ui.PixelFormat.rgba8888,
    );
    final codec = await descriptor.instantiateCodec();
    final frame = await codec.getNextFrame();
    descriptor.dispose();
    buffer.dispose();
    return frame.image;
  }

  int get count => _images.length;

  /// Any drawing by its path under `assets/art/` without `.png`
  /// (`people_heads/anna`), or null when it is not drawn: for a picture
  /// that is not a piece of a case (the heads on the doors of the main
  /// page, APP-UX-017).
  ui.Image? drawing(String key) => _images[key];

  /// A drawing of the screens themselves (`assets/art/ui/<name>.png`): an
  /// icon, a mark, a panel, the magnifying glass. Null while it is not
  /// drawn: whoever asks then draws what the game drew before. The names
  /// are in `ui_art.dart` (APP-UX-012).
  ui.Image? ui_(String name) => _images['ui/$name'];

  /// A nine-slice panel of the screens: its image with its insets, or null
  /// when either is missing (then the caller draws what it drew before).
  (ui.Image, PanelInsets)? panel(String name) {
    final image = _images['ui/$name'];
    final insets = _panels[name];
    if (image == null || insets == null) return null;
    return (image, insets);
  }

  /// The drawing [name] of the kit as mode [mode] has it: its own,
  /// `<name>_<mode>`, when there is one, else the one of every mode
  /// (APP-UX-015). [mode] '' is the detective, who has the kit as it is.
  ui.Image? uiOf(String name, String mode) =>
      (mode.isEmpty ? null : ui_('${name}_$mode')) ?? ui_(name);

  /// The panel [name] as mode [mode] has it, as [uiOf] does for a drawing:
  /// its own drawing `<name>_<mode>` when there is one, else the kit's in
  /// the mode's colours when the mode recolours it (APP-UX-015), else the
  /// kit's.
  (ui.Image, PanelInsets)? panelOf(String name, String mode) {
    final own = mode.isEmpty ? null : panel('${name}_$mode');
    if (own != null) return own;
    final kit = panel(name);
    final tinted = _tinted['$name@$mode'];
    if (kit == null || tinted == null) return kit;
    return (tinted, kit.$2);
  }

  /// The ornament [name] of mode [mode] with its size, or null when it is
  /// not drawn or not listed in the mode's `ornaments.json`.
  (ui.Image, OrnamentSize)? ornament(String mode, String name) {
    final size = _ornaments[mode]?[name];
    final image = _images['ui/ornaments/$mode/$name'];
    if (size == null || image == null) return null;
    return (image, size);
  }

  /// The paper of mode [mode]: `paper_<mode>` of the kit, else the tile
  /// of its ornaments, else the paper of every mode.
  ui.Image? paperOf(String mode) {
    if (mode.isNotEmpty) {
      final own = ui_('paper_$mode');
      if (own != null) return own;
      final tile = ornament(mode, 'paper');
      if (tile != null && tile.$2.tile) return tile.$1;
    }
    return ui_('paper');
  }

  /// The drawing [key] (`objects/car`) as a place of [period] has it: its
  /// period's own, `<period>/<key>` (`vintage/objects/car`), where that is
  /// drawn, else the shared one (owner, 2026-12-11: a folder per period,
  /// what no period changes drawn once; docs/Art.md 12.65). [period] null
  /// asks for the shared drawing only.
  ui.Image? inPeriod(String key, Period? period) =>
      (period == null ? null : _images['${period.name}/$key']) ?? _images[key];

  /// Whether [inPeriod] finds a drawing for [key].
  bool _drawnIn(String key, Period? period) => inPeriod(key, period) != null;

  /// The floor of an area, by the area's name and the id of its place
  /// ([setting]: the Camp's Field is grass, the Farm's soil); the drawing
  /// of the place's period where there is one ([periodOf]).
  /// The dunes' areas take their rippled drawing where it is there
  /// ([decorFloorDrawing], owner 2026-12-13), their floor still sand.
  ///
  /// [style] (from `floorStyles`, floor_styles.dart) asks for another
  /// drawing of the same floor, `floors/wood_2`, so that two areas side by
  /// side on one floor do not look as one (owner, 2026-12-14); where that
  /// drawing is not there, the floor's own.
  ui.Image? floor(String area, [String? setting, int style = 0]) {
    final period = setting == null ? null : periodOf(setting);
    final own = decorFloorDrawing[area];
    final floor = floorOf(area, setting);
    return (own == null ? null : inPeriod('floors/$own', period)) ??
        (style > 0 && floor != null
            ? inPeriod('floors/${floorStyleName(floor, style)}', period)
            : null) ??
        inPeriod('floors/$floor', period);
  }

  /// How many times the floor of [area] is repeated along a square's side.
  int floorRepeat(String area, [String? setting]) =>
      denseFloors.contains(floorOf(area, setting)) ? 3 : 1;

  /// A one-square object, a door or a window. [variant] 1 asks for the
  /// second drawing, `objects/<name>_2` (owner, 2026-12-01: "two objects of
  /// the same kind side by side ... drawn in different variants so they
  /// read as two things"; APP-UX-013); where it is not drawn, the one
  /// drawing there is. The glossary and the books' lists show variant 0.
  /// [period]: the period of the place it stands in, whose own drawing
  /// wins ([inPeriod]); null for the shared drawing only.
  ///
  /// [style] (from [areaStyleOf]) names the drawings of the area it stands
  /// in, `objects/<name>_<style>` and `_<style>_2`, taken where drawn;
  /// elsewhere the kind's own drawings.
  ui.Image? object(
    String kind, [
    int variant = 0,
    Period? period,
    String? style,
  ]) => inPeriod(objectName(kind, variant, period, style), period);

  /// The drawing of the plank bridge on [cell] of [c] (GEN-094): the one
  /// that runs left to right where its banks are left and right of it (the
  /// stream runs down), else the one that runs top to bottom; the snowy
  /// pair where its water is ice. Null when the drawing is not there. The
  /// period's own where the case's place has one ([inPeriod]).
  ui.Image? plankBridge(CaseDef c, int cell) =>
      inPeriod(plankBridgeName(c, cell), periodOf(c.setting));

  /// A thing laid on a blank table (`tops/<name>`, `table_tops.dart`), the
  /// period's own where [period] has one. The board lays it on the blank
  /// drawing of a table kind ([blank], [longBlank]; TODO 332, owner
  /// 2026-12-11: "leave the table empty and generate the plates to be
  /// placed on top of the generic table").
  ui.Image? top(String name, [Period? period]) =>
      inPeriod('tops/$name', period);

  /// What ends the name of a blank table's drawing.
  static const String blankSuffix = '_blank';

  /// The blank drawing of the one-square table kind [kind]
  /// (`objects/<name>_blank`), the period's own where it has one; null
  /// when it is not drawn.
  /// [style] as for [object]: the area's own blank,
  /// `objects/<name>_<style>_blank`, where drawn.
  /// An area's blanks follow [variant] as [objectName] does (`_2_blank`
  /// for an odd one, where drawn), so two side by side differ (APP-UX-013).
  ui.Image? blank(
    String kind, [
    Period? period,
    String? style,
    int variant = 0,
  ]) => inPeriod(blankName(kind, period, style, variant), period);

  /// The name of the drawing [blank] shows.
  String blankName(
    String kind, [
    Period? period,
    String? style,
    int variant = 0,
  ]) {
    final styled = 'objects/${artName(kind)}_$style';
    if (style == null || !_drawnIn('$styled$blankSuffix', period)) {
      return 'objects/${artName(kind)}$blankSuffix';
    }
    final second = '${styled}_2$blankSuffix';
    return variant.isOdd && _drawnIn(second, period)
        ? second
        : '$styled$blankSuffix';
  }

  /// The blank drawing of the long or cornered table kind [kind] lying
  /// [way]: its own for the way (`wide/<name>_<way>1_blank`) laid as it is,
  /// else the first way's (`_h1_blank` lying across, `_ne1_blank` with its
  /// empty quarter top right) turned to it, as [long] turns a first
  /// drawing. Null when neither is drawn.
  ///
  /// [style] (from [areaStyleOf]): the area's own blank of the way,
  /// `wide/<name>_<style>_<way>1_blank`, where drawn (the market's trestle
  /// table, the bank's corner desk; 2026-12-18); elsewhere the kind's.
  LongArt? longBlank(String kind, Lie way, [Period? period, String? style]) {
    final styled = 'wide/${artName(kind)}_${style}_${way.name}1$blankSuffix';
    if (style != null && _drawnIn(styled, period)) {
      return LongArt(inPeriod(styled, period)!, 0, name: styled);
    }
    final base = 'wide/${artName(kind)}';
    final own = '${base}_${way.name}1$blankSuffix';
    if (_drawnIn(own, period)) {
      return LongArt(inPeriod(own, period)!, 0, name: own);
    }
    final first = '${base}_${way.corner ? 'ne' : 'h'}1$blankSuffix';
    final image = inPeriod(first, period);
    return image == null ? null : LongArt(image, way.turns, name: first);
  }

  /// The drawing of the engine's nose whose squares include [cell] of [c]
  /// (GEN-100): two squares wide across the engine's front line since
  /// 2026-12-12, the one that heads away from its cab, the engine's other
  /// line (`wide/train_nose_n` heads up and `_s` down, 64 x 32; `_e` right
  /// and `_w` left, 32 x 64), the period's own where the place has one (the
  /// steam front of the Steam Train, the snowy one of the Snow Train). Null
  /// when not drawn.
  ui.Image? trainNose(CaseDef c, int cell) =>
      inPeriod(trainNoseName(c, cell), periodOf(c.setting));

  /// The name of the drawing [trainNose] shows: it heads away from the
  /// square of its area beside it that is no part of the nose.
  static String trainNoseName(CaseDef c, int cell) {
    final x = c.cells[cell];
    bool nose(int i) =>
        c.cells[i].kind == x.kind && c.cells[i].instance == x.instance;
    var way = 'n';
    for (final (side, name) in const <(Side, String)>[
      (Side.south, 'n'),
      (Side.north, 's'),
      (Side.west, 'e'),
      (Side.east, 'w'),
    ]) {
      final n = c.neighbor(cell, side);
      if (n >= 0 && c.cells[n].area == x.area && !nose(n)) way = name;
    }
    return 'wide/train_nose_$way';
  }

  /// The name of the drawing [plankBridge] shows.
  String plankBridgeName(CaseDef c, int cell) {
    final x = c.cells[cell];
    final w = c.neighbor(cell, Side.west);
    final e = c.neighbor(cell, Side.east);
    bool bank(int n) => n >= 0 && c.cells[n].area != x.area;
    final across = bank(w) && bank(e);
    final snow = floorOf(c.areas[x.area].name, c.setting) == 'ice';
    return 'objects/plank_bridge${snow ? '_snow' : ''}_${across ? 'h' : 'v'}';
  }

  /// The name of the drawing [object] shows for [kind] and [variant]:
  /// `objects/<name>_<variant + 1>` where it is drawn (`_2` for variant 1,
  /// `_3` for variant 2, [oneSquareDrawings]), else, as before 2026-12-04,
  /// `objects/<name>_2` for an odd variant where it is drawn, else
  /// `objects/<name>`. Which way it faces depends on it (APP-UX-016).
  /// The name is the shared one, without the period's folder, whichever
  /// folder [period] finds it in: a period's drawing faces as the shared
  /// one of its name does.
  ///
  /// [style] (from [areaStyleOf]): `objects/<name>_<style>` and its
  /// `_2` where the area's own first drawing is drawn, numbered as above.
  String objectName(
    String kind, [
    int variant = 0,
    Period? period,
    String? style,
  ]) {
    final styled = 'objects/${artName(kind)}_$style';
    final name = style != null && _drawnIn(styled, period)
        ? styled
        : 'objects/${artName(kind)}';
    // A kind drawn once per way and no longer as one drawing (the plank
    // bridge, `objects/plank_bridge_h` and `_v`; its old drawing left the
    // game on 2026-12-13, owner, input/partB_choices.txt): the one running
    // left to right, the other for an odd variant.
    if (!_drawnIn(name, period) && _drawnIn('${name}_h', period)) {
      return variant.isOdd && _drawnIn('${name}_v', period)
          ? '${name}_v'
          : '${name}_h';
    }
    if (variant <= 0) return name;
    final own = '${name}_${variant + 1}';
    if (_drawnIn(own, period)) return own;
    return variant.isOdd && _drawnIn('${name}_2', period) ? '${name}_2' : name;
  }

  /// The first drawing of a long object, lying left to right; of a
  /// cornered one, with its empty quarter at the top right. What the
  /// glossary shows, and what [long] turns when a way has no drawing.
  /// [period] as for [object].
  ui.Image? wide(String kind, [Period? period]) {
    final name = wideName(kind, period);
    return name == null ? null : inPeriod(name, period);
  }

  /// The name of the drawing [wide] shows: `wide/<name>` where it is
  /// drawn, else the kind's first drawing of its first way, the one the
  /// board lays (`wide/<name>_h1`, or `_ne1` for a cornered kind), else
  /// that way's blank (`_h1_blank`, a counter whose drawings with things
  /// on top are gone). Null when none is drawn. *Why:* the owner,
  /// 2026-12-13 (input/partB_choices.txt): the old first drawings were
  /// moved out of the game, and the glossary, the books and a way with no
  /// drawing of its own show the kept board drawing instead.
  String? wideName(String kind, [Period? period]) {
    final base = 'wide/${artName(kind)}';
    final ways = cornerFirst(kind) ? const ['ne', 'h'] : const ['h', 'ne'];
    for (final name in <String>[
      base,
      for (final w in ways) '${base}_${w}1',
      for (final w in ways) '${base}_${w}1$blankSuffix',
    ]) {
      if (_drawnIn(name, period)) return name;
    }
    return null;
  }

  /// The file under `assets/art` (`wide/bed_h1`, `storybook/wide/
  /// train_nose`) of the picture of [kind] in a book's list of the objects
  /// of a place of [period]: [wideName] for a long or cornered kind, else
  /// [objectName] of [variant], each the period's own where it has one
  /// ([inPeriod]). Null when none is drawn. *Why:* APP-AST-007 (owner,
  /// 2026-12-18): a book shows the drawing the board lays; until 2026-12-19
  /// the books named the shared drawing, and the Snow Train's list showed
  /// the shared train nose where its board lays the Storybook one.
  String? bookArt(String kind, Period? period, [int variant = 0]) {
    final name = wide(kind, period) != null
        ? wideName(kind, period)
        : objectName(kind, variant, period);
    if (name == null || inPeriod(name, period) == null) return null;
    final own = period == null ? null : '${period.name}/$name';
    return own != null && _images.containsKey(own) ? own : name;
  }

  /// The drawing of the long or cornered object [kind] lying [way]
  /// (owner, 2026-12-01: "differentiate between horizontal and vertical";
  /// "two variants for each object type, for variety").
  ///
  /// Each way has drawings of its own, numbered from 1: `wide/bed_h1`,
  /// `wide/bed_v2`, `wide/corner_sofa_sw1`. [pick] chooses among those
  /// that exist, 0 for the first (the caller takes it from [variantsOf]).
  /// Such a drawing is laid as it is. Where the way has none, the first
  /// drawing ([wide]) is turned, as every long object was until that day.
  ///
  /// [mirror] (from `mirrorAlong`, anchors.dart; GEN-050) mirrors a
  /// straight drawing along its length, so a diving board's plate comes to
  /// the bottom or right end: a mirror, not a half turn, so the light still
  /// falls from the left (across) or the top (down).
  ///
  /// [back] (from `mirrorBack`, facing.dart; APP-UX-016) answers, for the
  /// name of the drawing chosen (`wide/bed_h1`), whether it is mirrored
  /// left to right to turn its back to the nearer wall. Only a drawing
  /// laid unturned is asked. No kind is both mounted and backed; were one
  /// both, the two mirrors would undo each other across.
  ///
  /// [period] as for [object]: each drawing is the period's own where it
  /// has one ([inPeriod]); [LongArt.name] is the shared name either way.
  ///
  /// [style] (from [areaStyleOf]) names the drawings of the area the
  /// object stands in, `wide/<name>_<style>_h1`..., taken where that way
  /// has one; elsewhere the kind's own drawings.
  LongArt? long(
    String kind,
    Lie way,
    int pick, {
    bool mirror = false,
    bool Function(String drawing)? back,
    Period? period,
    String? style,
  }) {
    final styled = style == null ? null : 'wide/${artName(kind)}_$style';
    final base = styled != null && _drawnIn('${styled}_${way.name}1', period)
        ? styled
        : 'wide/${artName(kind)}';
    final own = <String>[];
    for (var n = 1; ; n++) {
      final name = '${base}_${way.name}$n';
      if (!_drawnIn(name, period)) break;
      own.add(name);
    }
    final flip = mirror && !way.corner;
    if (own.isNotEmpty) {
      final down = way == Lie.v;
      final name = own[pick.abs() % own.length];
      final turn = !way.corner && (back?.call(name) ?? false);
      return LongArt(
        inPeriod(name, period)!,
        0,
        flipX: (flip && !down) != turn,
        flipY: flip && down,
        name: name,
      );
    }
    // A name that is sometimes straight and sometimes round a corner (a
    // fence, a hedge; GEN-046 as amended on 2026-12-01): its first drawing
    // is of its first shape and is never bent into the other, which waits
    // for drawings of its own (`wide/fence_ne1`) as a joined placeholder.
    if (objectShapes(kind).length > 1 && way.corner != cornerFirst(kind)) {
      return null;
    }
    // The first drawing, else the first way's own first drawing or its
    // blank, turned (the old first drawings left the game on 2026-12-13,
    // owner, input/partB_choices.txt; [wideName]).
    final firstWay = way.corner ? 'ne' : 'h';
    final firstName = <String>[
      base,
      '${base}_${firstWay}1',
      '${base}_${firstWay}1$blankSuffix',
    ].where((String n) => _drawnIn(n, period)).firstOrNull;
    final first = firstName == null ? null : inPeriod(firstName, period);
    if (first == null) {
      // A name whose first shape is one square and whose second is long
      // until its long drawings arrive (`awaitedLong` in art_test): its
      // one-square drawing laid over its squares, never turned. None since
      // 2026-12-19 (the waterfall, two squares lying across from
      // 2026-12-12, is one square again, GEN-109); kept for the next.
      if (way != Lie.h || objectShapes(kind).firstOrNull != Shape.one) {
        return null;
      }
      final single = object(kind, 0, period);
      return single == null
          ? null
          : LongArt(single, 0, name: objectName(kind, 0, period));
    }
    // The first drawing lies across, so its length is its width.
    return LongArt(first, way.turns, flipX: flip, name: firstName!);
  }

  /// The token of the silent piece in the story of [mode]: the drawing of
  /// the thing to find (`things/`, `christmas/lost_`), the cats' mouse its
  /// own figure. [find] is what the case is about: a ruby or a kitten in
  /// the silent place is its own drawing or nothing (GEN-059). The whole
  /// figures of people, of the cats and of the Christmas cast were taken
  /// out on 2026-12-11 (owner: "we don't use it anymore"): a person shows
  /// as a head ([head]) or a letter.
  ui.Image? token(Person person, [Mode mode = Mode.detective, Find? find]) {
    // The Christmas cast are themselves or nothing: Santa is never shown
    // as the pawn of some man.
    if (mode == Mode.christmas) return _images[christmasTokenName(person)];
    if (person.isSilent && find != null && !hasLetter(person, find)) {
      return _images['things/${thingFile(find.key)}'];
    }
    // The cats' mouse is its own figure; the whole figures of people were
    // taken out on 2026-12-11 (owner: "we don't use it anymore").
    return mode == Mode.cat ? _images['cats/${tokenName(person)}'] : null;
  }

  /// The number of the cat head (1 to 12) of a suspect lettered [id] of
  /// [gender]: by the letter, round and round, a man's one further along
  /// than a woman's ([catManShift]).
  static int catHeadNumber(String id, Gender gender) {
    final shift = gender == Gender.female ? 0 : catManShift;
    return (id.codeUnitAt(0) - 65 + shift) % 12 + 1;
  }

  /// Cat heads that look alike, as (woman's number, man's number): woman_01
  /// and man_02 (tutorial audit A5, 2026-12-03: in cat lesson 1 Anna and
  /// Ben, in lesson 6 Anna and Bill, could not be told apart).
  static const List<(int, int)> catLookAlikes = <(int, int)>[(1, 2)];

  /// How much further along a man's cat head is taken than a woman's: so
  /// that the man's head of each pair of [catLookAlikes] falls to the same
  /// letter as the woman's, and a case, whose letters differ, never shows
  /// both (the agent's decision, 2026-12-03: fixed by the letter, with no
  /// need to know the rest of the case). A test checks every pair.
  static const int catManShift = 1;

  /// The head of a person, or null when there is none to show (the caller
  /// then shows the letter).
  ///
  /// Every person has a head of their own, cut onto one template
  /// ([LookTemplate]): `people_heads/anna`; a cat by the person's letter,
  /// twelve of each sex round and round, `cats_heads/woman_03`; the cast
  /// by name, `christmas_heads/santa`. It is used whole and the person's
  /// looks are laid over it ([looks]).
  ///
  /// The silent piece of a cat case named for the mouse is a mouse of its
  /// own, `cats_heads/mouse_vera`, and until that sheet is cut the one
  /// mouse head of the folder, whose file is still called `victim`
  /// ([silentFigure]). In Detective mode the silent piece is a thing since
  /// 2026-12-02 (GEN-059) and never asks for a head.
  ///
  /// Without a head file: at Christmas nothing (the whole figures of the
  /// cast show looks no case gave them); otherwise the head cut out of the whole figure of the
  /// person's look, which several people of a case can share. Every head
  /// file exists since 2026-12-01, so that last way out is for a broken or
  /// partial bundle.
  Piece? head(Person person, [Mode mode = Mode.detective]) {
    final own = person.name.toLowerCase().replaceAll(' ', '_');
    // Suspects are lettered A, B, C... in the order of the name list: a
    // cat is one of twelve of its sex, by that order ([catHeadNumber]).
    final nth = '${catHeadNumber(person.id, person.gender)}'.padLeft(2, '0');
    final sex = person.gender == Gender.female ? 'woman' : 'man';
    final heads = switch (mode) {
      Mode.christmas => <String>['christmas_heads/$own'],
      Mode.cat =>
        person.isSilent
            ? <String>['cats_heads/mouse_$own', 'cats_heads/$silentFigure']
            : <String>['cats_heads/${sex}_$nth'],
      Mode.detective => <String>['people_heads/$own'],
    };
    for (final key in heads) {
      final drawn = _images[key];
      if (drawn == null) continue;
      return Piece.head(
        drawn,
        null,
        distinct: true,
        silent: person.isSilent,
        // A hat drawn into the head is not laid on again.
        looks: looks(
          person,
          except: mode == Mode.christmas ? drawnInto(person.name) : null,
          cat: mode == Mode.cat,
        ),
      );
    }
    if (mode == Mode.christmas) return null;
    final name = tokenName(person);
    // The whole figure, for a broken bundle: the cats' mouse only since
    // the people's figures were taken out (2026-12-11).
    for (final key in <String>[if (mode == Mode.cat) 'cats/$name']) {
      final whole = _images[key];
      if (whole == null) continue;
      final at = _headOf[key] ?? const Rect.fromLTWH(0.2, 0.02, 0.6, 0.6);
      return Piece.head(
        whole,
        Rect.fromLTWH(
          at.left * whole.width,
          at.top * whole.height,
          at.width * whole.width,
          at.height * whole.height,
        ),
        silent: person.isSilent,
        // The figures have their hat and glasses drawn in, and no scarf.
        looks: looks(
          person,
          except: const <String>{'hat', 'glasses'},
          cat: true,
        ),
      );
    }
    return null;
  }

  /// The looks of [person] but those in [except], each with one drawing of
  /// its series (`overlays/hat_01`, `hat_02`...; owner, 2026-12-01: "more
  /// varied hats, glasses and scarves"). Which of the series is chosen by
  /// the person's letter among the drawings that exist, purely for
  /// variety: a hat is a hat. Without any drawing the game draws a plain
  /// stand-in itself.
  ///
  /// A cat ([cat]) wears the looks of `overlays/cats/` where there are any:
  /// the people's looks are drawn on the 29-pixel head template since
  /// 2026-12-11 (docs/ArtStyle.md 13.1), the cats' heads are still 80
  /// pixels, and one piece must not show two pixel sizes (owner,
  /// 2026-12-11: "Some items are too pixelated ... while others have
  /// higher resolution"). The cats keep the 80-pixel looks they had.
  List<PieceLook> looks(
    Person person, {
    Set<String>? except,
    bool cat = false,
  }) => <PieceLook>[
    for (final String look in person.traits)
      if (except == null || !except.contains(look))
        PieceLook(look, _overlay(look, person.id, cat: cat)),
  ];

  /// The drawings of each look that exist, in the order of their numbers.
  /// The numbers need not run on: `hat_01`, `hat_02`, `hat_04` is a
  /// series of three (2026-12-01: a sheet came back with gaps, and the
  /// series used to end at the first number missing). The cats' own looks
  /// (`overlays/cats/hat_01`) are the series `cats/hat`.
  late final Map<String, List<ui.Image>> _series = () {
    final numbered = RegExp(r'^overlays/((?:cats/)?[a-z]+)_(\d+)$');
    final found = <String, Map<int, ui.Image>>{};
    _images.forEach((String key, ui.Image image) {
      final m = numbered.firstMatch(key);
      if (m == null) return;
      found.putIfAbsent(
        m.group(1)!,
        () => <int, ui.Image>{},
      )[int.parse(m.group(2)!)] = image;
    });
    return <String, List<ui.Image>>{
      for (final MapEntry<String, Map<int, ui.Image>>(:key, :value)
          in found.entries)
        key: <ui.Image>[for (final n in value.keys.toList()..sort()) value[n]!],
    };
  }();

  /// How many drawings look [look] has: for the tests.
  int seriesOf(String look) => _series[look]?.length ?? 0;

  ui.Image? _overlay(String look, String letter, {bool cat = false}) {
    final series = (cat ? _series['cats/$look'] : null) ?? _series[look];
    if (series == null || series.isEmpty) return null;
    return series[(letter.codeUnitAt(0) - 65).abs() % series.length];
  }
}

/// The ways a long or cornered object can lie: across, down, or round a
/// corner, named by the quarter of its two-by-two block that it leaves
/// EMPTY (north-east is the top right). The name is the one in the file:
/// `wide/corner_sofa_sw1.png`.
enum Lie {
  h(0),
  v(1),
  ne(0),
  se(1),
  sw(2),
  nw(3);

  const Lie(this.turns);

  /// Quarter turns clockwise that bring the first drawing of an object
  /// (lying across; empty quarter top right) into this way.
  final int turns;

  bool get corner => index >= ne.index;
}

/// How an object on the squares [at] (row, column; two or three of them,
/// touching) lies.
Lie lieOf(List<(int, int)> at) {
  final rows = <int>{for (final (int r, _) in at) r};
  final cols = <int>{for (final (_, int k) in at) k};
  if (rows.length == 1) return Lie.h;
  if (cols.length == 1) return Lie.v;
  final top = rows.reduce((int a, int b) => a < b ? a : b);
  final left = cols.reduce((int a, int b) => a < b ? a : b);
  bool has(int r, int k) => at.contains((r, k));
  if (!has(top, left + 1)) return Lie.ne;
  if (!has(top + 1, left + 1)) return Lie.se;
  if (!has(top + 1, left)) return Lie.sw;
  return Lie.nw;
}

/// The one-square kinds drawn more than twice, and how many times
/// (APP-UX-013; TODO 228): the control desk of the modern Engine has three
/// drawings, `objects/control_desk.png`, `_2`, `_3` (owner, 2026-12-04,
/// problem 66: "modern locomotive controls in 1 tile, several variants";
/// drawn the same day, input/new20). Every other kind has two at most.
const Map<String, int> oneSquareDrawings = <String, int>{'control desk': 3};

/// The kinds drawn in the style of the area they stand in, by area name:
/// the drawings `wide/<name>_<style>_h1`... ([Art.long]) of a long kind,
/// `objects/<name>_<style>` and `_<style>_2` ([Art.object]) of a one-square
/// one, `objects/<name>_<style>_blank` of a table ([Art.blank]). The kind
/// and its rules are unchanged; only its picture follows the room.
///
/// The standing rule (owner, 2026-12-13, after the station chair: "In
/// principle, the objects design must be representative of the design
/// specific in their compatible destined areas"); the audit of every kind
/// in more than one kind of area, `output/scratch/more89/area_fit.md`
/// (2026-12-14), drew these:
///
/// - the train seat in the station's Waiting Room: a wooden station bench
///   ("The Chair in the station room should look like a station area
///   specific chair", 2026-12-13 13:39, input/station_chair.png); in the
///   Arena's Stands, plastic stadium seats;
/// - the stall outside Christmas (the Spice Lane, the Tea Stall, the
///   Festival's Food Court): a summer market stall, no garlands (its second
///   drawing is a Christmas stall);
/// - the school desk (a pupil's desk joined to its seat) in the offices,
///   the police station, the post rooms and the arena: an office desk.
///
/// The owner, 2026-12-16 (TODO, "keep or draw an area variant, per row of
/// area_fit.md": the seven clearest of its fourteen misfits now, the rest
/// after bravo), drew these DRAFTS (output/scratch/more99):
///
/// - the street clock in the station's Ticket Hall and Waiting Room: an
///   indoor clock, a longcase regulator and a pedestal clock (still: no
///   frames of their own);
/// - the road-works barrier on the Christmas station's Platforms and the
///   Winter City's Station Hall: a line of station ticket gates, grey steel
///   cabinets with turnstiles and pale cabinets with glass flaps (redrawn
///   the same day, output/scratch/more100; the owner, of the barrier first
///   painted station green: "why is it green???", and by multiple choice
///   "Ticket barrier");
/// - the reading lamp (a bedside table) in the Cafes, the Bistro, the
///   Bookshop, the Rental Hut and the Chocolate Shop: a table lamp on a
///   cafe sideboard;
/// - the wardrobe in the Laundry, the Basement, the Store Room and the Tack
///   Room: a plain pine cupboard and a grey-green metal one (standing,
///   turned to the room as the wardrobe's own: `drawnBacks`);
/// - the clothes rack (a shop rail) in every Hall and Landing: a hall coat
///   rack, lying across only (standing, it keeps its own coat-tree
///   drawings, `wide/clothes_rack_v1`: no area drawing that way);
/// - the white picket fence in the stable's Stalls: stall boards; on the
///   Pier and the Jetty: a wooden rail and a rope on posts;
/// - the beach volleyball net in the school Gym: steel posts, no guy ropes
///   (lying across only, as its own).
///
/// The owner, 2026-12-18 (TODO, the other seven "Now"), drew the rest of
/// area_fit.md's misfits, DRAFTS (output/scratch/more112):
///
/// - the home floor lamp (a fabric shade) in the public rooms, the Station
///   Hall, Bakery, Post Office, the shops, the Bank and the hotel Lobby: a
///   brass lamp with a glass globe;
/// - the home bookcase in the Shop, Gift Shop, Toy Shop and the workshop's
///   Store Room: shop shelving stocked with goods (lying across only, as its
///   own);
/// - the cushioned corner bench outdoors (Pier, Deck, Tea Garden, Terrace,
///   Roof Terrace, Porch, Rooftop Garden, Sun Terrace, Jetty): a slatted
///   teak bench, no cushions;
/// - the indoor small table outdoors (Garden, Tea Garden, Terrace, Sun
///   Terrace, Food Court): a round metal cafe table;
/// - the dining long table at the Market, the Christmas Market and the Tea
///   Garden: a plank trestle table (its blanks too: [Art.longBlank]);
/// - the cushioned bar stool outdoors (Garden, Tea Garden, Terrace, Roof
///   Terrace, Porch, Sun Terrace, Tea Stall): a metal garden stool; in the
///   station's Waiting Room a wooden stool on an iron foot, a station seat;
/// - the home desk with an old computer in the Bank and on the ship's
///   Bridge: a mahogany desk with a green leather top (its blanks too).
///
/// Owner, 2026-12-13 evening (input/tall_choices.txt, A49 and A51): the
/// stone steps are "unfit for an apartment; keep for museum, jungle etc.;
/// regenerate with apartment stairs": the Apartment Building's Stairwell
/// shows indoor stairs, the Balcony, Alley and Roofs the stone steps. The
/// same rule as the station chair (TODO, 2026-12-13 13:39: "the drawing
/// chosen by the area it stands in"). Those indoor stairs were a grand
/// stair with a red carpet; the owner, 2026-12-14 (input/24.jpeg):
/// "apartment buildings get interior staircases (the red-carpet grand stair
/// kept in the sprites, not used there)": the Stairwell shows a plain
/// building staircase, grey or beige steps with their rails
/// (`wide/steps_apartment_*`); `wide/steps_stairs_*` stay drawn, unused.
const Map<String, Map<String, String>> areaDrawings =
    <String, Map<String, String>>{
      'steps': <String, String>{'Stairwell': 'apartment'},
      'train seat': <String, String>{
        'Waiting Room': 'station',
        'Stands': 'stadium',
      },
      'stall': <String, String>{
        'Spice Lane': 'market',
        'Tea Stall': 'market',
        'Food Court': 'market',
      },
      'school desk': <String, String>{
        'Open Office': 'office',
        'Reception': 'office',
        'Detectives': 'office',
        'Front Desk': 'office',
        'Post Office': 'office',
        'Mail Room': 'office',
        'Commentary Box': 'office',
        'Practice Room': 'office',
        'Stage': 'office',
      },
      'clock': <String, String>{
        'Ticket Hall': 'station',
        'Waiting Room': 'station',
      },
      'barrier': <String, String>{
        'Platform 1': 'station',
        'Platform 2': 'station',
        'Platform 3': 'station',
        'Station Hall': 'station',
      },
      'reading lamp': <String, String>{
        'Cafe': 'cafe',
        'Bistro': 'cafe',
        'Bookshop': 'cafe',
        'Rental Hut': 'cafe',
        'Chocolate Shop': 'cafe',
      },
      'wardrobe': <String, String>{
        'Laundry': 'backroom',
        'Basement': 'backroom',
        'Store Room': 'backroom',
        'Tack Room': 'backroom',
      },
      'clothes rack': <String, String>{'Hall': 'hall', 'Landing': 'hall'},
      'fence': <String, String>{
        'Stalls': 'stable',
        'Pier': 'pier',
        'Jetty': 'pier',
      },
      'volleyball net': <String, String>{'Gym': 'gym'},
      'floor lamp': <String, String>{
        'Station Hall': 'public',
        'Bakery': 'public',
        'Post Office': 'public',
        'Shop': 'public',
        'Gift Shop': 'public',
        'Toy Shop': 'public',
        'Bank': 'public',
        'Lobby': 'public',
      },
      'bookcase': <String, String>{
        'Shop': 'shop',
        'Gift Shop': 'shop',
        'Toy Shop': 'shop',
        'Store Room': 'shop',
      },
      'corner bench': <String, String>{
        'Pier': 'outdoor',
        'Deck': 'outdoor',
        'Tea Garden': 'outdoor',
        'Terrace': 'outdoor',
        'Roof Terrace': 'outdoor',
        'Porch': 'outdoor',
        'Rooftop Garden': 'outdoor',
        'Sun Terrace': 'outdoor',
        'Jetty': 'outdoor',
      },
      'small table': <String, String>{
        'Garden': 'outdoor',
        'Tea Garden': 'outdoor',
        'Terrace': 'outdoor',
        'Sun Terrace': 'outdoor',
        'Food Court': 'outdoor',
      },
      'long table': <String, String>{
        'Market': 'trestle',
        'Christmas Market': 'trestle',
        'Tea Garden': 'trestle',
      },
      'stool': <String, String>{
        'Garden': 'garden',
        'Tea Garden': 'garden',
        'Terrace': 'garden',
        'Roof Terrace': 'garden',
        'Porch': 'garden',
        'Sun Terrace': 'garden',
        'Tea Stall': 'garden',
        'Waiting Room': 'station',
      },
      'corner desk': <String, String>{'Bank': 'office', 'Bridge': 'office'},
    };

/// The style of [kind]'s drawings in the area named [area], or null for
/// its own ([areaDrawings]).
String? areaStyleOf(String kind, String area) => areaDrawings[kind]?[area];

/// How many drawings [variantsOf] shares out among the one-square objects
/// of [kind]: two, or what [oneSquareDrawings] says.
int drawingsOfOne(String kind) => oneSquareDrawings[kind] ?? 2;

/// The kinds every one of which on a board shows the same drawing: the
/// chairs of one ski lift, all alike as on a real lift (owner, 2026-12-14,
/// input/ski_chairs_summit.png: one front-on with a frame and one side-on
/// until then, the variants alternating).
const Set<String> oneDrawingKinds = <String>{'ski chair'};

/// Which drawing every object of case [c] is shown with, by the object's
/// first square: 0 for the first drawing, 1 for the second, 2 for the
/// third of a kind drawn three times ([oneSquareDrawings]; APP-UX-013).
///
/// Owner, 2026-12-01: "when having multiple objects of the same kind in
/// the same room, it is preferred to use both variants of that object" and
/// "two objects of the same kind side by side ... drawn in different
/// variants so they read as two things". So, taking the objects in the
/// reading order of their first squares:
///
/// - in one area, the objects drawn alike (same kind; a long one also
///   lying the same way, since a bed across and a bed down are different
///   drawings already) take 0, 1, 0, 1...;
/// - an object that touches an earlier one drawn alike (a side shared,
///   in any area) never takes that one's variant, unless earlier ones of
///   both variants touch it, which only a ring of three can do.
///
/// The answer depends on the case alone: the same on every phone and every
/// visit, and a kind with one drawing simply shows it for both numbers.
/// (Until 2026-12-01 a hash of the case's id and the first square chose,
/// which could give two neighbours the same drawing.)
///
/// Two more rules since the evening of 2026-12-02 (owner, on the map
/// viewers' report):
///
/// - a kind whose second drawing contradicts the room shows only its first
///   there ([onlyFirstDrawing]: "indoor rooms use ONLY the long bench's
///   first drawing"; its second was the green iron park bench then, a
///   walnut bench since, [FirstOnly.indoor]). Two of
///   such a kind never touch (GEN-056), so this never shows one drawing
///   twice side by side;
/// - one-square objects of a kind that touch, in a cluster of any shape,
///   always differ: the first of a cluster takes what its room gives, and
///   the others follow it like the squares of a chessboard. Until then an
///   object between two earlier ones of both drawings had to repeat one
///   (chairs at (1, 1), (1, 3), then (1, 2)).
///
/// A one-square kind drawn three times (since 2026-12-04, TODO 228) takes
/// 0, 1, 2, 0... in a room; a cluster of it is still a chessboard: the
/// first takes what its room gives (v), its neighbours v + 1, theirs v, so
/// touching ones still differ.
Map<int, int> variantsOf(CaseDef c) {
  final out = <int, int>{};
  final last = <String, int>{};
  final drawnAlike = <String, List<List<int>>>{};
  final place = findSetting(c.setting);
  final specs = <String, AreaSpec>{
    for (final AreaSpec a in place?.areas ?? const <AreaSpec>[]) a.name: a,
  };
  // The first square of each one-square cluster of a kind, and its
  // variant, by the cluster's squares.
  final cluster = <int, int>{};
  final clusterVariant = <int, int>{};
  for (final group in objectGroups(c.cells, c.grids)) {
    final first = c.cells[group.first];
    final spec = specs[c.areas[first.area].name];
    // The kinds that face each other in turn show one drawing, it and its
    // mirror (owner, 2026-12-13, B-19 option B; [facingPairKinds]); in an
    // area with drawings of its own (the station's benches, front views
    // with no back to turn: [areaDrawings]) they alternate as any kind.
    // One drawing for every ski chair on a lift ([oneDrawingKinds]).
    final kindName = c.kinds[first.kind].name;
    if ((facingPairKinds.contains(kindName) &&
            areaStyleOf(kindName, c.areas[first.area].name) == null) ||
        oneDrawingKinds.contains(kindName)) {
      out[group.first] = 0;
      continue;
    }
    if (place != null &&
        spec != null &&
        onlyFirstDrawing(c.kinds[first.kind].name, place, spec)) {
      out[group.first] = 0;
      continue;
    }
    final way = group.length > 1
        ? lieOf(<(int, int)>[
            for (final x in group) (c.cells[x].row, c.cells[x].col),
          ]).name
        : '';
    final alike = '${first.kind} $way';
    final room = '${first.area} $alike';
    final n = group.length == 1 ? drawingsOfOne(c.kinds[first.kind].name) : 2;
    var want = last.containsKey(room) ? (last[room]! + 1) % n : 0;
    final earlier = drawnAlike.putIfAbsent(alike, () => <List<int>>[]);
    if (group.length == 1) {
      final head = cluster[first.index] ?? _cluster(c, first.index, cluster);
      if (head != first.index) {
        final h = c.cells[head];
        final odd = (h.row + h.col + first.row + first.col).isOdd;
        final v = clusterVariant[head]!;
        want = odd ? (v + 1) % n : v;
      } else {
        clusterVariant[head] = want;
      }
    } else {
      final taken = <int>{
        for (final other in earlier)
          if (_touch(c, group, other)) out[other.first]!,
      };
      if (taken.contains(want) && !taken.contains(1 - want)) want = 1 - want;
    }
    out[group.first] = want;
    last[room] = want;
    earlier.add(group);
  }
  return out;
}

/// Marks in [cluster] every one-square object of the kind of the square
/// [start] that it reaches through others of that kind, side by side in
/// any area, with [start] as their first; returns [start]. Objects come in
/// reading order, so the first one met of a cluster is its first square.
int _cluster(CaseDef c, int start, Map<int, int> cluster) {
  final kind = c.cells[start].kind;
  final todo = <int>[start];
  cluster[start] = start;
  while (todo.isNotEmpty) {
    final at = todo.removeLast();
    for (final s in Side.values) {
      final next = c.neighbor(at, s);
      if (next < 0 || cluster.containsKey(next)) continue;
      final y = c.cells[next];
      if (y.kind != kind || y.instance != '.') continue;
      cluster[next] = start;
      todo.add(next);
    }
  }
  return start;
}

/// True when a square of [a] and a square of [b] share a side.
bool _touch(CaseDef c, List<int> a, List<int> b) {
  for (final x in a) {
    for (final s in Side.values) {
      if (b.contains(c.neighbor(x, s))) return true;
    }
  }
  return false;
}

/// A drawing of a long object and the quarter turns clockwise it needs:

/// none for a drawing made for the way the object lies.
class LongArt {
  const LongArt(
    this.image,
    this.turns, {
    this.flipX = false,
    this.flipY = false,
    this.name = '',
  });
  final ui.Image image;
  final int turns;

  /// The drawing's name under `assets/art/` (`wide/window_seat_v1`).
  final String name;

  /// Mirrored left to right, or top to bottom, in the drawing's own frame
  /// (before [turns]): a diving board's plate brought to the other end
  /// (GEN-050).
  final bool flipX;
  final bool flipY;
}

/// A look laid over a head, or marked on a lettered disc: "glasses",
/// "hat", "scarf", with its drawing when there is one.
class PieceLook {
  const PieceLook(this.name, [this.image]);
  final String name;

  /// One square at its own resolution (80 by 80 since tool/normalise_art.py
  /// was run, 2026-12-05; 128 by 128 until then; the painters draw any
  /// size whole into the tile), the look already in its place on the template
  /// ([LookTemplate], docs/Art.md section 12.2); null when there is no
  /// drawing: the game then draws a stand-in.
  final ui.Image? image;
}

/// Where the looks lie on a head, as shares of the head's square tile
/// (x from the left, y from the top). Every head and every piece is moved
/// onto this one chart when its sheet is cut (docs/Art.md section 12.2,
/// the evening of 2026-12-01), so the game lays tile on tile and needs no
/// offset per head; the numbers here place the stand-ins the game draws
/// for a piece that has no drawing. The same for people, cats and the
/// Christmas cast.
abstract final class LookTemplate {
  /// The whole tile: a head drawn to the template.
  static const Rect whole = Rect.fromLTWH(0, 0, 1, 1);

  /// The line the middle of the eyes is on.
  static const double eyeLine = 0.56;

  /// From the middle of the face (x 0.5) to the middle of each eye.
  static const double eyeGap = 0.11;

  /// The outer radius of a lens.
  static const double lens = 0.09;

  /// The brim of a hat: the line it is on, its thickness, half its width.
  static const double brim = 0.33;
  static const double brimThick = 0.10;
  static const double brimHalf = 0.33;

  /// The crown of a hat: its top and half its width.
  static const double crownTop = 0.05;
  static const double crownHalf = 0.20;

  /// A scarf under the chin: the top and bottom of its band, half its
  /// width, and how far down its hanging end reaches, right of centre.
  static const double scarfTop = 0.76;
  static const double scarfBottom = 0.86;
  static const double scarfHalf = 0.21;
  static const double scarfEnd = 0.99;
}

/// The looks drawn into the head of one of the Christmas cast
/// ([CastMember.wears]): the game does not lay them on again.
Set<String> drawnInto(String name) {
  for (final m in christmasCast) {
    if (m.name == name) return m.wears;
  }
  return const <String>{};
}

/// Where the head is on a whole figure, as shares of its box, for the
/// figures whose head is not at the top middle. Measured on the sheets of
/// 2026-11-26. Only for a person without a head file ([Art.head]).
const Map<String, Rect> _headOf = <String, Rect>{
  // The mouse is small and stands low in its box.
  'cats/$silentFigure': Rect.fromLTWH(0.2, 0.18, 0.56, 0.56),
};

/// Floors whose pattern is as large as a square of the game and so reads
/// as squares: drawn three times smaller. Empty since the evening of
/// 2026-12-01, when the tile floor came back drawn with small tiles
/// (docs/Art.md section 12.3); until then it held `tile` (owner, that
/// morning, of the kitchen). Kept for the next floor that needs it.
const Set<String> denseFloors = <String>{};

/// What stands for a person on the grid and on their card.
class Piece {
  const Piece.head(
    ui.Image this.image,
    this.part, {
    this.distinct = false,
    this.silent = false,
    this.turns = 0,
    this.looks = const <PieceLook>[],
  }) : thing = false;
  const Piece.thing(ui.Image this.image, {this.silent = true})
    : part = null,
      thing = true,
      distinct = false,
      turns = 0,
      looks = const <PieceLook>[];
  const Piece.letter({this.looks = const <PieceLook>[], this.silent = false})
    : image = null,
      part = null,
      thing = false,
      distinct = false,
      turns = 0;

  final ui.Image? image;

  /// The part of [image] to show; null for all of it.
  final Rect? part;

  /// What is to be found (a wallet, a star): its own drawing, whole.
  final bool thing;

  /// The head is this person's own and nobody else's in the case. Its
  /// ring is then dark like the walls of the grid; a head several people
  /// share keeps a ring of the person's colour, the only thing that tells
  /// them apart (owner, 2026-12-01).
  final bool distinct;

  /// The silent piece of the case: the mouse, the thing to find. It has a
  /// gold ring in every mode and in both views, so that the grid says which
  /// piece makes no statement (2026-12-01).
  final bool silent;

  /// Quarter turns clockwise that set the head upright.
  final int turns;

  /// What the game lays over the head, or marks on the lettered disc: the
  /// looks a statement can count. Without those drawn into the head
  /// itself; empty for a thing.
  final List<PieceLook> looks;
}

/// How [person] is shown: anybody as a head when [heads] is chosen and
/// there is art, else as a letter; a thing to find as its drawing when
/// [heads] is chosen, and as its letter otherwise, like everyone else
/// (owner, 2026-12-01, problem 32: "Viola the lost kitten should be
/// depicted as "V" not as picture icon").
///
/// [drawnThing]: a thing to find is its drawing whatever [heads] says.
/// The printed books ask for it: their maps are lettered, and their find
/// was always its picture (not changed by the ruling, which is about the
/// letters view of the game).
Piece pieceOf(
  Art? art,
  Person person,
  Mode mode,
  Find find, {
  required bool heads,
  bool drawnThing = false,
}) {
  if (!hasLetter(person, find)) {
    final image = heads || drawnThing ? art?.token(person, mode, find) : null;
    return image == null
        ? const Piece.letter(silent: true)
        : Piece.thing(image);
  }
  // A lettered disc carries small marks for all the looks, in every story:
  // without them a statement about hats could be checked only on the
  // cards. It is also what stands for somebody who has no head to show.
  return (heads ? art?.head(person, mode) : null) ??
      Piece.letter(
        silent: person.isSilent,
        looks: <PieceLook>[for (final String t in person.traits) PieceLook(t)],
      );
}

/// The finds whose token is the silent piece's own figure of the mode,
/// with a medallion for the letter: the mouse. Every other find, the ruby
/// first, is its own drawing (`things/<key>`), and while that is not drawn
/// a lettered disc in the gold ring ([pieceOf]; agent, 2026-12-02).
const Set<String> _letteredFinds = <String>{'mouse'};

/// The name of the drawing of [find] as the list of cases shows it on a
/// solved row (owner, 2026-12-05: "we should put the image of the actual
/// object that was found in the level select windows"; APP-UX-025): what
/// is lost at Christmas (`christmas/lost_<key>`), the cats' mouse its own
/// figure (`cats/victim`), and every other find its drawing under
/// `things/`.
String findDrawing(Find find, Mode mode) {
  if (mode == Mode.christmas && lostThings.contains(find.key)) {
    return 'christmas/lost_${find.key}';
  }
  if (_letteredFinds.contains(find.key)) return 'cats/$silentFigure';
  return 'things/${thingFile(find.key)}';
}

/// The file name, under `things/`, of the drawing of the find [key]: the
/// key itself, but where the art was cut under another name.
String thingFile(String key) => _thingFiles[key] ?? key;

const Map<String, String> _thingFiles = <String, String>{
  'treat_bag': 'cat_treat_bag',
};

/// The file name of the silent piece's figure and head where they have
/// one (the cats' mouse, `cats/victim`, `cats_heads/victim`): files named
/// before 2026-12-02, renamed when ART cuts them again.
const String silentFigure = 'victim';

/// True when the game writes a letter on the token of [person]. What is
/// to be found (a wallet, a kitten, a star) is its own drawing without one.
bool hasLetter(Person person, Find find) =>
    !person.isSilent || _letteredFinds.contains(find.key);

/// The letter on the disc of [person]: their id; for what is to be found,
/// in every mode, `?` (owner, 2026-12-09, R21: in Detective and Cats it
/// was `V`, the victim's letter of before GEN-059, its id in the case
/// text, which the case text keeps). What is lost has no name to take a
/// letter from, and a first letter of its word ("P" for the present)
/// could be a cast member's; a Christmas case's lost thing has the id `?`
/// in its case text. From 2026-12-01 (problem 32) to 2026-12-09 the
/// everyday cases showed `V`; until 2026-12-01 every thing showed `?`.
String pieceLetter(Person person, Find find) =>
    person.isSilent ? '?' : person.id;

/// A kind's name as a file name: "hay bale" is `hay_bale`.
String artName(String kind) => kind.replaceAll(' ', '_');

/// Which token shows a person: only what a clue can mention.
String tokenName(Person person) {
  if (person.isSilent) return silentFigure;
  return '${person.gender == Gender.female ? 'woman' : 'man'}'
      '${person.traits.contains('hat') ? '_hat' : ''}'
      '${person.traits.contains('glasses') ? '_glasses' : ''}';
}

/// The nine-slice insets of one panel of the screens, in the pixels of its
/// image: the borders that keep their size while the middle stretches.
@immutable
class PanelInsets {
  const PanelInsets({
    required this.left,
    required this.top,
    required this.right,
    required this.bottom,
  });

  final double left;
  final double top;
  final double right;
  final double bottom;

  @override
  bool operator ==(Object other) =>
      other is PanelInsets &&
      other.left == left &&
      other.top == top &&
      other.right == right &&
      other.bottom == bottom;

  @override
  int get hashCode => Object.hash(left, top, right, bottom);

  @override
  String toString() => 'PanelInsets($left, $top, $right, $bottom)';
}

/// The insets of `assets/art/ui/panels.json`: `{"panel_card": {"left": 11,
/// "top": 10, "right": 10, "bottom": 23, ...}, "paper": {"tile": true}}`.
/// An entry without all four numbers (the paper, which is tiled) is left
/// out, and a file that cannot be read gives none: the panels then fall
/// back to what the game drew before, and the rest of the art still loads.
/// The box of the pixels of [rgba] (straight RGBA, [width] by [height])
/// that are at least half opaque, or null when none is.
ui.Rect? opaqueBoxOf(Uint8List rgba, int width, int height) {
  var left = width;
  var top = height;
  var right = -1;
  var bottom = -1;
  for (var y = 0; y < height; y++) {
    for (var x = 0; x < width; x++) {
      if (rgba[(y * width + x) * 4 + 3] < 128) continue;
      if (x < left) left = x;
      if (x > right) right = x;
      if (y < top) top = y;
      if (y > bottom) bottom = y;
    }
  }
  if (right < 0) return null;
  return ui.Rect.fromLTRB(
    left.toDouble(),
    top.toDouble(),
    right + 1.0,
    bottom + 1.0,
  );
}

Map<String, PanelInsets> readPanels(String json) {
  final out = <String, PanelInsets>{};
  try {
    final all = jsonDecode(json);
    if (all is! Map<String, Object?>) return out;
    for (final MapEntry<String, Object?>(:key, :value) in all.entries) {
      if (value is! Map<String, Object?>) continue;
      final l = value['left'];
      final t = value['top'];
      final r = value['right'];
      final b = value['bottom'];
      if (l is! num || t is! num || r is! num || b is! num) continue;
      out[key] = PanelInsets(
        left: l.toDouble(),
        top: t.toDouble(),
        right: r.toDouble(),
        bottom: b.toDouble(),
      );
    }
  } on FormatException catch (e) {
    debugPrint('the insets of the panels could not be read: $e');
  }
  return out;
}

/// The size of an ornament in the pixels of its image, as its mode's
/// `ornaments.json` gives it; for a strip the ends that keep their size
/// while its middle stretches ([ends]); for the paper, [tile].
@immutable
class OrnamentSize {
  const OrnamentSize({
    required this.width,
    required this.height,
    this.ends,
    this.tile = false,
  });

  final double width;
  final double height;
  final PanelInsets? ends;
  final bool tile;

  @override
  bool operator ==(Object other) =>
      other is OrnamentSize &&
      other.width == width &&
      other.height == height &&
      other.ends == ends &&
      other.tile == tile;

  @override
  int get hashCode => Object.hash(width, height, ends, tile);
}

/// The ornaments of one `ornaments.json`: `{"holly_left": {"width": 128,
/// "height": 124}, "snow_cap": {..., "left": 96, "top": 0, "right": 96,
/// "bottom": 0}, "paper": {..., "tile": true}}`. An entry without its width
/// and height is left out, and a file that cannot be read gives none: the
/// mode then has no ornaments, and the rest of the art still loads.
Map<String, OrnamentSize> readOrnaments(String json) {
  final out = <String, OrnamentSize>{};
  try {
    final all = jsonDecode(json);
    if (all is! Map<String, Object?>) return out;
    final ends = readPanels(json);
    for (final MapEntry<String, Object?>(:key, :value) in all.entries) {
      if (value is! Map<String, Object?>) continue;
      final w = value['width'];
      final h = value['height'];
      if (w is! num || h is! num || w <= 0 || h <= 0) continue;
      out[key] = OrnamentSize(
        width: w.toDouble(),
        height: h.toDouble(),
        ends: ends[key],
        tile: value['tile'] == true,
      );
    }
  } on FormatException catch (e) {
    debugPrint('the list of ornaments could not be read: $e');
  }
  return out;
}

/// The drawing of what is lost ("christmas/lost_star"); for one of the
/// Christmas cast the name its whole figure had ("christmas/mrs_claus"),
/// taken out on 2026-12-11: the cast show as their heads.
String christmasTokenName(Person person) {
  final name = person.name.toLowerCase().replaceAll(' ', '_');
  return person.isSilent ? 'christmas/lost_$name' : 'christmas/$name';
}
