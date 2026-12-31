import 'package:flutter/material.dart';

import '../app_state.dart';
import '../content.dart';
import '../navigation.dart';
import '../theme/nafas_theme.dart';
import '../widgets/chrome_bar.dart';
import '../widgets/design_canvas.dart';
import '../widgets/kit.dart';

/// The journey map the child walks: one drawn scene, the station chip, the
/// title, and the sheet at the bottom with the station's own button.
class JourneyMapScreen extends StatelessWidget {
  const JourneyMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AppScope.of(context).content;

    return Scaffold(
      backgroundColor: const Color(0xFF02120D),
      body: DesignCanvas(
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset('assets/img/S06_map.png', fit: BoxFit.cover),
            ),

            // the station chip
            Positioned(
              top: 44,
              left: 72,
              child: Container(
                height: 76,
                padding: const EdgeInsets.symmetric(horizontal: 28),
                decoration: BoxDecoration(
                  color: const Color(0x6B041E19),
                  borderRadius: BorderRadius.circular(38),
                  border: Border.all(color: const Color(0x80E6C97F), width: 1.5),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.star_rounded, size: 30, color: Color(0xFFE6C97F)),
                    const SizedBox(width: 12),
                    Text(c.t('S06_0'),
                        style: const TextStyle(
                            fontFamily: NafasFonts.body,
                            fontSize: 32,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFFF3EADA))),
                  ],
                ),
              ),
            ),

            // the title, centred over the map
            Positioned(
              top: 60,
              left: 0,
              right: 0,
              child: Column(
                children: [
                  GoldText(c.t('S06_1'),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontFamily: NafasFonts.display, fontWeight: FontWeight.w700, fontSize: 108, height: 1.15)),
                  const SizedBox(height: 2),
                  Text(c.t('S06_2'),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontFamily: NafasFonts.body, fontSize: 31, letterSpacing: 1, color: Color(0xCCF7EEDC))),
                  Container(
                    width: 170,
                    height: 2,
                    margin: const EdgeInsets.only(top: 12),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(colors: [
                        Color(0x00E6C97F),
                        Color(0xE6E6C97F),
                        Color(0x00E6C97F),
                      ]),
                    ),
                  ),
                ],
              ),
            ),

            // the coral emergency seal sits at the top-left corner
            Positioned(
              left: 64,
              top: 110,
              child: Container(
                width: 138,
                height: 104,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: Color(0xFFE8552F),
                  borderRadius: BorderRadius.all(Radius.circular(52)),
                ),
                child: Text(c.t('S06_3'),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    style: const TextStyle(
                        fontFamily: NafasFonts.body,
                        fontSize: 33,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFFFFF6E6))),
              ),
            ),

            // the sheet with the station's name and its button
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: 404,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [NafasColors.sf, const Color(0xFFF4E8D1)],
                  ),
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(72), topRight: Radius.circular(72)),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: 24,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: Container(
                          width: 76,
                          height: 7,
                          decoration: BoxDecoration(
                            color: const Color(0xFFDCC9A4),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 72,
                      left: 64,
                      right: 64,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(c.t('S06_4'),
                              style: const TextStyle(
                                  fontFamily: NafasFonts.body,
                                  fontSize: 25,
                                  letterSpacing: 5,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF9A7628))),
                          const SizedBox(height: 6),
                          Text(c.t('S06_5'),
                              style: const TextStyle(
                                  fontFamily: NafasFonts.body,
                                  fontSize: 58,
                                  fontWeight: FontWeight.w700,
                                  height: 1.2,
                                  color: Color(0xFF0B3B30))),
                          const SizedBox(height: 8),
                          Text(c.t('S06_6'),
                              style: const TextStyle(
                                  fontFamily: NafasFonts.body, fontSize: 30, color: Color(0xFF5A6A62))),
                        ],
                      ),
                    ),
                    Positioned(
                      left: 64,
                      right: 64,
                      bottom: 46,
                      height: 124,
                      child: GestureDetector(
                        onTap: () => openScreen(context, nextScreen('S06')),
                        child: Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(62),
                            gradient: const LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [Color(0xFF1B8A6C), Color(0xFF12523F), Color(0xFF0A2A22)],
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.chevron_left, size: 40, color: Color(0xFFFBF3DE)),
                              const SizedBox(width: 18),
                              Text(c.t('S06_7'),
                                  style: const TextStyle(
                                      fontFamily: NafasFonts.body,
                                      fontSize: 42,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFFF3EADA))),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const Positioned(top: 34, right: 72, child: NafasBackButton()),
            const Positioned(top: 0, left: 0, right: 0, child: ChromeBar()),
          ],
        ),
      ),
    );
  }
}
