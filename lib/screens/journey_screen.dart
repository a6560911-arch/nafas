import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../app_state.dart';
import '../theme/nafas_theme.dart';
import '../widgets/design_canvas.dart';
import '../widgets/kit.dart';

/// One station on the child journey map.
class Station {
  const Station(this.number, this.dx, this.dy, this.screens);

  final int number;
  final double dx;
  final double dy;

  /// The screens that make up this station; all of them must be finished
  /// before the next station opens.
  final List<String> screens;
}

/// C01 — the journey map: eight stations climbing the hill.
class JourneyScreen extends StatefulWidget {
  const JourneyScreen({super.key});

  @override
  State<JourneyScreen> createState() => _JourneyScreenState();
}

class _JourneyScreenState extends State<JourneyScreen> {
  /// Positions come from the drawn map, station 1 at the bottom of the hill.
  static const stations = <Station>[
    Station(1, 872, 1978, ['C03', 'C04']),
    Station(2, 648, 1852, ['C05', 'C06']),
    Station(3, 432, 1762, ['C07', 'C08']),
    Station(4, 272, 1588, ['C09', 'C10']),
    Station(5, 446, 1414, ['C11', 'C12']),
    Station(6, 726, 1348, ['C13', 'C14']),
    Station(7, 902, 1174, ['C15', 'C16']),
    Station(8, 744, 988, ['C17']),
  ];

  /// Stations finished so far. Wired to the saved state in a later pass.
  final Set<int> _done = {};
  int? _selected;

  int get _current {
    for (final s in stations) {
      if (!_done.contains(s.number)) return s.number;
    }
    return stations.length;
  }

  Station get _shown {
    final n = _selected ?? _current;
    return stations.firstWhere((s) => s.number == n, orElse: () => stations.last);
  }

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final c = app.content;

