// The palette, gradients and fonts of the hand-drawn night-green world.
import 'package:flutter/material.dart';

/// The Nafas palette, lifted from the app's own art direction:
/// a night-green world with gold light on cream paper. The live app swaps the
/// paper and ink for a dark set, so every colour is read through [dark].
class NafasColors {
  /// Set once per frame from the app state before the tree is built.
  static bool dark = false;

  static Color _c(int light, int night) => Color(dark ? night : light);

  // paper
  static Color get sf => _c(0xFFFCF7EC, 0xFF0F2A23);
  static Color get sf2 => _c(0xFFF8EEDA, 0xFF123128);
  static Color get card => _c(0xFFFFFCF4, 0xFF173A2F);
  static Color get card2 => _c(0xFFF8EDD6, 0xFF1D463A);
  // ink
  static Color get ink => _c(0xFF0B4C3D, 0xFFF3EADA);
  static Color get inkBody => _c(0xFF12211D, 0xFFF3EADA);
  static Color get ink2 => _c(0xFF145F4B, 0xFFCFE3D8);
  static Color get muted => _c(0xFF4C5B53, 0xFF9FBBAF);
  static Color get onHero => _c(0xFFF7EEDC, 0xFFF3EADA);
  // night greens
  static Color get hero0 => _c(0xFF03150F, 0xFF04140F);
  static Color get hero => _c(0xFF0A3D30, 0xFF0A2A22);
  static Color get hero2 => _c(0xFF0B4C3D, 0xFF0D3B2F);
  static Color get hero3 => _c(0xFF1C7A60, 0xFF12523F);
  static Color get mint => const Color(0xFF8FD8C2);
  // gold
  static Color get gold => const Color(0xFFC8A24A);
  static Color get gold2 => const Color(0xFFE6C97F);
  static Color get gold3 => const Color(0xFF9A7628);
  static Color get sand => _c(0xFFEBDCC0, 0xFF1D3B33);
  static Color get sand2 => _c(0xFFDFCBAA, 0xFF28493E);
  // coral
  static Color get coral => const Color(0xFFFF6B4A);
  static Color get coral2 => const Color(0xFFD8452B);

  static Color get goldLine => const Color(0x8FC8A24A);
  static Color get heroText => dark ? const Color(0xFFF3EADA) : const Color(0xD1F7EEDC);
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

  static LinearGradient get cardFace => LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [NafasColors.sf, NafasColors.card2],
  );

  static LinearGradient get buttonGreen => LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [const Color(0xFF1B8A6C), NafasColors.hero3, NafasColors.hero],
    stops: const [0.0, 0.46, 1.0],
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

  static LinearGradient get pageTop => LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [NafasColors.sf2, NafasColors.card2],
  );
}
