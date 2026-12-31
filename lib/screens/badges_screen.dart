import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../app_state.dart';
import '../theme/nafas_theme.dart';
import '../widgets/chrome_bar.dart';
import '../widgets/design_canvas.dart';
import '../widgets/kit.dart';
import '../widgets/mascot_scene.dart';
import '../widgets/nav_bar.dart';
import '../navigation.dart';

/// C19 — the badge shelf.
class BadgesScreen extends StatelessWidget {
  const BadgesScreen({super.key});

  /// glyph, label, and whether the badge is unlocked yet.
  static const badges = <List<String>>[
    ['C19_4', 'C19_5', 'open'],
    ['C19_6', 'C19_7', 'open'],
    ['C19_8', 'C19_9', 'locked'],
    ['C19_10', 'C19_11', 'locked'],
    ['C19_12', 'C19_13', 'open'],
    ['C19_14', 'C19_15', 'locked'],
  ];

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final c = app.content;

    return Scaffold(
      backgroundColor: NafasColors.sf2,
      body: DesignCanvas(
        child: Stack(
          children: [
            Positioned.fill(child: DecoratedBox(decoration: const BoxDecoration(gradient: NafasGradients.pageTop))),
            Positioned(
              top: 0,
              left: 0,
              child: SizedBox(
                width: 1170,
                height: 560,
                child: SvgPicture.asset('assets/svg/screens/C19_bg.svg', fit: BoxFit.fill),
              ),
            ),
            const Positioned(top: 0, left: 0, right: 0, child: ChromeBar()),
            Positioned(
              top: 210,
              left: 96,
              right: 96,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GoldText(c.t('C19_2'),
                      style: const TextStyle(fontFamily: NafasFonts.display, fontWeight: FontWeight.w700, fontSize: 92, height: 1.15)),
                  const SizedBox(height: 14),
                  Text(c.t('C19_3'),
                      style: const TextStyle(
                          fontFamily: NafasFonts.body, fontSize: 34, height: 1.55, fontWeight: FontWeight.w300, color: Color(0xD1F7EEDC))),
                ],
              ),
            ),

            Positioned(
              top: 600,
              left: 72,
              right: 72,
              child: Column(
                children: [
                  for (var row = 0; row < 2; row++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 60),
                      child: Row(
                        children: [
                          for (var i = 0; i < 3; i++) ...[
                            if (i > 0) const SizedBox(width: 20),
                            Expanded(child: _badge(context, badges[row * 3 + i])),
                          ],
                        ],
                      ),
                    ),
                ],
              ),
            ),

            Positioned(left: 0, right: 0, bottom: 196, child: MascotScene(speech: c.t('C19_17'))),

            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: NafasNavBar(
                labels: [c.t('S04_26'), c.t('S04_27'), c.t('S04_28'), c.t('S04_29')],
                active: 1,
                onTap: (i) {
                  final dest = kNavDestinations[app.path] ?? kNavDestinations['child']!;
                  if (dest[i] == 'C19') return;
                  openScreen(context, dest[i]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _badge(BuildContext context, List<String> badge) {
    final c = AppScope.of(context).content;
    final locked = badge[2] == 'locked';
    return Column(
      children: [
        Container(
          width: 230,
          height: 230,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: locked
                ? null
                : const RadialGradient(
                    center: Alignment(-0.3, -0.4),
                    radius: 0.9,
                    colors: [Color(0xFFF8E3A8), Color(0xFFC29B45)],
                  ),
            color: locked ? const Color(0xFFE6DCC4) : null,
            border: Border.all(color: const Color(0x99FFFFFF), width: 4),
            boxShadow: const [BoxShadow(color: Color(0x803C280A), offset: Offset(0, 20), blurRadius: 34, spreadRadius: -16)],
          ),
          child: Center(
            child: Text(c.t(badge[0]),
                style: TextStyle(
                    fontFamily: NafasFonts.body,
                    fontSize: 100,
                    color: locked ? const Color(0xFFB5A888) : const Color(0xFF0B4C3D))),
          ),
        ),
        const SizedBox(height: 16),
        Text(c.t(badge[1]),
            textAlign: TextAlign.center,
            style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 36, fontWeight: FontWeight.w600, color: Color(0xFF0B4C3D))),
      ],
    );
  }
}
