import 'package:flutter/material.dart';

import '../theme/nafas_theme.dart';

/// The breathing circle used on the two calm screens: it grows on the in-breath
/// and settles on the out-breath, with the word for the current step inside.
class BreathingOrb extends StatefulWidget {
  const BreathingOrb({
    super.key,
    required this.inLabel,
    required this.outLabel,
    this.size = 700,
    this.labelSize = 100,
    this.subSize = 44,
    this.running = true,
  });

  final String inLabel;
  final String outLabel;
  final double size;
  final double labelSize;
  final double subSize;
  final bool running;

  @override
  State<BreathingOrb> createState() => _BreathingOrbState();
}

class _BreathingOrbState extends State<BreathingOrb> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(seconds: 10));
  bool _inhaling = true;

  @override
  void initState() {
    super.initState();
    if (widget.running) _start();
  }

  void _start() {
    _c.repeat(reverse: false);
    _c.addStatusListener((s) {
      if (s == AnimationStatus.completed) {
        _c.forward(from: 0);
      }
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) {
        final t = _c.value;
        // 0 → 0.4 grows (in-breath, 4s), 0.4 → 1 shrinks (out-breath, 6s)
        final scale = t < 0.4 ? 0.86 + 0.14 * (t / 0.4) : 1.0 - 0.14 * ((t - 0.4) / 0.6);
        final inhaling = t < 0.4;
        return Container(
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              center: const Alignment(-0.35, -0.4),
              radius: 0.95,
              colors: [
                const Color(0xFFE8F6EF),
                Color.lerp(const Color(0xFFBFE3D2), const Color(0xFF8FCBB4), scale)!,
                const Color(0xFF6FB79B),
              ],
              stops: const [0.0, 0.65, 1.0],
            ),
            border: Border.all(color: const Color(0xFFE6C97F), width: 3),
            boxShadow: [
              BoxShadow(color: const Color(0x4D8FD8C2), blurRadius: 60 * scale, spreadRadius: 10 * scale),
              const BoxShadow(color: Color(0x4002100D), offset: Offset(0, 30), blurRadius: 60, spreadRadius: -20),
            ],
          ),
          child: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(widget.inLabel,
                    style: TextStyle(
                        fontFamily: NafasFonts.display,
                        fontSize: widget.labelSize,
                        fontWeight: FontWeight.w700,
                        height: 1.1,
                        color: const Color(0xFF0B4C3D))),
                if (widget.outLabel.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 18, right: 0, left: 0),
                    child: Text(widget.outLabel,
                        style: TextStyle(
                            fontFamily: NafasFonts.body,
                            fontSize: widget.subSize,
                            color: const Color(0xFF4C5B53))),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
