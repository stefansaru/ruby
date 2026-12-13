/// The game's title animation before the main page (owner, 2026-12-04,
/// `input/problem71.jpeg`: "maybe a splash screen. On amethyst we have a
/// simple animation"; APP-UX-021). Built as amethyst's splash
/// (`amethyst/lib/screens/splash_screen.dart`): a short video over a solid
/// ground, a tap skips it, a watchdog ends it whatever the player does, and
/// it never holds the start up.
///
/// The video is `assets/splash/splash.mp4`, made by the owner with Google
/// Flow from `output/prompts/splash_prompt.md`. Without it there is no
/// splash ([hasSplash]).
library;

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:video_player/video_player.dart';

/// The paper of the game: the commonest colour of `assets/art/ui/paper.png`
/// and of the phone's launch screen (`android/.../values/colors.xml`), so
/// that the launch screen, the splash and its last frame meet seamlessly.
const Color splashPaper = Color(0xFFEBDFC7);

/// Where the video is in the bundle.
const String splashAsset = 'assets/splash/splash.mp4';

/// The most [hasSplash] waits for the bundle's list (2026-12-13, stage 5):
/// the app is not held back by a list that does not come.
const Duration splashListWait = Duration(seconds: 3);

/// Whether the bundle [bundle] holds the splash's video. Any failure to
/// read the bundle's list, or no list within [most], counts as no.
Future<bool> hasSplash([
  AssetBundle? bundle,
  Duration most = splashListWait,
]) async {
  try {
    final manifest = await AssetManifest.loadFromAssetBundle(
      bundle ?? rootBundle,
    ).timeout(most);
    return manifest.listAssets().contains(splashAsset);
  } on Object catch (e) {
    debugPrint('no splash: $e');
    return false;
  }
}

/// Whether the splash should end, from what the player reports: within
/// [SplashScreen.slack] of the end, or stopped after having started. The
/// reported position often stalls a few milliseconds short of the
/// duration, and the listener then stops firing (amethyst, 2026-08-03: a
/// splash that waited for the exact end hung until tapped).
@visibleForTesting
bool splashPlaybackFinished({
  required bool isInitialized,
  required Duration position,
  required Duration duration,
  required bool isPlaying,
}) {
  if (!isInitialized || duration <= Duration.zero) return false;
  if (position >= duration - SplashScreen.slack) return true;
  return !isPlaying && position > Duration.zero;
}

/// The video, full width with its own aspect, centred on [splashPaper].
/// [onFinished] is called exactly once: at the end of the video, on a tap,
/// when the video cannot play, or at [SplashScreen.ceiling].
class SplashScreen extends StatefulWidget {
  const SplashScreen({
    required this.onFinished,
    this.asset = splashAsset,
    super.key,
  });

  final VoidCallback onFinished;
  final String asset;

  /// How near the end counts as the end.
  static const Duration slack = Duration(milliseconds: 150);

  /// The most the splash may last, from when it is shown: a clip is three
  /// to five seconds; this leaves room for the first frame's decoding and
  /// is never what usually ends it (amethyst, 2026-09-18).
  static const Duration ceiling = Duration(seconds: 8);

  /// True while a splash is up: the main page holds its doors until it
  /// goes (APP-UX-021). Set by [SplashOverlay].
  static final ValueNotifier<bool> showing = ValueNotifier<bool>(false);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  VideoPlayerController? _controller;
  bool _finished = false;
  Timer? _watchdog;

  @override
  void initState() {
    super.initState();
    // Apart from the player: initialize() can hang rather than throw.
    _watchdog = Timer(SplashScreen.ceiling, _finish);
    _init();
  }

  Future<void> _init() async {
    final controller = VideoPlayerController.asset(widget.asset);
    _controller = controller;
    try {
      await controller.initialize();
      if (!mounted) return;
      // Silent: the game's sound is its effects (APP-UX-011).
      await controller.setVolume(0);
      if (!mounted) return;
      controller.addListener(_check);
      await controller.play();
      if (mounted) setState(() {});
    } on Object catch (e) {
      // Missing or broken: on to the game, never a wedged start.
      debugPrint('splash skipped: $e');
      _finish();
    }
  }

  void _check() {
    final v = _controller?.value;
    if (v == null) return;
    if (splashPlaybackFinished(
      isInitialized: v.isInitialized,
      position: v.position,
      duration: v.duration,
      isPlaying: v.isPlaying,
    )) {
      _finish();
    }
  }

  void _finish() {
    if (_finished) return;
    _finished = true;
    _watchdog?.cancel();
    _watchdog = null;
    widget.onFinished();
  }

  @override
  void dispose() {
    _watchdog?.cancel();
    _controller?.removeListener(_check);
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    final ready = controller != null && controller.value.isInitialized;
    return GestureDetector(
      key: const ValueKey<String>('splash'),
      behavior: HitTestBehavior.opaque,
      onTap: _finish,
      child: ColoredBox(
        color: splashPaper,
        child: Center(
          // Before the first frame: the paper alone, as the launch screen.
          child: ready
              ? SizedBox(
                  width: MediaQuery.sizeOf(context).width,
                  child: AspectRatio(
                    aspectRatio: controller.value.aspectRatio,
                    child: VideoPlayer(controller),
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ),
    );
  }
}

/// [child] (the app's screens) with the splash over it while
/// [SplashScreen.showing]: when the splash ends, [SplashScreen.showing]
/// turns false at once (the doors start to land) and the splash fades out
/// over [fade], then is gone. The child is built all along, under it.
class SplashOverlay extends StatefulWidget {
  const SplashOverlay({required this.child, super.key});

  final Widget child;

  /// How long the splash takes to fade out over the main page.
  static const Duration fade = Duration(milliseconds: 300);

  @override
  State<SplashOverlay> createState() => _SplashOverlayState();
}

class _SplashOverlayState extends State<SplashOverlay> {
  /// The splash is on the screen: showing, or fading out.
  late bool up = SplashScreen.showing.value;
  bool fading = false;

  void _ended() {
    SplashScreen.showing.value = false;
    if (mounted) setState(() => fading = true);
  }

  @override
  Widget build(BuildContext context) => Stack(
    children: <Widget>[
      widget.child,
      if (up)
        Positioned.fill(
          child: IgnorePointer(
            ignoring: fading,
            child: AnimatedOpacity(
              opacity: fading ? 0 : 1,
              duration: SplashOverlay.fade,
              onEnd: () {
                if (mounted && fading) setState(() => up = false);
              },
              child: SplashScreen(onFinished: _ended),
            ),
          ),
        ),
    ],
  );
}
