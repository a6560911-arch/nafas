import 'package:flutter/material.dart';

/// The Nafas palette, lifted from the app's own art direction:
/// a night-green world with gold light on cream paper.
class NafasColors {
  // paper
  static const sf = Color(0xFFFCF7EC);
  static const sf2 = Color(0xFFF8EEDA);
  static const card = Color(0xFFFFFCF4);
  static const card2 = Color(0xFFF8EDD6);
  // ink
  static const ink = Color(0xFF0B4C3D);
  static const inkBody = Color(0xFF12211D);
  static const ink2 = Color(0xFF145F4B);
  static const muted = Color(0xFF4C5B53);
  static const onHero = Color(0xFFF7EEDC);
  // night greens
  static const hero0 = Color(0xFF03150F);
  static const hero = Color(0xFF0A3D30);
  static const hero2 = Color(0xFF0B4C3D);
  static const hero3 = Color(0xFF1C7A60);
  static const mint = Color(0xFF8FD8C2);
  // gold
  static const gold = Color(0xFFC8A24A);
  static const gold2 = Color(0xFFE6C97F);
  static const gold3 = Color(0xFF9A7628);
  static const sand = Color(0xFFEBDCC0);
  // coral
  static const coral = Color(0xFFFF6B4A);
  static const coral2 = Color(0xFFD8452B);

  static const goldLine = Color(0x8FC8A24A); // rgba(200,162,74,.56)
  static const heroText = Color(0xD1F7EEDC);
}

class NafasFonts {
  static const display = 'ArefRuqaa';
  static const body = 'Alexandria';
  static const round = 'Lemonada';
}

/// Gradients the hand-drawn world leans on.
class NafasGradients {
  static const goldText = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFFEF6DF), Color(0xFFEFD49A), Color(0xFFC8A24A), Color(0xFF9C7526)],
    stops: [0.0, 0.4, 0.66, 1.0],
  );

  static const cardFace = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [NafasColors.card, NafasColors.card2],
  );

  static const buttonGreen = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF1B8A6C), NafasColors.hero3, NafasColors.hero],
    stops: [0.0, 0.46, 1.0],
  );

  static const buttonGold = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFF3DCA6), Color(0xFFE2BE74), Color(0xFFC29B45)],
    stops: [0.0, 0.45, 1.0],
  );

  static const buttonCoral = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFFF8A66), Color(0xFFF2603E), Color(0xFFC93E22)],
    stops: [0.0, 0.45, 1.0],
  );

  static const seal = RadialGradient(
    center: Alignment(-0.36, -0.52),
    radius: 1.2,
    colors: [Color(0xFFFF8E6B), Color(0xFFFF6B4A), Color(0xFFD8452B)],
    stops: [0.0, 0.38, 1.0],
  );

  static const pageTop = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [NafasColors.sf2, NafasColors.card2],
  );
}
