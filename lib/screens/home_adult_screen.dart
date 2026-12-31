import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../app_state.dart';
import '../navigation.dart';
import '../theme/nafas_theme.dart';
import '../widgets/design_canvas.dart';
import '../widgets/chrome_bar.dart';
import '../widgets/kit.dart';
import '../widgets/nav_bar.dart';

/// S04 — the adult home: the greeting, today's state, the next step and the
/// four tools, over the night-green hero.
class HomeAdultScreen extends StatelessWidget {
  const HomeAdultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final c = app.content;
    final initial = app.name.isNotEmpty ? app.name.characters.first : c.t('S04_2');
    final hasGauge = c.t('S04_9').trim().isNotEmpty;

    return Scaffold(
      backgroundColor: NafasColors.sf,
      body: DesignCanvas(
        child: Stack(
          children: [
            Positioned.fill(
              child: DecoratedBox(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [NafasColors.sf, Color(0xFFF7EDD8), Color(0xFFF1E3C8)],
                    stops: [0.0, 0.6, 1.0],
                  ),
                ),
              ),
            ),

            // hero
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: 700,
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF0A4C3B), Color(0xFF07382C), Color(0xFF04211A)],
                    stops: [0.0, 0.45, 1.0],
                  ),
                  borderRadius: BorderRadius.vertical(bottom: Radius.circular(64)),
                  boxShadow: [BoxShadow(color: Color(0xB3041E19), offset: Offset(0, 30), blurRadius: 60, spreadRadius: -30)],
                ),
              ),
            ),

            // status bar and the theme/language buttons
            Positioned(top: 0, left: 0, right: 0, child: NafasStatusBar(time: c.t('S04_30'), onDark: true)),
            const Positioned(top: 0, left: 0, right: 0, child: ChromeBar()),

            // brand
            Positioned(
              top: 150,
              right: 72,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GoldText(c.t('S04_0'),
                      style: const TextStyle(fontFamily: NafasFonts.display, fontWeight: FontWeight.w700, fontSize: 66, height: 1)),
                  const SizedBox(height: 8),
                  Text(c.t('S04_1'),
                      style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 22, letterSpacing: 2, color: Color(0x99F7EEDC))),
                ],
              ),
            ),

            // avatar
            Positioned(
              top: 156,
              left: 72,
              child: Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const RadialGradient(
                    center: Alignment(-0.32, -0.48),
                    radius: 1.2,
                    colors: [Color(0xFFFBF1DB), Color(0xFFDCC190)],
                  ),
                  border: Border.all(color: const Color(0x99E6C97F), width: 2),
                  boxShadow: const [BoxShadow(color: Color(0x99000000), offset: Offset(0, 14), blurRadius: 28, spreadRadius: -12)],
                ),
                child: Center(
                  child: Text(initial,
                      style: const TextStyle(
                          fontFamily: NafasFonts.display, fontWeight: FontWeight.w700, fontSize: 44, color: NafasColors.ink)),
                ),
              ),
            ),
            Positioned(
              top: 160,
              left: 78,
              child: Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: NafasColors.coral,
                  border: Border.all(color: const Color(0xFF07382C), width: 3),
                ),
              ),
            ),

            // greeting
            Positioned(
              top: 300,
              left: 72,
              right: 72,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(c.t('S04_3'),
                      style: const TextStyle(
                          fontFamily: NafasFonts.body, fontSize: 64, fontWeight: FontWeight.w600, color: NafasColors.onHero, height: 1.3)),
                  const SizedBox(height: 10),
                  Text(c.t('S04_4'),
                      style: const TextStyle(
                          fontFamily: NafasFonts.body, fontSize: 28, letterSpacing: .5, color: Color(0x9EF7EEDC))),
                ],
              ),
            ),

            // today's state card
            Positioned(
              top: 452,
              left: 72,
              right: 72,
              height: 430,
              child: Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [NafasColors.card, Color(0xFFF7ECD6)],
                  ),
                  borderRadius: BorderRadius.circular(48),
                  border: Border.all(color: const Color(0x66C8A24A), width: 1.5),
                  boxShadow: const [BoxShadow(color: Color(0x8C08281E), offset: Offset(0, 34), blurRadius: 60, spreadRadius: -34)],
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: 56,
                      right: 56,
                      left: hasGauge ? 330 : 56,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(c.t('S04_5'),
                              style: const TextStyle(
                                  fontFamily: NafasFonts.body, fontSize: 24, letterSpacing: 4, fontWeight: FontWeight.w600, color: NafasColors.gold3)),
                          const SizedBox(height: 10),
                          Text(c.t('S04_6'),
                              style: const TextStyle(
                                  fontFamily: NafasFonts.display, fontWeight: FontWeight.w700, fontSize: 86, height: 1.2, color: Color(0xFF0B3B30))),
                          const SizedBox(height: 6),
                          Text('${c.t('S04_7')}\n${c.t('S04_8')}',
                              style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 29, height: 1.6, color: Color(0xFF4A5A52))),
                        ],
                      ),
                    ),
                    if (hasGauge)
                      Positioned(
                        top: 46,
                        left: 44,
                        width: 300,
                        height: 300,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            SvgPicture.asset('assets/svg/home/s04_0.svg', width: 300, height: 300),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(c.t('S04_9'),
                                    style: const TextStyle(
                                        fontFamily: NafasFonts.body, fontSize: 74, fontWeight: FontWeight.w700, color: Color(0xFF0B3B30), height: 1)),
                                Text(c.t('S04_10'),
                                    style: const TextStyle(
                                        fontFamily: NafasFonts.body, fontSize: 22, letterSpacing: 2, color: Color(0xFF7A8880))),
                              ],
                            ),
                          ],
                        ),
                      ),
                    Positioned(
                      bottom: 48,
                      right: 56,
                      child: GestureDetector(
                        onTap: () => openScreen(context, 'S09'),
                        child: Container(
                          height: 72,
                          padding: const EdgeInsets.symmetric(horizontal: 30),
                          decoration: BoxDecoration(
                            color: const Color(0x80FFFFFF),
                            borderRadius: BorderRadius.circular(36),
                            border: Border.all(color: const Color(0x590B4C3D), width: 1.5),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SvgPicture.asset('assets/svg/home/s04_1.svg', width: 26, height: 26),
                              const SizedBox(width: 10),
                              Text(c.t('S04_11'),
                                  style: const TextStyle(
                                      fontFamily: NafasFonts.body, fontSize: 27, fontWeight: FontWeight.w600, color: NafasColors.ink)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // next step
            Positioned(
              top: 948,
              left: 72,
              right: 72,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sectionHeader(c.t('S04_12')),
                  const SizedBox(height: 26),
                  GestureDetector(
                    onTap: () => openScreen(context, 'A13'),
                    child: Container(
                      height: 186,
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [NafasColors.hero3, Color(0xFF083A2E)],
                        ),
                        borderRadius: BorderRadius.circular(40),
                        boxShadow: const [BoxShadow(color: Color(0x9903201A), offset: Offset(0, 28), blurRadius: 46, spreadRadius: -22)],
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 96,
                            height: 96,
                            decoration: BoxDecoration(
                              color: const Color(0x24F3D99B),
                              borderRadius: BorderRadius.circular(28),
                              border: Border.all(color: const Color(0x66E6C97F), width: 1.5),
                            ),
                            child: Center(child: SvgPicture.asset('assets/svg/home/s04_2.svg', width: 46, height: 46)),
                          ),
                          const SizedBox(width: 26),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(c.t('S04_13'),
                                    style: const TextStyle(
                                        fontFamily: NafasFonts.body, fontSize: 38, fontWeight: FontWeight.w600, color: NafasColors.onHero)),
                                const SizedBox(height: 8),
                                Text(c.t('S04_14'),
                                    style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 25, color: Color(0x99F7EEDC))),
                              ],
                            ),
                          ),
                          SvgPicture.asset('assets/svg/home/s04_3.svg', width: 34, height: 34),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // tools
            Positioned(
              top: 1256,
              left: 72,
              right: 72,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sectionHeader(c.t('S04_15')),
                  const SizedBox(height: 26),
                  Row(
                    children: [
                      Expanded(child: _tile(context, 4, 'S04_16', 'S04_17', 'A13', false)),
                      const SizedBox(width: 26),
                      Expanded(child: _tile(context, 5, 'S04_18', 'S04_19', 'S09', false)),
                    ],
                  ),
                  const SizedBox(height: 26),
                  Row(
                    children: [
                      Expanded(child: _tile(context, 6, 'S04_20', 'S04_21', 'S07', true)),
                      const SizedBox(width: 26),
                      Expanded(child: _tile(context, 7, 'S04_22', 'S04_23', 'A08', false)),
                    ],
                  ),
                ],
              ),
            ),

            // last note
            Positioned(
              top: 1988,
              left: 72,
              right: 72,
              child: Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFF7FD8B6),
                      boxShadow: const [BoxShadow(color: Color(0x337FD8B6), blurRadius: 0, spreadRadius: 5)],
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(c.t('S04_24'),
                        style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 25, color: Color(0xFF7A8880))),
                  ),
                ],
              ),
            ),

            // emergency seal
            Positioned(
              left: 64,
              bottom: 230,
              child: GestureDetector(
                onTap: () => openScreen(context, 'S07'),
                child: Container(
                  width: 104,
                  height: 104,
                  decoration: BoxDecoration(
                    gradient: NafasGradients.seal,
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0x8CE6C97F), width: 2),
                    boxShadow: const [BoxShadow(color: Color(0x8C5A1408), offset: Offset(0, 18), blurRadius: 34, spreadRadius: -10)],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset('assets/svg/home/s04_8.svg', width: 30, height: 30),
                      const SizedBox(height: 2),
                      Text(c.t('S04_25'),
                          style: const TextStyle(
                              fontFamily: NafasFonts.body, fontSize: 23, fontWeight: FontWeight.w700, color: Color(0xFFFFF6E6))),
                    ],
                  ),
                ),
              ),
            ),

            // bottom bar
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: NafasNavBar(
                labels: [c.t('S04_26'), c.t('S04_27'), c.t('S04_28'), c.t('S04_29')],
                active: 0,
                onTap: (i) {
                  final dest = kNavDestinations[app.path] ?? kNavDestinations['adult']!;
                  if (dest[i] == 'S04') return;
                  openScreen(context, dest[i]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Row(
      children: [
        Text(title,
            style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 30, fontWeight: FontWeight.w700, color: Color(0xFF0B3B30))),
        const SizedBox(width: 18),
        Expanded(
          child: Container(
            height: 1,
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [Color(0x8CC8A24A), Color(0x00C8A24A)]),
            ),
          ),
        ),
      ],
    );
  }

  Widget _tile(BuildContext context, int iconIndex, String titleKey, String subKey, String target, bool emergency) {
    final c = AppScope.of(context).content;
    return GestureDetector(
      onTap: () => openScreen(context, target),
      child: Container(
        height: 224,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 30),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [NafasColors.card, Color(0xFFF6EBD4)],
          ),
          borderRadius: BorderRadius.circular(40),
          border: Border.all(color: emergency ? const Color(0x66D8452B) : const Color(0x59C8A24A), width: 1.5),
          boxShadow: const [BoxShadow(color: Color(0x8008281E), offset: Offset(0, 22), blurRadius: 40, spreadRadius: -30)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 76,
              height: 76,
              decoration: BoxDecoration(
                color: emergency ? const Color(0x1AFF6B4A) : const Color(0x120B4C3D),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: emergency ? const Color(0x4DD8452B) : const Color(0x4DC8A24A)),
              ),
              child: Center(
                child: SvgPicture.asset('assets/svg/home/s04_$iconIndex.svg', width: 40, height: 40),
              ),
            ),
            const SizedBox(height: 22),
            Text(c.t(titleKey),
                style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 32, fontWeight: FontWeight.w700, color: Color(0xFF0B3B30))),
            const SizedBox(height: 6),
            Text(c.t(subKey),
                style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 24, color: Color(0xFF6B7A72))),
          ],
        ),
      ),
    );
  }
}
