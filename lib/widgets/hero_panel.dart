// Draws the night panel with «نَفّوس» and his speech bubble.
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../app_state.dart';
import '../data/panels.dart';
import '../theme/nafas_theme.dart';

/// The dark green panel that closes most screens: night sky, «نَفّوس» standing
/// on it, and his speech bubble. Geometry comes from the running app.
/// Mascot drawings whose SVG uses filters, which flutter_svg drops: those are
/// baked to PNG from the same artwork so «نَفّوس» still shows up.
const _pngMascots = {'C19'};

class HeroPanel extends StatelessWidget {
  const HeroPanel({super.key, required this.code, this.bubbleOpacity = 1, this.bubbleOverride});

  final String code;

  /// The quiz screens keep «نَفّوس»'s line hidden until the answer is right.
  final double bubbleOpacity;

  /// Screens whose line carries live progress (C19 counts the badges left)
  /// replace the stored copy at run time.
  final String? bubbleOverride;

  @override
  Widget build(BuildContext context) {
    final spec = kPanels[code];
    if (spec == null) return const SizedBox.shrink();
    final c = AppScope.of(context).content;
    final m = spec.mascot;

    return Positioned(
      top: spec.top.toDouble(),
      left: 0,
      right: 0,
      bottom: 0,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(child: SvgPicture.asset(spec.bg, fit: BoxFit.fill)),
          if (m != null)
            Positioned(
              left: m[0],
              top: m[1],
              width: m[2],
              height: m[3],
              child: _pngMascots.contains(code)
                  ? Image.asset('assets/img/${code}_pm.png', fit: BoxFit.contain)
                  : SvgPicture.asset('assets/svg/panels/${code}_pm.svg', fit: BoxFit.contain),
            ),
          for (final b in spec.bubbles)
            if ((bubbleOverride ?? c.t(b.key)).trim().isNotEmpty)
            Positioned(
              left: b.left,
              right: b.right,
              top: b.top,
              child: Opacity(
                opacity: bubbleOpacity,
                child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 38, vertical: 30),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFFFFFEF8), Color(0xFFF8EDD6)],
                  ),
                  border: Border.all(color: NafasColors.gold2, width: 2),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                    bottomRight: Radius.circular(40),
                    bottomLeft: Radius.circular(8),
                  ),
                  boxShadow: const [
                    BoxShadow(color: Color(0x99000000), offset: Offset(0, 22), blurRadius: 40, spreadRadius: -18)
                  ],
                ),
                child: Text(bubbleOverride ?? c.t(b.key),
                    style: TextStyle(
                        fontFamily: NafasFonts.body,
                        fontSize: b.fontSize,
                        height: 1.55,
                        color: const Color(0xFF0B4C3D))),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
