// C08 — the sorting game: does this trigger the chest or not.
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../app_state.dart';
import '../data/screen_specs.dart';
import '../navigation.dart';
import '../theme/nafas_theme.dart';
import '../widgets/design_canvas.dart';
import '../widgets/kit.dart';
import '../widgets/hero_panel.dart';

/// C08 — «لعبة الفرز»: one thing at a time, and the child says whether it
/// irritates the chest or not.
class SortGameScreen extends StatefulWidget {
  const SortGameScreen({super.key});

  @override
  State<SortGameScreen> createState() => _SortGameScreenState();
}

class _SortGameScreenState extends State<SortGameScreen> {
  int? _picked;
  bool _right = false;

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final c = app.content;
    final spec = kScreenSpecs['C08']!;

    return Scaffold(
      backgroundColor: NafasColors.sf2,
      body: DesignCanvas(
        child: Stack(
          children: [
            Positioned.fill(child: DecoratedBox(decoration: BoxDecoration(gradient: NafasGradients.pageTop))),
            if (spec.bgHeight > 0)
              Positioned(
                top: 0,
                left: 0,
                child: SizedBox(
                  width: 1170,
                  height: spec.bgHeight,
                  child: SvgPicture.asset('assets/svg/screens/C08_bg.svg', fit: BoxFit.fill),
                ),
              ),
            Positioned(
              top: 210,
              left: 96,
              right: 96,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GoldText(c.t('C08_2'),
                      style: const TextStyle(fontFamily: NafasFonts.display, fontWeight: FontWeight.w700, fontSize: 92, height: 1.15)),
                  const SizedBox(height: 14),
                  Text(c.t('C08_3'),
                      style: const TextStyle(
                          fontFamily: NafasFonts.body, fontSize: 34, height: 1.55, fontWeight: FontWeight.w300, color: Color(0xD1F7EEDC))),
                ],
              ),
            ),

            // the card to sort
            Positioned(
              top: 555,
              left: 72,
              right: 72,
              child: Transform.rotate(
                angle: -0.035,
                child: NafasCard(
                padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 34),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SvgPicture.asset('assets/svg/icons/C08_card.svg', width: 110, height: 110),
                          const SizedBox(height: 10),
                          Text(c.t('C08_5'),
                              style: TextStyle(
                                  fontFamily: NafasFonts.body, fontSize: 70, fontWeight: FontWeight.w700, color: NafasColors.ink)),
                        ],
                      ),
                    ),
                    Container(
                      width: 128,
                      height: 128,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(center: Alignment(-0.4, -0.5), colors: [Color(0xFF0E5A48), Color(0xFF06342A)]),
                        boxShadow: [BoxShadow(color: Color(0x8005201A), offset: Offset(0, 16), blurRadius: 26, spreadRadius: -12)],
                      ),
                      child: Center(child: SvgPicture.asset('assets/svg/icons/C08_med.svg', width: 64, height: 64)),
                    ),
                  ],
                  ),
                ),
              ),
            ),

            // the two answers
            Positioned(
              top: 985,
              left: 72,
              right: 72,
              child: Row(
                children: [
                  // the live app paints the two answers green (left) and red
                  // (right) regardless of which one is right; the answer for
                  // «غبار» is «بيزعّل نفسي».
                  Expanded(child: _answer(0, c.t('C08_6'), const [Color(0xFFF2603E), Color(0xFFC93E22)])),
                  const SizedBox(width: 26),
                  Expanded(child: _answer(1, c.t('C08_7'), const [Color(0xFF3E9B6E), Color(0xFF1E6A4B)])),
                ],
              ),
            ),

            if (_picked != null)
              Positioned(
                top: 1100,
                left: 0,
                right: 0,
                child: Center(
                  child: Text(c.t(_right ? 'C08_9' : 'C08_10'),
                      style: TextStyle(
                          fontFamily: NafasFonts.body,
                          fontSize: 44,
                          fontWeight: FontWeight.w700,
                          color: _right ? const Color(0xFF1E6A4B) : const Color(0xFFC93E22))),
                ),
              ),

            const HeroPanel(code: 'C08'),

            Positioned(
                left: 88,
                right: 88,
                bottom: 500,
                child: NafasButton(
                  label: c.t('UI_NEXT'),
                  tone: NafasButtonTone.green,
                  onTap: () => openScreen(context, nextScreen('C08')),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _answer(int index, String label, List<Color> colors) {
    final picked = _picked == index;
    final right = index == 0; // index 0 is «بيزعّل نفسي», the answer
    final showState = picked;
    return GestureDetector(
      onTap: () => setState(() {
        _picked = index;
        _right = right;
      }),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        height: 190,
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: colors),
          borderRadius: BorderRadius.circular(44),
          border: Border.all(color: showState ? Colors.white : NafasColors.gold2, width: 2),
          boxShadow: const [BoxShadow(color: Color(0x663C2A0A), offset: Offset(0, 22), blurRadius: 40, spreadRadius: -22)],
        ),
        child: Center(
          child: Text(label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  fontFamily: NafasFonts.body, fontSize: 42, fontWeight: FontWeight.w700, color: Color(0xFFFFF6E6))),
        ),
      ),
    );
  }
}
