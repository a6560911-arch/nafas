// V01 — the video list.
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '../app_state.dart';
import '../content.dart';
import '../theme/nafas_theme.dart';
import '../widgets/design_canvas.dart';
import '../widgets/kit.dart';

/// V01 — «فيديوهات نَفَس»: the two how-to clips with their thumbnails.
/// The live app builds this screen at runtime (bind.js → bindVideos); the
/// clips, titles and captions come from there.
class VideoScreen extends StatefulWidget {
  const VideoScreen({super.key, this.from = 'C13'});

  /// The screen the back button returns to; the live app shows a different
  /// label for the station screens and for everywhere else.
  final String from;

  @override
  State<VideoScreen> createState() => _VideoScreenState();
}

class _VideoScreenState extends State<VideoScreen> {
  static const _clips = [
    ['assets/videos/nafas-1.mp4', 'assets/videos/thumb-1.jpg', 'V01_3', 'V01_5', 'V01_9'],
    ['assets/videos/nafas-2.mp4', 'assets/videos/thumb-2.jpg', 'V01_4', 'V01_6', 'V01_10'],
  ];

  int _index = 0;
  VideoPlayerController? _c;
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    _load(0);
  }

  Future<void> _load(int i) async {
    final old = _c;
    _c = null;
    _ready = false;
    if (mounted) setState(() {});
    await old?.dispose();
    final c = VideoPlayerController.asset(_clips[i][0]);
    _c = c;
    try {
      await c.initialize();
      c.addListener(() {
        if (mounted) setState(() {});
      });
      if (!mounted) return;
      setState(() => _ready = true);
    } catch (_) {
      // a clip that will not play still leaves the poster and the words
    }
  }

  void _pick(int i) {
    if (i == _index) return;
    setState(() => _index = i);
    _load(i);
  }

  @override
  void dispose() {
    _c?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = AppScope.of(context).content;
    final clip = _clips[_index];

    return Scaffold(
      backgroundColor: const Color(0xFF021510),
      body: DesignCanvas(
        child: Stack(
          children: [
            const Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment(0, -1),
                    radius: 1.25,
                    colors: [Color(0xFF0E5A48), Color(0xFF062A22), Color(0xFF021510)],
                    stops: [0.0, 0.55, 1.0],
                  ),
                ),
              ),
            ),

            // title
            Positioned(
              top: 150,
              left: 88,
              right: 88,
              child: Column(
                children: [
                  GoldText(
                    c.t('V01_1'),
                    style: const TextStyle(fontFamily: NafasFonts.display, fontSize: 80, height: 1.1, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 10),
                  Text(c.t('V01_2'),
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 34, color: Color(0xB8F7EEDC))),
                ],
              ),
            ),
            Positioned(
              top: 344,
              left: 88,
              right: 88,
              child: Text(c.t(clip[4]),
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 26, color: Color(0xD9E6C97F))),
            ),

            // the player
            Positioned(
              left: 235,
              top: 400,
              width: 700,
              height: 1244,
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF04140F),
                  borderRadius: BorderRadius.circular(44),
                  border: Border.all(color: const Color(0x73E6C97F), width: 2),
                  boxShadow: const [BoxShadow(color: Color(0xCC000000), offset: Offset(0, 30), blurRadius: 60, spreadRadius: -30)],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(42),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(clip[1], fit: BoxFit.contain),
                      if (_ready && _c != null)
                        FittedBox(
                          fit: BoxFit.contain,
                          child: SizedBox(
                            width: _c!.value.size.width,
                            height: _c!.value.size.height,
                            child: VideoPlayer(_c!),
                          ),
                        ),
                      _controls(),
                    ],
                  ),
                ),
              ),
            ),

            // caption + source line
            Positioned(
              top: 1658,
              left: 88,
              right: 88,
              child: Text(c.t(clip[3]),
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 25, height: 1.4, color: Color(0xB3F7EEDC))),
            ),

            // the two clips
            Positioned(
              top: 1760,
              left: 88,
              right: 88,
              child: Row(
                children: [
                  for (var i = 0; i < _clips.length; i++) ...[
                    if (i > 0) const SizedBox(width: 28),
                    Expanded(child: _card(c, i)),
                  ],
                ],
              ),
            ),

            // back
            Positioned(
              left: 88,
              right: 88,
              bottom: 150,
              child: NafasButton(
                label: c.t(widget.from == 'C13' ? 'V01_7' : 'V01_13'),
                tone: NafasButtonTone.gold,
                onTap: () => Navigator.of(context).maybePop(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _card(Content c, int i) {
    final on = i == _index;
    return GestureDetector(
      onTap: () => _pick(i),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0x0FF7EEDC),
          borderRadius: BorderRadius.circular(34),
          border: Border.all(color: on ? const Color(0xFFE6C97F) : const Color(0x47E6C97F), width: on ? 5 : 2),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(on ? 30 : 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Stack(
                alignment: Alignment.topCenter,
                children: [
                  Image.asset(_clips[i][1], height: 236, fit: BoxFit.cover),
                  Positioned(
                    top: 96,
                    child: Container(
                      width: 76,
                      height: 76,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xB8062A22),
                        border: Border.all(color: const Color(0xFFE6C97F), width: 2),
                      ),
                      child: const Center(
                        child: Text('▶', style: TextStyle(fontSize: 30, color: Color(0xFFF3D99B))),
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 18, 22, 26),
                child: Text(c.t(_clips[i][2]),
                    style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 30, height: 1.6, color: Color(0xFFF7EEDC))),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// A thin control strip in place of the browser's own video controls, so the
  /// clip can be played, paused and scrubbed inside the app on any platform.
  Widget _controls() {
    final v = _c?.value;
    final playing = v?.isPlaying ?? false;
    final pos = v?.position ?? Duration.zero;
    final dur = v?.duration ?? Duration.zero;
    final frac = (dur.inMilliseconds > 0) ? (pos.inMilliseconds / dur.inMilliseconds).clamp(0.0, 1.0) : 0.0;
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: Container(
        height: 110,
        padding: const EdgeInsets.symmetric(horizontal: 26),
        decoration: const BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0x0004140F), Color(0xCC04140F)]),
        ),
        child: Row(
          children: [
            GestureDetector(
              onTap: () {
                final c = _c;
                if (c == null || !c.value.isInitialized) return;
                c.value.isPlaying ? c.pause() : c.play();
                setState(() {});
              },
              child: SizedBox(
                width: 56,
                height: 56,
                child: Center(
                  child: Text(playing ? '❚❚' : '▶',
                      style: const TextStyle(fontSize: 30, color: Color(0xFFF3D99B))),
                ),
              ),
            ),
            const SizedBox(width: 18),
            Expanded(
              child: LayoutBuilder(
                builder: (context, box) => GestureDetector(
                  onTapDown: (d) {
                    final c = _c;
                    if (c == null || !c.value.isInitialized) return;
                    final f = (d.localPosition.dx / box.maxWidth).clamp(0.0, 1.0);
                    c.seekTo(Duration(milliseconds: (c.value.duration.inMilliseconds * f).round()));
                    setState(() {});
                  },
                  child: Container(
                    height: 6,
                    decoration: BoxDecoration(color: const Color(0x4DF7EEDC), borderRadius: BorderRadius.circular(3)),
                    child: FractionallySizedBox(
                      alignment: AlignmentDirectional.centerStart,
                      widthFactor: frac,
                      child: Container(decoration: BoxDecoration(color: const Color(0xFFE6C97F), borderRadius: BorderRadius.circular(3))),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 18),
            Text('${_mmss(pos)} / ${_mmss(dur)}',
                style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 22, color: Color(0xCCF7EEDC))),
          ],
        ),
      ),
    );
  }

  String _mmss(Duration d) => '${d.inMinutes}:${(d.inSeconds % 60).toString().padLeft(2, '0')}';
}
