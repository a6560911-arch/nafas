// The opening video that plays before the app.
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import 'welcome_screen.dart';

/// The opening animation the user made: it plays once, untouched, with no
/// sound, and then hands over to the welcome screen. A tap skips it, the way
/// the live app does.
class LaunchScreen extends StatefulWidget {
  const LaunchScreen({super.key});

  @override
  State<LaunchScreen> createState() => _LaunchScreenState();
}

class _LaunchScreenState extends State<LaunchScreen> {
  VideoPlayerController? _c;
  bool _done = false;

  @override
  void initState() {
    super.initState();
    _start();
  }

  Future<void> _start() async {
    // if the clip cannot play for any reason, the app still opens
    Future.delayed(const Duration(milliseconds: 2600), () {
      final v = _c?.value;
      if (_c == null || !v!.isInitialized || !v.isPlaying) _finish();
    });
    final c = VideoPlayerController.asset('assets/videos/splash.mp4');
    _c = c;
    try {
      await c.initialize();
      await c.setLooping(false);
      await c.setVolume(0);
      c.addListener(() {
        final v = c.value;
        if (v.isInitialized && !v.isPlaying && v.position >= v.duration && v.duration > Duration.zero) {
          _finish();
        }
      });
      await c.play();
      if (mounted) setState(() {});
    } catch (_) {
      _finish();
    }
  }

  void _finish() {
    if (_done || !mounted) return;
    _done = true;
    _c?.pause();
    Navigator.of(context).pushReplacement(PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 520),
      pageBuilder: (_, __, ___) => const WelcomeScreen(),
      transitionsBuilder: (_, a, __, child) => FadeTransition(opacity: a, child: child),
    ));
  }

  @override
  void dispose() {
    _c?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = _c;
    final ready = c != null && c.value.isInitialized;
    return Scaffold(
      backgroundColor: const Color(0xFF03150F),
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _finish,
        child: SizedBox.expand(
          child: ready
              ? FittedBox(
                  fit: BoxFit.cover,
                  child: SizedBox(
                    width: c.value.size.width,
                    height: c.value.size.height,
                    child: VideoPlayer(c),
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ),
    );
  }
}
