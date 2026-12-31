// The bottom tab bar.
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../theme/nafas_theme.dart';

/// The bottom bar with the four destinations. Its items follow the path the
/// person chose: adult, parent or child.
class NafasNavBar extends StatelessWidget {
  const NafasNavBar({super.key, required this.labels, required this.active, required this.onTap});

  final List<String> labels;
  final int active;
  final void Function(int index) onTap;

  static const _icons = [
    'M4 10.5L12 4l8 6.5V20a1 1 0 01-1 1h-4v-6H9v6H5a1 1 0 01-1-1z',
    'M4 18V9M9 18V5M14 18v-6M19 18v-9',
    'M6 3.5h9l4 4v13H6z',
    'M12 12.4a3.4 3.4 0 100-6.8 3.4 3.4 0 000 6.8zM5 20c1.6-3.6 4-5.2 7-5.2s5.4 1.6 7 5.2',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 196,
      padding: const EdgeInsets.only(top: 30),
      decoration: const BoxDecoration(
        color: Color(0xF0FCF7EC),
        border: Border(top: BorderSide(color: Color(0x59C8A24A), width: 1.5)),
        boxShadow: [BoxShadow(color: Color(0x9908281E), offset: Offset(0, -20), blurRadius: 40, spreadRadius: -30)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          for (var i = 0; i < labels.length; i++)
            GestureDetector(
              onTap: () => onTap(i),
              behavior: HitTestBehavior.opaque,
              child: Column(
                children: [
                  Container(
                    width: 84,
                    height: 56,
                    decoration: BoxDecoration(
                      color: i == active ? const Color(0x140B4C3D) : Colors.transparent,
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: Center(
                      child: SvgPicture.string(
                        '<svg width="34" height="34" viewBox="0 0 24 24" fill="none"><path d="${_icons[i]}" stroke="${i == active ? '#0B4C3D' : '#8A968E'}" stroke-width="1.9" stroke-linejoin="round" stroke-linecap="round"/></svg>',
                        width: 34,
                        height: 34,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(labels[i],
                      style: TextStyle(
                        fontFamily: NafasFonts.body,
                        fontSize: 23,
                        color: i == active ? NafasColors.ink : const Color(0xFF8A968E),
                        fontWeight: i == active ? FontWeight.w600 : FontWeight.w400,
                      )),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
