import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../app_state.dart';
import '../theme/nafas_theme.dart';
import '../widgets/design_canvas.dart';
import '../widgets/kit.dart';
import '../widgets/hero_panel.dart';
import '../widgets/nav_bar.dart';
import '../navigation.dart';

/// C19 — the badge shelf.
class BadgesScreen extends StatelessWidget {
  const BadgesScreen({super.key});

  /// glyph key and label key for each of the six badges. Whether a badge is
  /// earned depends on how many stations are finished (`hookBadges()` in the
  /// live app fills them in from the saved progress).
  static const badges = <List<String>>[
    ['C19_4', 'C19_5'],
    ['C19_6', 'C19_7'],
    ['C19_8', 'C19_9'],
    ['C19_10', 'C19_11'],
    ['C19_12', 'C19_13'],
    ['C19_14', 'C19_15'],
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
            Positioned.fill(child: DecoratedBox(decoration: BoxDecoration(gradient: NafasGradients.pageTop))),
            Positioned(
              top: 0,
              left: 0,
              child: SizedBox(
                width: 1170,
                height: 560,
                child: SvgPicture.asset('assets/svg/screens/C19_bg.svg', fit: BoxFit.fill),
              ),
            ),
            Positioned(
              top: 210,
              left: 96,
              right: 96,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GoldText(c.t('C19_2'),
                      style: TextStyle(fontFamily: NafasFonts.display, fontWeight: FontWeight.w700, fontSize: 92, height: 1.15)),
                  const SizedBox(height: 14),
                  Text(c.t('C19_3'),
                      style: TextStyle(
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
                            Expanded(child: _badge(context, badges[row * 3 + i], row * 3 + i)),
                          ],
                        ],
                      ),
                    ),
                ],
              ),
            ),

            Positioned(
              left: 72,
              right: 72,
              bottom: 604,
              child: Row(
                children: [
                  Container(
                    width: 132,
                    height: 132,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(center: Alignment(-0.3, -0.4), radius: 0.9, colors: [Color(0xFFF8E3A8), Color(0xFFC29B45)]),
                      boxShadow: [BoxShadow(color: Color(0x803C280A), offset: Offset(0, 20), blurRadius: 34, spreadRadius: -16)],
                    ),
                    child: Center(
                      child: Text(c.t('C19_4'),
                          style: TextStyle(fontFamily: NafasFonts.body, fontSize: 62, color: const Color(0xFF0B4C3D))),
                    ),
                  ),
                  const SizedBox(width: 28),
                  Expanded(
                    child: Text(
                      c.t('C19_16').replaceFirst(RegExp(r'[٠-٩0-9]+'), arNum(app.stationsDone.clamp(0, 6), app.isArabic)),
                      style: TextStyle(fontFamily: NafasFonts.body, fontSize: 44, fontWeight: FontWeight.w700, color: const Color(0xFF0B4C3D)),
                    ),
                  ),
                ],
              ),
            ),

            HeroPanel(
              code: 'C19',
              bubbleOverride: app.stationsDone >= 6
                  ? (app.isArabic ? 'كل الشارات معاك!' : 'You have all the badges!')
                  : '${app.isArabic ? 'فاضل' : ''} ${arNum((6 - app.stationsDone).clamp(0, 6), app.isArabic)} ${app.isArabic ? 'بس!' : 'to go!'}',
            ),

          ],
        ),
      ),
    );
  }

  Widget _badge(BuildContext context, List<String> badge, int index) {
    final app = AppScope.of(context);
    final c = app.content;
    final locked = index >= app.stationsDone.clamp(0, 6);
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
            child: Text(locked ? (app.isArabic ? '؟' : '?') : '★',
                style: TextStyle(
                    fontFamily: NafasFonts.body,
                    fontSize: 100,
                    color: locked ? const Color(0xFFB5A888) : const Color(0xFF0B4C3D))),
          ),
        ),
        const SizedBox(height: 16),
        Text(c.t(badge[1]),
            textAlign: TextAlign.center,
            style: TextStyle(fontFamily: NafasFonts.body, fontSize: 36, fontWeight: FontWeight.w600, color: Color(0xFF0B4C3D))),
      ],
    );
  }
}