    return Scaffold(
      backgroundColor: NafasColors.hero0,
      body: DesignCanvas(
        child: Stack(
          children: [
            Positioned.fill(child: SvgPicture.asset('assets/svg/screens/C01_bg.svg', fit: BoxFit.fill)),

            // header: back, station chip, title
            Positioned(
              top: 130,
              right: 72,
              child: NafasBackButton(onTap: () => Navigator.of(context).maybePop()),
            ),
            Positioned(
              top: 140,
              left: 72,
              child: NafasChip(
                label: '${_toArabicDigits(_done.length)} من ٨ محطات',
                icon: SvgPicture.string(
                  '<svg width="26" height="26" viewBox="0 0 24 24" fill="none"><path d="M12 3l2.4 5.6L20 11l-5.6 2.4L12 19l-2.4-5.6L4 11l5.6-2.4L12 3z" fill="#E6C97F" opacity=".9"/></svg>',
                  width: 26,
                  height: 26,
                ),
              ),
            ),
            Positioned(
              top: 102,
              left: 0,
              right: 0,
              child: NafasTitle(title: c.t('C01_1'), sub: c.t('C01_2')),
            ),

            // the stations
            for (final s in stations) _stationNode(s),

            // the sheet at the bottom
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: 404,
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [NafasColors.sf, Color(0xFFF4E8D1)],
                  ),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(72)),
                  boxShadow: [BoxShadow(color: Color(0x9902100D), offset: Offset(0, -34), blurRadius: 70, spreadRadius: -24)],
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
                          decoration: BoxDecoration(color: const Color(0xFFDCC9A4), borderRadius: BorderRadius.circular(4)),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 72,
                      right: 64,
                      left: 64,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(c.t('C01_4'),
                              style: const TextStyle(
                                  fontFamily: NafasFonts.body, fontSize: 25, letterSpacing: 5, fontWeight: FontWeight.w600, color: NafasColors.gold3)),
                          const SizedBox(height: 2),
                          Text(c.t('${_stationContentPrefix(_shown.number)}_2'),
                              style: const TextStyle(
                                  fontFamily: NafasFonts.body, fontSize: 50, fontWeight: FontWeight.w700, color: Color(0xFF0B3B30), height: 1.2)),
                          const SizedBox(height: 8),
                          Text(_stepsLabel(_shown.screens.length, app.isArabic),
                              style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 30, color: Color(0xFF5A6A62))),
                        ],
                      ),
                    ),
                    Positioned(
                      left: 64,
                      right: 64,
                      bottom: 46,
                      child: NafasButton(
                        label: c.t('C01_7'),
                        height: 124,
                        icon: SvgPicture.string(
                          '<svg width="36" height="36" viewBox="0 0 24 24" fill="none"><path d="M14 6l-6 6 6 6" stroke="#FBF3DE" stroke-width="2.6" stroke-linecap="round" stroke-linejoin="round"/></svg>',
                          width: 36,
                          height: 36,
                        ),
                        onTap: () {},
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Positioned(
              left: 64,
              bottom: 428,
              child: Container(
                width: 104,
                height: 104,
                decoration: BoxDecoration(
                  gradient: NafasGradients.seal,
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0x8CE6C97F), width: 2),
                  boxShadow: const [BoxShadow(color: Color(0x8C5A1408), offset: Offset(0, 18), blurRadius: 34, spreadRadius: -10)],
                ),
                child: Center(
                  child: Text(c.t('C01_3'),
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 22, fontWeight: FontWeight.w700, color: Color(0xFFFFF6E6))),
                ),
              ),
            ),

            Positioned(top: 0, left: 0, right: 0, child: NafasStatusBar(time: c.t('C01_8'), onDark: true)),
          ],
        ),
      ),
    );
  }

  String _stationContentPrefix(int n) => const ['C03', 'C05', 'C07', 'C09', 'C11', 'C13', 'C15', 'C17'][n - 1];

  String _stepsLabel(int n, bool arabic) {
    if (!arabic) return '$n ${n == 1 ? 'step' : 'steps'}';
    if (n == 1) return 'خطوة واحدة';
    if (n == 2) return 'خطوتين';
    return '${_toArabicDigits(n)} خطوات';
  }

  static String _toArabicDigits(int n) => n.toString().split('').map((d) => '٠١٢٣٤٥٦٧٨٩'[int.parse(d)]).join();

  Widget _stationNode(Station s) {
    final done = _done.contains(s.number);
    final now = s.number == _current;
    final state = done ? 'done' : (now ? 'now' : 'lock');
    const size = 216.0;

    return Positioned(
      left: s.dx - size / 2,
      top: s.dy - size / 2,
      width: size,
      height: size,
      child: GestureDetector(
        onTap: () {
          if (state == 'lock') {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('${_toArabicDigits(s.number)} · ${AppScope.of(context).content.t('C01_9')}')),
            );
            return;
          }
          setState(() => _selected = s.number);
        },
        child: SvgPicture.string(_stationSvg(state), width: size, height: size),
      ),
    );
  }

  String _stationSvg(String state) {
    final head = '<svg width="216" height="216" viewBox="0 0 216 216" xmlns="http://www.w3.org/2000/svg">'
        '<defs><radialGradient id="disc" cx="38%" cy="30%" r="80%">'
        '<stop offset="0" stop-color="#FFFBEE"/><stop offset="60%" stop-color="#F5E7C8"/><stop offset="100%" stop-color="#E2CBA0"/>'
        '</radialGradient>'
        '<radialGradient id="glow" cx="50%" cy="50%" r="50%">'
        '<stop offset="0" stop-color="#FFE9B0" stop-opacity=".55"/><stop offset="55%" stop-color="#F0C176" stop-opacity=".18"/><stop offset="100%" stop-color="#F0C176" stop-opacity="0"/>'
        '</radialGradient></defs>';
    const cx = 108.0, cy = 108.0;
    final buf = StringBuffer(head);
    if (state == 'now') buf.write('<circle cx="$cx" cy="$cy" r="100" fill="url(#glow)"/>');
    if (state == 'lock') {
      buf.write('<circle cx="$cx" cy="$cy" r="50" fill="#0B3B2E" stroke="#E6C97F" stroke-width="3" stroke-opacity=".45"/>');
      buf.write('<circle cx="$cx" cy="$cy" r="39" fill="none" stroke="#C8A24A" stroke-opacity=".25" stroke-width="2"/>');
      buf.write('<rect x="${cx - 17}" y="${cy - 3}" width="34" height="26" rx="8" fill="none" stroke="#E6C97F" stroke-width="5" stroke-opacity=".85"/>');
      buf.write('<path d="M${cx - 10} ${cy - 3} v -9 a 10 10 0 0 1 20 0 v 9" fill="none" stroke="#E6C97F" stroke-width="5" stroke-linecap="round" stroke-opacity=".85"/>');
    } else {
      buf.write('<circle cx="$cx" cy="$cy" r="54" fill="url(#disc)" stroke="#E6C97F" stroke-width="6"/>');
      buf.write('<circle cx="$cx" cy="$cy" r="41" fill="none" stroke="#C8A24A" stroke-opacity=".4" stroke-width="2"/>');
      if (state == 'done') {
        buf.write('<path d="M${cx - 18} ${cy + 1} l 13 14 l 24 -28" fill="none" stroke="#0E5A48" stroke-width="9" stroke-linecap="round" stroke-linejoin="round"/>');
      } else {
        buf.write('<path d="M$cx ${cy - 26} c 18 9 22 27 0 44 c -22 -17 -18 -35 0 -44 z" fill="#2E8B62"/>');
        buf.write('<path d="M$cx ${cy - 14} l 0 30" fill="none" stroke="#F3D99B" stroke-width="3" stroke-linecap="round" stroke-opacity=".75"/>');
      }
    }
    buf.write('</svg>');
    return buf.toString();
  }
}
