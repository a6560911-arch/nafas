import 'package:flutter/material.dart';

import '../theme/nafas_theme.dart';
import 'kit.dart';

/// «نَفّوس» at the foot of a screen with his speech bubble.
class MascotScene extends StatelessWidget {
  const MascotScene({super.key, required this.speech});

  final String speech;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 592,
      child: Stack(
        children: [
          Positioned(
            left: 40,
            bottom: 40,
            child: const Mascot(width: 330, height: 392),
          ),
          Positioned(
            left: 420,
            right: 60,
            top: 170,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 38, vertical: 30),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFFFFFEF8), Color(0xFFF8EDD6)],
                ),
                border: Border.all(color: NafasColors.gold2, width: 2),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                  bottomLeft: Radius.circular(8),
                ),
                boxShadow: const [BoxShadow(color: Color(0x99000000), offset: Offset(0, 22), blurRadius: 40, spreadRadius: -18)],
              ),
              child: Text(speech,
                  style: const TextStyle(
                      fontFamily: NafasFonts.body, fontSize: 38, height: 1.55, color: Color(0xFF0B4C3D))),
            ),
          ),
        ],
      ),
    );
  }
}
