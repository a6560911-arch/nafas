import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../app_state.dart';
import '../data/screen_specs.dart';
import '../navigation.dart';
import '../theme/nafas_theme.dart';
import '../widgets/chrome_bar.dart';
import '../widgets/design_canvas.dart';
import '../widgets/kit.dart';
import '../widgets/mascot_scene.dart';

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
    final item = spec.cards.isNotEmpty ? spec.cards.first : null;

    return Scaffold(
      backgroundColor: NafasColors.sf2,
      body: DesignCanvas(
        child: Stack(
          children: [
            Positioned.fill(child: DecoratedBox(decoration: const BoxDecoration(gradient: NafasGradients.pageTop))),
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
            const Positioned(top: 0, left: 0, right: 0, child: ChromeBar()),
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
              top: 620,
              left: 72,
              right: 72,
              child: NafasCard(
                padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 56),
                child: Row(
                  children: [
                    if (item?.icon != null)
                      SvgPicture.asset(item!.icon!, width: 110, height: 110),
                    if (item?.icon != null) const SizedBox(width: 30),
                    Expanded(
                      child: Text(item?.title != null ? c.t(item!.title!) : c.t('C08_5'),
                          style: const TextStyle(
                              fontFamily: NafasFonts.body, fontSize: 66, fontWeight: FontWeight.w700, color: NafasColors.ink)),
                    ),
                  ],
                ),
              ),
            ),

            // the two answers
            Positioned(
              top: 880,
              left: 72,
              right: 72,
              child: Row(
                children: [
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

            Positioned(left: 0, right: 0, bottom: 0, child: MascotScene(speech: c.t('C08_8'), mascotWidth: 360, mascotHeight: 430)),

            if (_picked != null)
              Positioned(
                left: 88,
                right: 88,
                bottom: 150,
                child: NafasButton(
                  label: c.t('C08_11'),
                  tone: NafasButtonTone.gold,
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
    final right = index == 0; // «بيزعّل نفسي» is the answer for the first item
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
