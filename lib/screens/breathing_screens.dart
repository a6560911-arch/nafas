import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../app_state.dart';
import '../navigation.dart';
import '../theme/nafas_theme.dart';
import '../widgets/breathing_orb.dart';
import '../widgets/chrome_bar.dart';
import '../widgets/design_canvas.dart';
import '../widgets/kit.dart';
import '../widgets/mascot_scene.dart';

/// C02 — «أنا نَفَس»: the first meeting, with one slow breath.
class MeetScreen extends StatelessWidget {
  const MeetScreen({super.key});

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
                child: SvgPicture.asset('assets/svg/screens/C02_bg.svg', fit: BoxFit.fill),
              ),
            ),
            const Positioned(top: 0, left: 0, right: 0, child: ChromeBar()),
            _header(context, 'C02_2', 'C02_3'),
            Positioned(
              top: 700,
              left: 0,
              right: 0,
              child: Center(child: BreathingOrb(inLabel: c.t('C02_4'), outLabel: c.t('C02_5'))),
            ),
            Positioned(left: 0, right: 0, bottom: 0, child: MascotScene(speech: c.t('C02_7'), mascotWidth: 380, mascotHeight: 450)),
            Positioned(
              left: 88,
              right: 88,
              bottom: 150,
              child: NafasButton(label: c.t('C02_6'), onTap: () => openScreen(context, 'C03')),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header(BuildContext context, String titleKey, String subKey) {
    final c = AppScope.of(context).content;
    return Positioned(
      top: 210,
      left: 96,
      right: 96,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GoldText(c.t(titleKey),
              style: const TextStyle(fontFamily: NafasFonts.display, fontWeight: FontWeight.w700, fontSize: 92, height: 1.15)),
          const SizedBox(height: 14),
          Text(c.t(subKey),
              style: const TextStyle(
                  fontFamily: NafasFonts.body, fontSize: 34, height: 1.55, fontWeight: FontWeight.w300, color: Color(0xD1F7EEDC))),
        ],
      ),
    );
  }
}

/// C20 — «خُد نفس»: the calm exercise, with the two chips under the circle.
class BreatheScreen extends StatelessWidget {
  const BreatheScreen({super.key});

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
                child: SvgPicture.asset('assets/svg/screens/C20_bg.svg', fit: BoxFit.fill),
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
                  GoldText(c.t('C20_2'),
                      style: const TextStyle(fontFamily: NafasFonts.display, fontWeight: FontWeight.w700, fontSize: 92, height: 1.15)),
                  const SizedBox(height: 14),
                  Text(c.t('C20_3'),
                      style: const TextStyle(
                          fontFamily: NafasFonts.body, fontSize: 34, height: 1.55, fontWeight: FontWeight.w300, color: Color(0xD1F7EEDC))),
                ],
              ),
            ),
            Positioned(
              top: 660,
              left: 0,
              right: 0,
              child: Center(child: BreathingOrb(inLabel: c.t('C20_4'), outLabel: c.t('C20_5'), size: 660)),
            ),
            Positioned(
              top: 1420,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _chip(c.t('C20_6'), filled: true),
                  const SizedBox(width: 24),
                  _chip(c.t('C20_7'), filled: false),
                ],
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: MascotScene(speech: c.t('C20_8'), mascotWidth: 360, mascotHeight: 430),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chip(String label, {required bool filled}) {
    return Container(
      height: 76,
      padding: const EdgeInsets.symmetric(horizontal: 34),
      decoration: BoxDecoration(
        gradient: filled ? const LinearGradient(colors: [Color(0xFF145F4B), NafasColors.hero]) : null,
        color: filled ? null : const Color(0xFFFFFCF4),
        borderRadius: BorderRadius.circular(38),
        border: Border.all(color: filled ? NafasColors.gold2 : const Color(0x80C8A24A), width: 1.5),
      ),
      child: Center(
        child: Text(label,
            style: TextStyle(
                fontFamily: NafasFonts.body,
                fontSize: 32,
                fontWeight: FontWeight.w600,
                color: filled ? const Color(0xFFFBF3DE) : NafasColors.ink)),
      ),
    );
  }
}
