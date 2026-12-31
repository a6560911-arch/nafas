import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../app_state.dart';
import '../navigation.dart';
import '../theme/nafas_theme.dart';
import '../widgets/chrome_bar.dart';
import '../widgets/design_canvas.dart';
import '../widgets/kit.dart';
import '../widgets/hero_panel.dart';
import '../widgets/nav_bar.dart';

/// S05 — the parent home: the week at a glance, the three numbers, the two
/// things to do next, and «نَفّوس» at the foot.
class HomeParentScreen extends StatelessWidget {
  const HomeParentScreen({super.key});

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
                height: 500,
                child: SvgPicture.asset('assets/svg/screens/S05_bg.svg', fit: BoxFit.fill),
              ),
            ),
            const Positioned(top: 0, left: 0, right: 0, child: ChromeBar()),

            // emergency seal
            Positioned(
              left: 64,
              top: 110,
              child: GestureDetector(
                onTap: () => openScreen(context, 'S07'),
                child: Container(
                  width: 104,
                  height: 104,
                  decoration: BoxDecoration(
                    gradient: NafasGradients.seal,
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0x8CE6C97F), width: 2),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset('assets/svg/home/s05_4.svg', width: 30, height: 30),
                      const SizedBox(height: 2),
                      Text(c.t('S05_1'),
                          style: TextStyle(
                              fontFamily: NafasFonts.body, fontSize: 23, fontWeight: FontWeight.w700, color: Color(0xFFFFF6E6))),
                    ],
                  ),
                ),
              ),
            ),

            // title
            Positioned(
              top: 210,
              left: 96,
              right: 96,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GoldText(c.t('S05_2'),
                      style: TextStyle(fontFamily: NafasFonts.display, fontWeight: FontWeight.w700, fontSize: 92, height: 1.15)),
                  const SizedBox(height: 14),
                  Text(c.t('S05_3'),
                      style: TextStyle(
                          fontFamily: NafasFonts.body, fontSize: 34, height: 1.55, fontWeight: FontWeight.w300, color: Color(0xD1F7EEDC))),
                ],
              ),
            ),

            // body
            Positioned(
              top: 560,
              left: 72,
              right: 72,
              child: Column(
                children: [
                  // the week card
                  GestureDetector(
                    onTap: () => openScreen(context, 'A13'),
                    child: Container(
                      padding: const EdgeInsets.fromLTRB(44, 40, 44, 40),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0xFF0D4A3B), Color(0xFF062E24)],
                        ),
                        borderRadius: BorderRadius.circular(44),
                        border: Border.all(color: NafasColors.gold2, width: 1.5),
                        boxShadow: const [BoxShadow(color: Color(0x9908281E), offset: Offset(0, 30), blurRadius: 50, spreadRadius: -28)],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(c.t('S05_4'),
                              style: TextStyle(
                                  fontFamily: NafasFonts.body, fontSize: 32, fontWeight: FontWeight.w600, color: Color(0xFFF3D99B))),
                          const SizedBox(height: 6),
                          Text(c.t('S05_5'),
                              style: TextStyle(
                                  fontFamily: NafasFonts.body, fontSize: 56, fontWeight: FontWeight.w700, color: Color(0xFFFCF7EC))),
                          const SizedBox(height: 10),
                          Text(c.t('S05_6'),
                              style: TextStyle(fontFamily: NafasFonts.body, fontSize: 30, height: 1.6, color: Color(0xCCF7EEDC))),
                          const SizedBox(height: 28),
                          Row(
                            children: [
                              Container(
                                height: 64,
                                padding: const EdgeInsets.symmetric(horizontal: 26),
                                decoration: BoxDecoration(
                                  color: const Color(0x6B041E19),
                                  borderRadius: BorderRadius.circular(32),
                                  border: Border.all(color: const Color(0x80E6C97F), width: 1.5),
                                ),
                                child: Center(
                                  child: Text(c.t('S05_7'),
                                      style: TextStyle(
                                          fontFamily: NafasFonts.body, fontSize: 28, fontWeight: FontWeight.w600, color: NafasColors.onHero)),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),

                  // three numbers
                  Row(
                    children: [
                      _stat(context, 'S05_8', 'S05_9', 'S09'),
                      const SizedBox(width: 24),
                      _stat(context, 'S05_10', 'S05_11', 'A13'),
                      const SizedBox(width: 24),
                      _stat(context, 'S05_12', 'S05_13', 'A19'),
                    ],
                  ),
                  const SizedBox(height: 28),

                  // two next steps
                  _iconCard(context, 'assets/svg/home/s05_5.svg', 'S05_14', 'S05_15', 'A13'),
                  const SizedBox(height: 28),
                  _iconCard(context, 'assets/svg/home/s05_6.svg', 'S05_16', 'S05_17', 'S09'),
                  const SizedBox(height: 26),
                  VideoLinkButton(
                    label: c.t('V01_12'),
                    onTap: () => openScreen(context, 'V01'),
                  ),
                ],
              ),
            ),

            HeroPanel(code: 'S05'),

            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: NafasNavBar(
                labels: [c.t('S05_18'), c.t('S05_19'), c.t('S05_20'), c.t('S05_21')],
                active: 0,
                onTap: (i) {
                  final dest = kNavDestinations[app.path] ?? kNavDestinations['parent']!;
                  if (dest[i] == 'S05') return;
                  openScreen(context, dest[i]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _stat(BuildContext context, String numberKey, String labelKey, String target) {
    final c = AppScope.of(context).content;
    return Expanded(
      child: GestureDetector(
        onTap: () => openScreen(context, target),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 40),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [NafasColors.sf, NafasColors.card2],
            ),
            borderRadius: BorderRadius.circular(44),
            border: Border.all(color: const Color(0x8CC8A24A), width: 1.5),
            boxShadow: const [BoxShadow(color: Color(0x8C281A06), offset: Offset(0, 40), blurRadius: 60, spreadRadius: -32)],
          ),
          child: Column(
            children: [
              Text(c.t(numberKey),
                  style: TextStyle(
                      fontFamily: NafasFonts.display, fontSize: 92, height: 1, color: Color(0xFF0B4C3D))),
              const SizedBox(height: 8),
              Text(c.t(labelKey),
                  textAlign: TextAlign.center,
                  style: TextStyle(fontFamily: NafasFonts.body, fontSize: 30, color: NafasColors.muted)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _iconCard(BuildContext context, String icon, String titleKey, String bodyKey, String target) {
    final c = AppScope.of(context).content;
    return GestureDetector(
      onTap: () => openScreen(context, target),
      child: NafasCard(
        child: Row(
          children: [
            Container(
              width: 112,
              height: 112,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment(-0.6, -0.8),
                  end: Alignment(0.6, 0.8),
                  colors: [NafasColors.hero3, NafasColors.hero],
                ),
                borderRadius: BorderRadius.circular(34),
                border: Border.all(color: const Color(0x99E6C97F), width: 2),
              ),
              child: Center(child: SvgPicture.asset(icon, width: 62, height: 62)),
            ),
            const SizedBox(width: 30),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(c.t(titleKey),
                      style: TextStyle(
                          fontFamily: NafasFonts.body, fontSize: 40, fontWeight: FontWeight.w700, color: NafasColors.inkBody)),
                  const SizedBox(height: 10),
                  Text(c.t(bodyKey),
                      style: TextStyle(fontFamily: NafasFonts.body, fontSize: 30, height: 1.6, color: NafasColors.muted)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
