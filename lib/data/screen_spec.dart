// The shape of a content screen: title, subtitle, cards, choices, seal.
/// A card inside a screen body. Cards come in a few shapes, matching the
/// hand-drawn kit: a round icon and text, a medicine-circle and text, a row of
/// answer pills, or a full-width illustration.
class CardSpec {
  const CardSpec({required this.type, this.glyph, this.title, this.body, this.icon, this.pills = const [], this.accent, this.tone, this.checked = false, this.eyebrow, this.bgFrom, this.bgTo});

  final String type;
  final String? glyph;
  final String? title;
  final String? body;
  final String? icon;
  final List<String> pills;
  final String? accent;
  final String? tone;
  final bool checked;

  /// Tinted cards (the green and blue treatment cards) bring their own colour.
  final String? eyebrow;
  final String? bgFrom;
  final String? bgTo;
}

/// Everything one screen needs to draw itself.
class ScreenSpec {
  const ScreenSpec({
    required this.code,
    this.title,
    this.sub,
    this.cta,
    this.bubble,
    this.time,
    this.seal,
    this.hasNav = false,
    this.hasBack = false,
    this.hasMascot = false,
    this.bodyTop = 640,
    this.titleTop = 210,
    this.titleSize = 92,
    this.optionType,
    this.options = const [],
    this.bgHeight = 0,
    this.pageTop,
    this.pageBottom,
    this.cards = const [],
  });

  final String code;
  final String? title;
  final String? sub;
  final String? cta;
  final String? bubble;
  final String? time;
  final String? seal;
  final bool hasNav;
  final bool hasBack;
  final bool hasMascot;
  final double bodyTop;
  final double titleTop;
  final double titleSize;
  final String? optionType;
  final List<String> options;
  final double bgHeight;
  final String? pageTop;
  final String? pageBottom;
  final List<CardSpec> cards;
}
