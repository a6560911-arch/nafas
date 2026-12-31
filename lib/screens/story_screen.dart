import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../app_state.dart';
import '../navigation.dart';
import '../theme/nafas_theme.dart';
import '../widgets/design_canvas.dart';
import '../widgets/kit.dart';

/// C05 — «شجرة النَفَس»: the illustrated story screen with its own hero art,
/// the play pill, the step card and the closing button.
class StoryScreen extends StatelessWidget {
  const StoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AppScope.of(context).content;
    return Scaffold(
      backgroundColor: NafasColors.sf,
      body: DesignCanvas(
        child: Stack(
          children: [
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  // The live app's paper gradient only exists in light mode; in
                  // dark the screen falls back to the flat surface colour.
                  color: NafasColors.dark ? NafasColors.sf : null,
                  gradient: NafasColors.dark
                      ? null
                      : const LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0xFFFCF7EC), Color(0xFFF7EDD8), Color(0xFFF2E5CB)],
                          stops: [0.0, 0.55, 1.0],
                        ),
                ),
              ),
            ),
            Positioned(
              top: 132,
              left: 72,
              right: 72,
              height: 120,
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).maybePop(),
                    child: Container(
                      width: 96,
                      height: 96,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFFFFFBF0),
                        border: Border.all(color: const Color(0x80C8A24A), width: 1.5),
                      ),
                      child: Transform.rotate(
                        angle: 0,
                        child: const Icon(Icons.chevron_right, size: 46, color: Color(0xFF0B4C3D)),
                      ),
                    ),
                  ),
                  const Spacer(),
                  // the station chip leads back to the map, as in the live app
                  GestureDetector(
                    onTap: () => openScreen(context, 'C01'),
                    child: Container(
                    height: 64,
                    padding: const EdgeInsets.symmetric(horizontal: 26),
                    decoration: BoxDecoration(
                      color: const Color(0x0F0B3C30),
                      borderRadius: BorderRadius.circular(32),
                      border: Border.all(color: const Color(0x66C8A24A)),
                    ),
                    child: Center(
                      child: Text(c.t('C05_0'),
                          style: const TextStyle(
                              fontFamily: NafasFonts.body, fontSize: 28, fontWeight: FontWeight.w600, letterSpacing: 0.5, color: Color(0xFF0B4C3D))),
                    ),
                  ),
                  ),
                  const Spacer(),
                  const SizedBox(width: 96),
                ],
              ),
            ),

            // hero art
            Positioned(
              top: 250,
              left: 72,
              width: 1026,
              height: 1046,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(56),
                  boxShadow: const [
                    BoxShadow(color: Color(0x8CC8A24A), spreadRadius: 1.5),
                    BoxShadow(color: Color(0xA6FFFBF0), spreadRadius: 9),
                  ],
                ),
                child: ClipRRect(
                borderRadius: BorderRadius.circular(56),
                child: Stack(
                  children: [
                    Positioned.fill(child: SvgPicture.asset('assets/svg/screens/C05_hero.svg', fit: BoxFit.cover)),
                    Positioned(
                      left: 105,
                      top: 590,
                      width: 260,
                      height: 310,
                      child: SvgPicture.asset('assets/svg/screens/C05_mascot.svg', fit: BoxFit.fill),
                    ),
                    Positioned(
                      left: 44,
                      bottom: 44,
                      child: Container(
                        height: 104,
                        padding: const EdgeInsets.symmetric(horizontal: 34),
                        decoration: BoxDecoration(
                          color: const Color(0xF0FCF7EC),
                          borderRadius: BorderRadius.circular(52),
                          border: Border.all(color: const Color(0x8CC8A24A), width: 1.5),
                          boxShadow: const [BoxShadow(color: Color(0xB302140F), offset: Offset(0, 18), blurRadius: 34, spreadRadius: -14)],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SvgPicture.string(
                              '<svg width="34" height="34" viewBox="0 0 24 24" fill="none"><path d="M8 5.5v13l11-6.5z" fill="#0B3B30"/></svg>',
                              width: 34,
                              height: 34,
                            ),
                            const SizedBox(width: 16),
                            Text(c.t('C05_2'),
                                style: const TextStyle(
                                    fontFamily: NafasFonts.body, fontSize: 32, fontWeight: FontWeight.w600, color: Color(0xFF0B3B30))),
                            const SizedBox(width: 16),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                for (final h in [14.0, 26.0, 36.0, 20.0, 30.0, 12.0])
                                  Container(
                                    width: 4,
                                    height: h,
                                    margin: const EdgeInsets.only(left: 5),
                                    decoration: BoxDecoration(
                                      color: NafasColors.hero3,
                                      borderRadius: BorderRadius.circular(2),
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                ),
              ),
            ),

            Positioned(
              top: 250,
              left: 135,
              child: Container(
                width: 104,
                height: 104,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const RadialGradient(
                    center: Alignment(-0.36, -0.52),
                    radius: 1.2,
                    colors: [Color(0xFFFF8E6B), Color(0xFFFF6B4A), Color(0xFFD8452B)],
                    stops: [0.0, 0.38, 1.0],
                  ),
                  border: Border.all(color: const Color(0x8CE6C97F), width: 2),
                  boxShadow: const [BoxShadow(color: Color(0x8C5A1408), offset: Offset(0, 18), blurRadius: 34, spreadRadius: -10)],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.string(
                      '<svg width="30" height="30" viewBox="0 0 24 24" fill="none"><path d="M12 3v9" stroke="#FFF6E6" stroke-width="2.6" stroke-linecap="round"></path><circle cx="12" cy="17.5" r="2.4" fill="#FFF6E6"></circle><path d="M4.5 6.5C3 8.3 2 10.6 2 13" stroke="#FFF6E6" stroke-width="2" stroke-linecap="round" opacity=".55"></path><path d="M19.5 6.5C21 8.3 22 10.6 22 13" stroke="#FFF6E6" stroke-width="2" stroke-linecap="round" opacity=".55"></path></svg>',
                      width: 30,
                      height: 30,
                    ),
                    const SizedBox(height: 2),
                    Text(c.t('C05_1'),
                        style: const TextStyle(
                            fontFamily: NafasFonts.body, fontSize: 23, fontWeight: FontWeight.w700, letterSpacing: 0.5, color: Color(0xFFFFF6E6))),
                  ],
                ),
              ),
            ),

            // the words under the art
            Positioned(
              top: 1360,
              right: 72,
              child: Text(c.t('C05_3'),
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                      fontFamily: NafasFonts.body, fontSize: 26, letterSpacing: 5, fontWeight: FontWeight.w600, color: Color(0xFF9A7628))),
            ),
            Positioned(
              top: 1400,
              right: 72,
              left: 72,
              child: Text(c.t('C05_4'),
                  style: const TextStyle(
                      fontFamily: NafasFonts.display, fontWeight: FontWeight.w700, fontSize: 118, height: 1.3, color: Color(0xFF0B3B30))),
            ),
            Positioned(
              top: 1590,
              right: 72,
              left: 72,
              child: Text.rich(
                TextSpan(children: [
                  TextSpan(
                      text: '${c.t('C05_5')}\n',
                      style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 38, height: 1.75, color: Color(0xFF3B4A44))),
                  TextSpan(
                      text: c.t('C05_6'),
                      style: const TextStyle(
                          fontFamily: NafasFonts.body, fontSize: 38, height: 1.75, fontWeight: FontWeight.w600, color: Color(0xFF0B4C3D))),
                ]),
              ),
            ),

            // the step card
            Positioned(
              top: 1790,
              right: 72,
              left: 72,
              height: 300,
              child: Container(
                padding: const EdgeInsets.fromLTRB(44, 44, 44, 0),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFFFFFCF3), Color(0xFFF7ECD6)]),
                  borderRadius: BorderRadius.circular(44),
                  border: Border.all(color: const Color(0x73C8A24A), width: 1.5),
                  boxShadow: const [BoxShadow(color: Color(0x800A281E), offset: Offset(0, 26), blurRadius: 50, spreadRadius: -30)],
                ),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 26),
                        Text(c.t('C05_8'),
                            style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 36, fontWeight: FontWeight.w700, color: Color(0xFF0B4C3D))),
                        const SizedBox(height: 12),
                        Text(c.t('C05_9'),
                            style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 34, height: 1.7, color: Color(0xFF41514A))),
                      ],
                    ),
                    Positioned(
                      top: -74,
                      right: 0,
                      child: Container(
                        width: 96,
                        height: 96,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const RadialGradient(center: Alignment(-0.32, -0.48), radius: 1.2, colors: [Color(0xFFFFFDF4), Color(0xFFF0DDB6), Color(0xFFDCC190)]),
                          border: Border.all(color: const Color(0xFFC8A24A), width: 3),
                        ),
                        child: Center(
                          child: Text(c.t('C05_7'),
                              style: const TextStyle(fontFamily: NafasFonts.display, fontSize: 52, fontWeight: FontWeight.w700, color: Color(0xFF0B4C3D))),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 28,
                      left: 0,
                      child: Row(
                        children: [
                          _dot(true),
                          const SizedBox(width: 10),
                          _dot(false),
                          const SizedBox(width: 10),
                          _dot(false),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // closing button
            Positioned(
              left: 72,
              right: 72,
              bottom: 150,
              height: 128,
              child: GestureDetector(
                onTap: () => openScreen(context, nextScreen('C05') ?? 'C06'),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(64),
                    gradient: NafasGradients.buttonGreen,
                    boxShadow: const [BoxShadow(color: Color(0x9903201A), offset: Offset(0, 30), blurRadius: 50, spreadRadius: -20)],
                  ),
                  child: Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SvgPicture.string(
                          '<svg width="40" height="40" viewBox="0 0 24 24" fill="none"><path d="M14 6l-6 6 6 6" stroke="#FBF3DE" stroke-width="2.6" stroke-linecap="round" stroke-linejoin="round"></path></svg>',
                          width: 40,
                          height: 40,
                        ),
                        const SizedBox(width: 18),
                        Text(c.t('C05_10'),
                            style: const TextStyle(
                                fontFamily: NafasFonts.body, fontSize: 44, fontWeight: FontWeight.w600, color: Color(0xFFF7EEDE))),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 86,
              left: 0,
              right: 0,
              child: Text(c.t('C05_11'),
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 28, letterSpacing: 0.5, color: Color(0xFF6B7A72))),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dot(bool on) => Container(
        width: 12,
        height: 12,
        decoration: BoxDecoration(shape: BoxShape.circle, color: on ? NafasColors.hero3 : const Color(0xFFDCC9A4)),
      );
}
