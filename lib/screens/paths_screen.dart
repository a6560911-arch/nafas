// S02 — the three paths: adult, parent, child.
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../app_state.dart';
import '../theme/nafas_theme.dart';
import '../widgets/design_canvas.dart';
import '../widgets/hero_panel.dart';
import '../widgets/kit.dart';

/// S02 — «نبدأ إزاي؟»: choose a path (adult, parent, child).
class PathsScreen extends StatelessWidget {
  const PathsScreen({super.key});

  static const _flame =
      '<svg width="62" height="62" viewBox="0 0 24 24" fill="none"><path d="M12 3c2 3 5 5 5 9a5 5 0 01-10 0c0-4 3-6 5-9z" stroke="#F3D99B" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round"/></svg>';
  static const _person =
      '<svg width="62" height="62" viewBox="0 0 24 24" fill="none"><path d="M12 12.4a3.4 3.4 0 100-6.8 3.4 3.4 0 000 6.8zM5 20c1.6-3.6 4-5.2 7-5.2s5.4 1.6 7 5.2" stroke="#F3D99B" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round"/></svg>';
  static const _child =
      '<svg width="62" height="62" viewBox="0 0 24 24" fill="none"><path d="M12 4l1.8 4.4L18 10l-4.2 1.6L12 16l-1.8-4.4L6 10l4.2-1.6L12 4z" stroke="#F3D99B" stroke-width="1.6" stroke-linejoin="round"/><path d="M6 18.5h12" stroke="#F3D99B" stroke-width="1.6" stroke-linecap="round"/></svg>';
  static const _chevron =
      '<svg width="40" height="40" viewBox="0 0 24 24" fill="none"><path d="M15 5l-7 7 7 7" stroke="#C8A24A" stroke-width="2.2" stroke-linecap="round"/></svg>';
  static const _bolt =
      '<svg width="30" height="30" viewBox="0 0 24 24" fill="none"><path d="M12 3v9" stroke="#FFF6E6" stroke-width="2.6" stroke-linecap="round"/><circle cx="12" cy="17.5" r="2.4" fill="#FFF6E6"/></svg>';

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final c = app.content;
    final cards = [
      (_flame, c.t('S02_4'), c.t('S02_5'), 'adult'),
      (_person, c.t('S02_6'), c.t('S02_7'), 'parent'),
      (_child, c.t('S02_8'), c.t('S02_9'), 'child'),
    ];

    return Scaffold(
      backgroundColor: NafasColors.sf2,
      body: DesignCanvas(
        child: Stack(
          children: [
            Positioned.fill(
              child: DecoratedBox(decoration: BoxDecoration(gradient: NafasGradients.pageTop)),
            ),
            Positioned(top: 0, left: 0, child: SvgPicture.asset('assets/svg/s02_header.svg', width: 1170, height: 560)),
            const HeroPanel(code: 'S02'),

            // emergency seal
            Positioned(
              left: 64,
              top: 110,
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
                    SvgPicture.string(_bolt, width: 30, height: 30),
                    const SizedBox(height: 2),
                    Text(c.t('S02_1'),
                        style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 23, fontWeight: FontWeight.w700, color: Color(0xFFFFF6E6))),
                  ],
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
                  GoldText(c.t('S02_2'),
                      style: const TextStyle(fontFamily: NafasFonts.display, fontWeight: FontWeight.w700, fontSize: 92, height: 1.15)),
                  const SizedBox(height: 14),
                  Text(c.t('S02_3'),
                      style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 34, height: 1.55, fontWeight: FontWeight.w300, color: Color(0xD1F7EEDC))),
                ],
              ),
            ),

            // the three paths
            Positioned(
              top: 640,
              left: 72,
              right: 72,
              child: Column(
                children: [
                  for (final card in cards) ...[
                    NafasCard(
                      onTap: () {
                        app.setPath(card.$4);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(card.$2), duration: const Duration(milliseconds: 900)),
                        );
                      },
                      child: Row(
                        children: [
                          Container(
                            width: 112,
                            height: 112,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: const Alignment(-0.6, -0.8),
                                end: const Alignment(0.6, 0.8),
                                colors: [NafasColors.hero3, NafasColors.hero],
                              ),
                              borderRadius: BorderRadius.circular(34),
                              border: Border.all(color: const Color(0x99E6C97F), width: 2),
                            ),
                            child: Center(child: SvgPicture.string(card.$1, width: 62, height: 62)),
                          ),
                          const SizedBox(width: 30),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(card.$2,
                                    style: TextStyle(
                                        fontFamily: NafasFonts.body, fontSize: 40, fontWeight: FontWeight.w700, color: NafasColors.inkBody)),
                                const SizedBox(height: 10),
                                Text(card.$3,
                                    style: TextStyle(fontFamily: NafasFonts.body, fontSize: 30, height: 1.6, color: NafasColors.muted)),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          SvgPicture.string(_chevron, width: 40, height: 40),
                        ],
                      ),
                    ),
                    const SizedBox(height: 28),
                  ],
                  const SizedBox(height: 6),
                  Text(c.t('S02_10'),
                      textAlign: TextAlign.center,
                      style: TextStyle(fontFamily: NafasFonts.body, fontSize: 28, color: NafasColors.muted)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}