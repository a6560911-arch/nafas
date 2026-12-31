// S01 — the first screen.
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../app_state.dart';
import '../theme/nafas_theme.dart';
import '../widgets/design_canvas.dart';
import '../widgets/kit.dart';
import 'paths_screen.dart';

/// S01 — the first screen: نَفَس is your companion, not a diagnosis.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  static const _stripIcon1 =
      '<svg width="34" height="34" viewBox="0 0 24 24" fill="none"><circle cx="12" cy="12" r="9" stroke="#F3D99B" stroke-width="1.8" opacity=".8"/><path d="M8 12.5l2.6 2.6L16 9.5" stroke="#F3D99B" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg>';
  static const _stripIcon2 =
      '<svg width="34" height="34" viewBox="0 0 24 24" fill="none"><path d="M4 20h16M12 4v10M8 8h8" stroke="#F3D99B" stroke-width="1.8" stroke-linecap="round" opacity=".85"/></svg>';
  static const _stripIcon3 =
      '<svg width="34" height="34" viewBox="0 0 24 24" fill="none"><rect x="4.5" y="7.5" width="15" height="11" rx="3" stroke="#F3D99B" stroke-width="1.8" opacity=".85"/><path d="M9 7.5V6a3 3 0 016 0v1.5" stroke="#F3D99B" stroke-width="1.8"/></svg>';
  static const _chevron =
      '<svg width="38" height="38" viewBox="0 0 24 24" fill="none"><path d="M14 6l-6 6 6 6" stroke="#FBF3DE" stroke-width="2.6" stroke-linecap="round" stroke-linejoin="round"/></svg>';

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final c = app.content;

    return Scaffold(
      backgroundColor: NafasColors.hero0,
      body: DesignCanvas(
        child: Stack(
          children: [
            Positioned.fill(child: SvgPicture.asset('assets/svg/s01_bg.svg', fit: BoxFit.fill)),

            // wordmark + tagline
            Positioned(
              top: 236,
              left: 0,
              right: 0,
              child: Column(
                children: [
                  GoldText(
                    c.t('S01_0'),
                    style: const TextStyle(fontFamily: NafasFonts.display, fontWeight: FontWeight.w700, fontSize: 150, height: 1.1),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    c.t('S01_1'),
                    style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 34, color: Color(0xB8F7EEDC), letterSpacing: 6),
                  ),
                ],
              ),
            ),

            // promise
            Positioned(
              top: 470,
              left: 120,
              right: 120,
              child: Text.rich(
                TextSpan(children: [
                  TextSpan(text: '${c.t('S01_2')}\n'),
                  TextSpan(
                    text: c.t('S01_3'),
                    style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFFFBEBBF)),
                  ),
                ]),
                textAlign: TextAlign.center,
                textDirection: app.isArabic ? TextDirection.rtl : TextDirection.ltr,
                style: TextStyle(
                  fontFamily: NafasFonts.body,
                  fontSize: 42,
                  height: 1.65,
                  fontWeight: FontWeight.w300,
                  color: NafasColors.onHero,
                ),
              ),
            ),

            // mascot
            const Positioned(top: 660, left: 0, right: 0, child: Center(child: Mascot())),

            // the three promises strip
            Positioned(
              top: 1130,
              left: 88,
              right: 88,
              height: 150,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: const Color(0x12F7EEDC),
                  borderRadius: BorderRadius.circular(40),
                  border: Border.all(color: const Color(0x47E6C97F), width: 1.5),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _stripItem(_stripIcon1, c.t('S01_4')),
                    _stripItem(_stripIcon2, c.t('S01_5')),
                    _stripItem(_stripIcon3, c.t('S01_6')),
                  ],
                ),
              ),
            ),

            // start
            Positioned(
              left: 88,
              right: 88,
              bottom: 170,
              child: NafasButton(
                label: c.t('S01_7'),
                icon: SvgPicture.string(_chevron),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const PathsScreen()),
                ),
              ),
            ),

            const Positioned(left: 0, right: 0, bottom: 110, child: PageDots(count: 3, index: 0)),
          ],
        ),
      ),
    );
  }

  Widget _stripItem(String icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgPicture.string(icon),
        const SizedBox(height: 10),
        Text(label, style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 24, color: Color(0xD1F7EEDC))),
      ],
    );
  }
}
