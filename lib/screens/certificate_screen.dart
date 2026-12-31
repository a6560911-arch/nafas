import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../app_state.dart';
import '../theme/nafas_theme.dart';
import '../widgets/chrome_bar.dart';
import '../widgets/design_canvas.dart';
import '../widgets/kit.dart';
import '../widgets/mascot_scene.dart';

/// C18 — the certificate at the end of the child journey.
class CertificateScreen extends StatelessWidget {
  const CertificateScreen({super.key});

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
                height: 420,
                child: SvgPicture.asset('assets/svg/screens/C18_bg.svg', fit: BoxFit.fill),
              ),
            ),
            const Positioned(top: 0, left: 0, right: 0, child: ChromeBar()),

            // title
            Positioned(
              top: 210,
              left: 96,
              right: 96,
              child: GoldText(c.t('C18_2'),
                  style: const TextStyle(fontFamily: NafasFonts.display, fontWeight: FontWeight.w700, fontSize: 92, height: 1.15)),
            ),

            // the certificate
            Positioned(
              top: 480,
              left: 72,
              right: 72,
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFFF3DCA6), Color(0xFFC29B45), Color(0xFFF3DCA6)],
                  ),
                  borderRadius: BorderRadius.circular(56),
                  boxShadow: const [BoxShadow(color: Color(0x993C280A), offset: Offset(0, 40), blurRadius: 70, spreadRadius: -30)],
                ),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 70),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0xFFFFFCF4), Color(0xFFF6EBD4)],
                    ),
                    borderRadius: BorderRadius.circular(44),
                    border: Border.all(color: const Color(0x88FFF8F0), width: 3),
                  ),
                  child: Column(
                    children: [
                      Text(c.t('C18_3'),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              fontFamily: NafasFonts.body, fontSize: 38, letterSpacing: 4, color: Color(0xFF8A7439))),
                      const SizedBox(height: 10),
                      Text(c.t('C18_4'),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              fontFamily: NafasFonts.display, fontSize: 130, height: 1.5, color: Color(0xFF0B4C3D))),
                      Container(
                        height: 1,
                        margin: const EdgeInsets.symmetric(vertical: 20),
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(colors: [Color(0x00C8A24A), Color(0x8CC8A24A), Color(0x00C8A24A)]),
                        ),
                      ),
                      Text(c.t('C18_5'),
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 42, color: NafasColors.muted)),
                      const SizedBox(height: 10),
                      Text(c.t('C18_6'),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              fontFamily: NafasFonts.body, fontSize: 90, fontWeight: FontWeight.w700, color: Color(0xFF0B4C3D))),
                      const SizedBox(height: 20),
                      Text(c.t('C18_7'),
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 38, color: NafasColors.muted)),
                      const SizedBox(height: 36),
                      Text(c.t('C18_8'),
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 70, color: NafasColors.gold, letterSpacing: 12)),
                    ],
                  ),
                ),
              ),
            ),

            Positioned(left: 0, right: 0, bottom: 0, child: MascotScene(speech: c.t('C18_10'))),

            Positioned(
              left: 88,
              right: 88,
              bottom: 150,
              child: NafasButton(
                label: c.t('C18_9'),
                tone: NafasButtonTone.gold,
                onTap: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}
