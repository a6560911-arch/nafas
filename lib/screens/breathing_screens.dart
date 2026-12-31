// C20 and the breathing exercise screens.
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../app_state.dart';
import '../navigation.dart';
import '../theme/nafas_theme.dart';
import '../widgets/breathing_orb.dart';
import '../widgets/design_canvas.dart';
import '../widgets/kit.dart';
import '../widgets/hero_panel.dart';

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
            Positioned.fill(child: DecoratedBox(decoration: BoxDecoration(gradient: NafasGradients.pageTop))),
            Positioned(
              top: 0,
              left: 0,
              child: SizedBox(
                width: 1170,
                height: 560,
                child: SvgPicture.asset('assets/svg/screens/C02_bg.svg', fit: BoxFit.fill),
              ),
            ),
            _header(context, 'C02_2', 'C02_3'),
            Positioned(
              top: 630,
              left: 0,
              right: 0,
              child: Center(child: BreathingOrb(inLabel: c.t('C02_4'), outLabel: c.t('C02_5'))),
            ),
            const HeroPanel(code: 'C02'),
            Positioned(
              left: 88,
              right: 88,
              bottom: 150,
              child: NafasButton(label: c.t('C02_6'), tone: NafasButtonTone.gold, onTap: () => openScreen(context, 'C03')),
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

/// C20 — «خُد نفس»: the calm exercise. A disc grows for four seconds while
/// «نَفّوس» says شهيق, then shrinks for six while he says زفير أطول, with the
/// seconds counting down, exactly like the live app's breath loop.
class BreatheScreen extends StatefulWidget {
  const BreatheScreen({super.key});

  @override
  State<BreatheScreen> createState() => _BreatheScreenState();
}

class _BreatheScreenState extends State<BreatheScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _loop = AnimationController(vsync: this, duration: const Duration(seconds: 10));
  bool _running = true;

  @override
  void initState() {
    super.initState();
    _loop.repeat();
  }

  @override
  void dispose() {
    _loop.dispose();
    super.dispose();
  }

  static String _ar(int n) {
    const digits = '٠١٢٣٤٥٦٧٨٩';
    return '$n'.split('').map((d) => digits[int.parse(d)]).join();
  }

  void _start() {
    if (_running) return;
    setState(() => _running = true);
    _loop.repeat();
  }

  void _stop() {
    setState(() => _running = false);
    _loop.stop();
    _loop.value = 0;
  }

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final c = app.content;
    final arabic = app.isArabic;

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
                child: SvgPicture.asset('assets/svg/screens/C20_bg.svg', fit: BoxFit.fill),
              ),
            ),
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
            // the soft halo the breathing disc sits in
            Positioned(
              top: 560,
              left: 72,
              width: 1026,
              height: 1000,
              child: SvgPicture.asset('assets/svg/screens/C20_halo.svg', fit: BoxFit.fill),
            ),
            Positioned(
              top: 750,
              left: 0,
              right: 0,
              child: Center(
                child: AnimatedBuilder(
                  animation: _loop,
                  builder: (context, _) {
                    final t = _loop.value * 10; // seconds into the ten-second cycle
                    final inhale = t < 4;
                    final p = inhale ? t / 4 : 1 - (t - 4) / 6;
                    final eased = p * p * (3 - 2 * p);
                    final count = inhale ? (4 - t).ceil().clamp(1, 4) : (10 - t).ceil().clamp(1, 6);
                    return Transform.scale(
                      scale: 0.55 + 0.45 * eased,
                      child: Container(
                        width: 560,
                        height: 560,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                              begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF145F4B), Color(0xFF0A3D30)]),
                          border: Border.all(color: const Color(0xFFE6C97F), width: 3),
                          boxShadow: const [BoxShadow(color: Color(0x990A3D30), offset: Offset(0, 30), blurRadius: 60, spreadRadius: -34)],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(inhale ? c.t('C20_4') : c.t('C20_7'),
                                style: const TextStyle(
                                    fontFamily: NafasFonts.body, fontSize: 52, fontWeight: FontWeight.w600, color: Color(0xFFF3D99B))),
                            const SizedBox(height: 6),
                            Text(arabic ? _ar(count) : '$count',
                                style: const TextStyle(
                                    fontFamily: NafasFonts.body, fontSize: 104, fontWeight: FontWeight.w700, color: Color(0xFFFCF7EC))),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            Positioned(
              top: 1560,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(onTap: _start, child: _chip(c.t('C20_9'), filled: _running)),
                  const SizedBox(width: 24),
                  GestureDetector(onTap: _stop, child: _chip(c.t('C20_10'), filled: false)),
                ],
              ),
            ),
            const HeroPanel(code: 'C20'),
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
        gradient: filled ? const LinearGradient(colors: [Color(0xFF3E9B6E), Color(0xFF1E6A4B)]) : null,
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
                color: filled ? const Color(0xFFFFF6E6) : NafasColors.ink)),
      ),
    );
  }
}
