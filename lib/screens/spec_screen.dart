// The shared renderer for every screen that is described as data in screen_specs.dart.
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../app_state.dart';
import '../content.dart';
import '../data/screen_spec.dart';
import '../navigation.dart';
import '../theme/nafas_theme.dart';
import '../widgets/design_canvas.dart';
import '../widgets/kit.dart';
import '../widgets/hero_panel.dart';
import '../widgets/settings_panel.dart';
import '../widgets/nav_bar.dart';
import 'journey_map_screen.dart';

/// Draws any of the content screens from its spec: header art, title, the
/// cards of that screen, «نَفّوس» with his line, the bottom bar and the button.
Color _hexColor(String? v, Color fallback) {
  final t = (v ?? '').trim();
  if (!t.startsWith('#') || t.length != 7) return fallback;
  return Color(int.parse(t.replaceFirst('#', '0xFF')));
}

/// The six screens the live app leaves without the gold flourish.
const _noOrnament = {'S01', 'S04', 'S06', 'C01', 'C05', 'V01'};

/// The screens whose main button the live app draws in gold.
const _goldCta = {
  'A01a', 'A01b', 'A01c', 'A02', 'A04a', 'A04b', 'A04c', 'A07a', 'A07b',
  'A07c', 'A07d', 'A08', 'A09a', 'A09b', 'A11', 'A14', 'A16', 'A20', 'C02',
  'C04', 'C06', 'C07', 'C10', 'C12', 'C14', 'C16', 'C17', 'C18', 'P06', 'P08', 'P11',
  'P12', 'P13', 'P14', 'P15', 'P20', 'P22', 'S03', 'S09', 'S10', 'S12',
};

/// screens whose cards lead nowhere, so the live app adds its own «كمّل»
const _deadEnd = {
  'A03', 'A05', 'A06', 'A10', 'A12', 'A15', 'A17', 'A18',
  'C03', 'C08', 'C11', 'C13', 'C15', 'C19', 'C20',
  'P01', 'P02', 'P03', 'P04', 'P05', 'P07', 'P09', 'P10', 'P16', 'P19', 'P21',
  'S08',
};

/// screens whose Continue pill sits up on the night panel, above «نَفّوس»
const _panelCta = {'C09', 'P17'};

/// screens whose gold button sits low, just above the night panel
const _lowCta = {'S03', 'S10'};

/// Leaves a screen for [code], first marking a child station done the way the
/// live app does when a station's primary button is used.
void _go(BuildContext context, String code) {
  AppScope.of(context).markStation(code);
  openScreen(context, code);
}

/// The gold rule with its diamond, drawn under the title.
class _OrnamentRule extends StatelessWidget {
  const _OrnamentRule();

  @override
  Widget build(BuildContext context) {
    const gold = Color(0xFFE6C97F);
    return SizedBox(
      width: 420,
      height: 30,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            left: 0,
            right: 60,
            child: Container(height: 2, color: gold.withValues(alpha: .7)),
          ),
          Positioned(
            left: 30,
            child: Transform.rotate(
              angle: 0.7854,
              child: Container(width: 17, height: 17, color: gold),
            ),
          ),
          Positioned(
            left: 0,
            child: SizedBox(
              width: 18,
              child: Container(height: 2, color: gold.withValues(alpha: .7)),
            ),
          ),
        ],
      ),
    );
  }
}

class SpecScreen extends StatelessWidget {
  const SpecScreen({super.key, required this.spec});

  final ScreenSpec spec;

  @override
  Widget build(BuildContext context) {
    if (spec.code == 'S06') return const JourneyMapScreen();
    final app = AppScope.of(context);
    final c = app.content;
    final navIndex = _navIndex(app.path, spec.code);

    return Scaffold(
      backgroundColor: NafasColors.hero0,
      body: DesignCanvas(
        child: Stack(
          children: [
            // page paper
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      _color(spec.pageTop, NafasColors.sf2),
                      _color(spec.pageBottom, NafasColors.card2),
                    ],
                  ),
                ),
              ),
            ),

            // screens the live app draws as one full-height scene (the
            // journey map) carry it behind everything else
            if (spec.code == 'S06')
              Positioned.fill(
                child: SvgPicture.asset('assets/svg/scenes/S06.svg', fit: BoxFit.cover),
              ),

            // the screen's own drawn header
            if (spec.bgHeight > 0)
              Positioned(
                top: 0,
                left: 0,
                child: SizedBox(
                  width: 1170,
                  height: spec.bgHeight,
                  child: SvgPicture.asset('assets/svg/screens/${spec.code}_bg.svg', fit: BoxFit.fill),
                ),
              ),


            // emergency seal
            if (spec.seal != null)
              Positioned(
                left: 64,
                top: 110,
                child: _Seal(label: c.t(spec.seal!)),
              ),

            // back, on the screens that have one
            if (spec.hasBack) const Positioned(top: 132, right: 72, child: NafasBackButton()),

            // title
            Positioned(
              top: spec.titleTop,
              left: 96,
              right: 96,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (spec.title != null)
                    GoldText(c.t(spec.title!),
                        style: TextStyle(
                            fontFamily: NafasFonts.display, fontWeight: FontWeight.w700, fontSize: spec.titleSize, height: 1.15)),
                  if (spec.sub != null) ...[
                    const SizedBox(height: 14),
                    Text(c.t(spec.sub!),
                        style: const TextStyle(
                            fontFamily: NafasFonts.body, fontSize: 34, height: 1.55, fontWeight: FontWeight.w300, color: Color(0xD1F7EEDC))),
                  ],
                ],
              ),
            ),

            // mascot + speech
            if (spec.hasMascot)
              HeroPanel(code: spec.code),

            // the gold flourish the live app draws under the title on almost
            // every screen
            if (!_noOrnament.contains(spec.code))
              Positioned(
                top: 388,
                right: Directionality.of(context) == TextDirection.ltr ? null : 96,
                left: Directionality.of(context) == TextDirection.ltr ? 96 : null,
                child: const _OrnamentRule(),
              ),

            // cards
            Positioned(
              top: spec.bodyTop,
              left: 72,
              right: 72,
              child: Column(
                children: [
                  // C07 lays its six sound tiles out two by two
                  if (spec.code == 'C07')
                    for (var r = 0; r < spec.cards.length; r += 2)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 26),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: spec.code == 'C07'
                                  ? _TriggerTile(card: spec.cards[r], child: _c07Tile(context, spec.cards[r]))
                                  : _card(context, spec.cards[r], r),
                            ),
                            const SizedBox(width: 26),
                            Expanded(
                              child: r + 1 < spec.cards.length
                                  ? (spec.code == 'C07'
                                      ? _TriggerTile(card: spec.cards[r + 1], child: _c07Tile(context, spec.cards[r + 1]))
                                      : _card(context, spec.cards[r + 1], r + 1))
                                  : const SizedBox(),
                            ),
                          ],
                        ),
                      )
                  else
                    if (spec.code == 'S10')
                      ..._s10Cards(c, app.isDark)
                    else if (spec.code == 'S09')
                      ..._s09Cards(c)
                    else if (spec.code == 'S03')
                      ..._s03Cards(c)
                    else if (spec.code == 'A05')
                      _A05Control(spec: spec)
                    else if (spec.code == 'C14')
                      _OrderGame(spec: spec)
                    else
                    for (var i = 0; i < spec.cards.length; i++)
                      if (_showCard(spec.cards[i], c) && !(spec.code == 'P17' && spec.cards[i].type == 'illustration'))
                      Padding(
                        padding: const EdgeInsets.only(bottom: 26),
                        child: _card(context, spec.cards[i], i),
                      ),
                  // the coral warning card the live app drops under the list
                  if (_alerts.containsKey(spec.code))
                    Padding(
                      padding: const EdgeInsets.only(bottom: 26),
                      child: _alertCard(_alerts[spec.code]!, c),
                    ),
                  // A05's own button sits in the flow, under the result card
                  if (spec.code == 'A05')
                    Padding(
                      padding: const EdgeInsets.only(top: 40),
                      child: SizedBox(
                        width: double.infinity,
                        height: 132,
                        child: NafasButton(
                          label: c.t('UI_NEXT'),
                          onTap: () => _go(context, nextScreen(spec.code)),
                        ),
                      ),
                    ),
                  // the live app hangs a "watch the video" bar off this station
                  if (spec.code == 'C13')
                    Padding(
                      padding: const EdgeInsets.only(top: 34),
                      child: VideoLinkButton(
                        label: c.t('V01_8'),
                        height: 150,
                        radius: 75,
                        fontSize: 46,
                        onTap: () => _go(context, 'V01'),
                      ),
                    ),
                ],
              ),
            ),

            // the app's own Continue button on screens that have no button of
            // their own and no forward card
            // the live app only adds it where the screen has nothing else to
            // tap: any card, button or choice counts as a way forward
            if (spec.cta == null &&
                (spec.cards.isEmpty || _deadEnd.contains(spec.code)) &&
                spec.options.isEmpty &&
                kCardTargets[spec.code] == null)
              Positioned(
                left: 72,
                right: 72,
                bottom: spec.code == 'S08' ? 260 : 520,
                height: 132,
                child: GestureDetector(
                  onTap: () => _go(context, spec.code == 'S08' ? 'A13' : nextScreen(spec.code)),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(66),
                      gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF12604C), Color(0xFF083B30)]),
                      border: Border.all(color: const Color(0x8CE6C97F), width: 2),
                      boxShadow: const [BoxShadow(color: Color(0xB303201A), offset: Offset(0, 18), blurRadius: 34, spreadRadius: -16)],
                    ),
                    child: Center(
                      child: Text(c.t('UI_NEXT'),
                          style: const TextStyle(
                              fontFamily: NafasFonts.body, fontSize: 44, fontWeight: FontWeight.w600, color: Color(0xFFF7EEDC))),
                    ),
                  ),
                ),
              ),

            // main button
            if (spec.cta != null)
              Positioned(
                left: 88,
                right: 88,
                bottom: _lowCta.contains(spec.code) ? 150 : (_panelCta.contains(spec.code) ? 520 : (spec.hasNav ? 236 : 96)),
                child: NafasButton(
                  label: c.t(spec.cta!),
                  height: _panelCta.contains(spec.code) ? 92 : 128,
                  // detail sheets close with a gold button, the two emergency
                  // screens with a coral one, everything else green
                  tone: _coralCta.contains(spec.code)
                      ? NafasButtonTone.coral
                      : (_goldCta.contains(spec.code) ? NafasButtonTone.gold : NafasButtonTone.green),
                  onTap: () => _primary(context, spec.code),
                ),
              ),

            // the small underlined "كمّل" the live app puts under the two
            // emergency screens' button
            if (spec.cta != null && _coralCta.contains(spec.code))
              Positioned(
                left: 0,
                right: 0,
                bottom: (spec.hasNav ? 236 : 96) - 54,
                child: GestureDetector(
                  onTap: () => _go(context, nextScreen(spec.code)),
                  child: Text(c.t('UI_NEXT'),
                      textAlign: TextAlign.center,
                      style: TextStyle(fontFamily: NafasFonts.body, fontSize: 30, fontWeight: FontWeight.w600, color: NafasColors.muted)),
                ),
              ),

            // bottom bar
            if (spec.hasNav)
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: NafasNavBar(
                  labels: [c.t('S04_26'), c.t('S04_27'), c.t('S04_28'), c.t('S04_29')],
                  active: navIndex,
                  onTap: (i) {
                    final dest = kNavDestinations[app.path] ?? kNavDestinations['adult']!;
                    if (dest[i] == spec.code) return;
                    openScreen(context, dest[i]);
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }

  static Color _color(String? hex, Color fallback) {
    if (hex == null) return fallback;
    final v = int.tryParse(hex.replaceFirst('#', ''), radix: 16);
    return v == null ? fallback : Color(0xFF000000 | v);
  }

  /// The live app hands each screen its own tab index (`NAV(n)`), and screens
  /// that are not tabs of their own still light one up.
  static const _navIndexFor = {'A13': 2, 'A19': 2, 'S05': 0, 'S08': 2, 'S09': 1, 'S11': 3};

  int _navIndex(String path, String code) {
    final fixed = _navIndexFor[code];
    if (fixed != null) return fixed;
    final dest = kNavDestinations[path] ?? kNavDestinations['adult']!;
    final i = dest.indexOf(code);
    return i < 0 ? 0 : i;
  }

  /// «اللغة والخط» in «حسابي» opens the language, text-size and theme panel.
  void _cardTap(BuildContext context, int index) {
    if (spec.code == 'S11' && index == 2) {
      showSettingsPanel(context);
      return;
    }
    openScreen(context, cardTarget(spec.code, index));
  }

  /// C07's tiles: a 120px icon over its label, on the cream card.
  Widget _c07Tile(BuildContext context, CardSpec card) {
    final c = AppScope.of(context).content;
    return NafasCard(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 44),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (card.icon != null) SvgPicture.asset(card.icon!, width: 120, height: 120),
          const SizedBox(height: 10),
          Text(card.pills.isNotEmpty ? c.t(card.pills.first) : '',
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontFamily: NafasFonts.body, fontSize: 42, fontWeight: FontWeight.w700, color: NafasColors.ink)),
        ],
      ),
    );
  }

  Widget _card(BuildContext context, CardSpec card, int index) {
    final app = AppScope.of(context);
    final c = app.content;
    final tappable = kCardTargets[spec.code] != null;

    Widget inner = switch (card.type) {
      'num' => _numCard(card, c),
      'check' => _checkCard(card, c),
      'icon' => _iconCard(card, c),
      'med' => _medCard(card, c),
      'pills' => _pillsCard(card, c),
      'tinted' => _tintedCard(card, c),
      'rail' => _railCard(card, c),
      'link' => _linkCard(context, card, c),
      'scale' => _scaleCard(card, c),
      'kv' => _kvCard(card, c),
      'qrow' => _qrowCard(card, c),
      'svg' => _svgCard(card, c),
      'result' => _resultCard(card, c),
      'illustration' => _illustrationCard(card, c),
      'gold' => _goldCard(card, c),
      _ => _textCard(card, c),
    };



    // the tinted and rail cards are their own surface, with no paper card
    // around them
    if (card.type == 'tinted' || card.type == 'rail') {
      return GestureDetector(
        onTap: tappable ? () => _cardTap(context, index) : null,
        child: inner,
      );
    }

    return NafasCard(
      // the full-width art cards sit close to their frame, as in the live app
      padding: card.type == 'illustration' ? const EdgeInsets.all(18) : const EdgeInsets.fromLTRB(44, 40, 44, 40),
      onTap: tappable ? () => _cardTap(context, index) : null,
      child: inner,
    );
  }

  /// A numbered step: the number in a coloured disc, then the line.
  Widget _numCard(CardSpec card, Content c) {
    final coral = card.tone == 'coral';
    return Row(
      children: [
        Container(
          width: 92,
          height: 92,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: coral
                ? const RadialGradient(center: Alignment(-0.36, -0.52), radius: 1.2, colors: [Color(0xFFFF8E6B), Color(0xFFD8452B)])
                : LinearGradient(begin: const Alignment(-0.6, -0.8), end: const Alignment(0.6, 0.8), colors: [const Color(0xFF145F4B), NafasColors.hero]),
            border: Border.all(color: NafasColors.gold2, width: 2),
          ),
          child: Center(
            child: card.icon != null
                ? SvgPicture.asset(card.icon!, width: 46, height: 46)
                : Text(card.glyph != null ? c.t(card.glyph!) : '',
                    style: const TextStyle(
                        fontFamily: NafasFonts.body, fontSize: 50, fontWeight: FontWeight.w700, color: Color(0xFFFFF6E6))),
          ),
        ),
        const SizedBox(width: 26),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(card.title != null ? c.t(card.title!) : '',
                  style: TextStyle(
                      fontFamily: NafasFonts.body, fontSize: 46, height: 1.4, fontWeight: FontWeight.w700, color: NafasColors.ink)),
              if (card.body != null) ...[
                const SizedBox(height: 6),
                Text(c.t(card.body!),
                    style: TextStyle(fontFamily: NafasFonts.body, fontSize: 32, height: 1.45, color: NafasColors.muted)),
              ],
            ],
          ),
        ),
      ],
    );
  }

  /// A checkable line: the gold-bordered box and the item.
  Widget _checkCard(CardSpec card, Content c) {
    return _CheckTile(label: card.title != null ? c.t(card.title!) : '', initial: card.checked);
  }


  Widget _iconCard(CardSpec card, Content c) {
    return Row(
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
          child: Center(
            child: card.icon != null
                ? SvgPicture.asset(card.icon!, width: 62, height: 62)
                : Text(card.glyph != null ? c.t(card.glyph!) : '',
                    style: const TextStyle(
                        fontFamily: NafasFonts.body, fontSize: 56, fontWeight: FontWeight.w700, color: Color(0xFFF3D99B))),
          ),
        ),
        const SizedBox(width: 30),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (card.title != null)
                Text(c.t(card.title!),
                    style: TextStyle(
                        fontFamily: NafasFonts.body, fontSize: 44, fontWeight: FontWeight.w700, color: NafasColors.ink)),
              if (card.body != null) ...[
                const SizedBox(height: 10),
                Text(c.t(card.body!),
                    style: TextStyle(fontFamily: NafasFonts.body, fontSize: 30, height: 1.6, color: NafasColors.muted)),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _medCard(CardSpec card, Content c) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (card.title != null)
                Text(c.t(card.title!),
                    style: TextStyle(
                        fontFamily: NafasFonts.body, fontSize: 50, height: 1.2, fontWeight: FontWeight.w700, color: NafasColors.ink)),
              if (card.body != null) ...[
                const SizedBox(height: 8),
                Text(c.t(card.body!),
                    style: TextStyle(fontFamily: NafasFonts.body, fontSize: 30, height: 1.6, color: NafasColors.muted)),
              ],
            ],
          ),
        ),
        const SizedBox(width: 34),
        Container(
          width: 128,
          height: 128,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              center: const Alignment(-0.4, -0.56),
              radius: 1.2,
              colors: [NafasColors.hero3, NafasColors.hero],
              stops: const [0.0, 0.7],
            ),
            border: Border.all(color: NafasColors.gold2, width: 3),
          ),
          child: Center(child: SvgPicture.asset(card.icon!, width: 66, height: 66)),
        ),
      ],
    );
  }

  Widget _pillsCard(CardSpec card, Content c) {
    // the live card puts its title over a row of cream chips, with the
    // medicine mark at the far end of the row
    return SizedBox(
      width: double.infinity,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (card.title != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: Text(c.t(card.title!),
                        style: TextStyle(
                            fontFamily: NafasFonts.body, fontSize: 50, height: 1.3, fontWeight: FontWeight.w700, color: NafasColors.ink)),
                  ),
                Wrap(
                  spacing: 18,
                  runSpacing: 18,
                  children: [
                    for (final k in card.pills)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 22),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFFCF4),
                          borderRadius: BorderRadius.circular(50),
                          border: Border.all(color: const Color(0x80C8A24A), width: 1.5),
                        ),
                        child: Text(c.t(k),
                            style: const TextStyle(
                                fontFamily: NafasFonts.body,
                                fontSize: 36,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF0B4C3D))),
                      ),
                  ],
                ),
              ],
            ),
          ),
          if (card.icon != null) ...[
            const SizedBox(width: 28),
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  center: const Alignment(-0.4, -0.56),
                  radius: 1.2,
                  colors: [NafasColors.hero3, NafasColors.hero],
                  stops: const [0.0, 0.7],
                ),
                border: Border.all(color: NafasColors.gold2, width: 2),
              ),
              child: Center(child: SvgPicture.asset(card.icon!, width: 64, height: 64)),
            ),
          ],
        ],
      ),
    );
  }



  /// Screens whose main button is the coral emergency button.
  static const _coralCta = {'S07', 'P18'};

  /// The warning card that sits under the list, with its two lines.
  static const _alerts = {
    'S07': ['S07_13', 'S07_14'],
    'A15': ['A15_14', null],
    'C11': ['C11_7', 'C11_8'],
  };

  Widget _alertCard(List<String?> keys, Content c) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 44, vertical: 38),
      decoration: BoxDecoration(
        gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFFFF8A66), Color(0xFFD8452B)]),
        borderRadius: BorderRadius.circular(44),
        border: Border.all(color: const Color(0xFFE6C97F), width: 1.5),
        boxShadow: const [BoxShadow(color: Color(0x99A3331C), offset: Offset(0, 26), blurRadius: 50, spreadRadius: -30)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (keys[0] != null)
            Text(c.t(keys[0]!),
                style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 46, fontWeight: FontWeight.w700, color: Color(0xFFFFF6E6))),
          if (keys.length > 1 && keys[1] != null) ...[
            const SizedBox(height: 8),
            Text(c.t(keys[1]!),
                style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 40, height: 1.5, fontWeight: FontWeight.w600, color: Color(0xFFFFF1E0))),
          ],
        ],
      ),
    );
  }

  /// A full-colour treatment card: eyebrow, big title and the line under it.
  /// A settings row: the title and its line, with a gold chevron at the end.
  Widget _linkCard(BuildContext context, CardSpec card, Content c) {
    final app = AppScope.of(context);
    // «حسابي»'s reminder row reads out the reminder that is set; nothing is
    // set yet, so the live app shows its own line instead of the 8:00 default.
    final bodyText = card.body == 'S11_6' ? (app.isArabic ? 'لسه مش متظبّط' : 'Not set yet') : c.t(card.body!);
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(c.t(card.title!),
                  style: TextStyle(fontFamily: NafasFonts.body, fontSize: 50, height: 1.2, fontWeight: FontWeight.w700, color: NafasColors.ink)),
              const SizedBox(height: 6),
              Text(bodyText,
                  style: TextStyle(fontFamily: NafasFonts.body, fontSize: 30, height: 1.6, color: NafasColors.muted)),
            ],
          ),
        ),
        const SizedBox(width: 18),
        // a plain chevron, not a mirrored icon: the live app points it the
        // same way in both languages
        SvgPicture.string(
          '<svg width="44" height="44" viewBox="0 0 24 24" fill="none"><path d="M15 5l-7 7 7 7" stroke="#C8A24A" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"/></svg>',
          width: 44,
          height: 44,
        ),
      ],
    );
  }

  /// The dark result card the live app shows above the button on S12.
  Widget _resultCard(CardSpec card, Content c) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 44, vertical: 34),
      decoration: BoxDecoration(
        gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF0D4A3B), Color(0xFF062E24)]),
        borderRadius: BorderRadius.circular(44),
        border: Border.all(color: const Color(0xFFE6C97F), width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: card.title == null ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        children: [
          if (card.eyebrow != null)
            Text(c.t(card.eyebrow!),
                textAlign: TextAlign.center,
                style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 36, height: 1.6, color: Color(0xFFF3D99B))),
          if (card.title != null)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Text(c.t(card.title!),
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 64, fontWeight: FontWeight.w700, color: Color(0xFFFCF7EC))),
            ),
          if (card.body != null)
            Text(c.t(card.body!),
                textAlign: card.title == null ? TextAlign.start : TextAlign.center,
                style: TextStyle(fontFamily: NafasFonts.body, fontSize: 36, height: 1.6, color: card.title == null ? const Color(0xFFF7EEDC) : const Color(0xD9F7EEDC))),
        ],
      ),
    );
  }

  /// The 1-5 scale rows: the question, then its bars with the picked ones lit.
  Widget _scaleCard(CardSpec card, Content c) {
    final on = (card.tone ?? '').split(',');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(c.t(card.title!),
            style: TextStyle(fontFamily: NafasFonts.body, fontSize: 50, height: 1.2, fontWeight: FontWeight.w700, color: NafasColors.ink)),
        const SizedBox(height: 26),
        Row(
          children: [
            for (var i = 0; i < card.pills.length; i++) ...[
              if (i > 0) const SizedBox(width: 10),
              Expanded(
                child: Container(
                  height: 100,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    gradient: i < on.length && on[i] == 'on'
                        ? const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF3E9B6E), Color(0xFF1E6A4B)])
                        : null,
                    color: i < on.length && on[i] == 'on' ? null : const Color(0xFFE6DCC4),
                  ),
                  child: Text(c.t(card.pills[i]),
                      style: TextStyle(
                          fontFamily: NafasFonts.body,
                          fontSize: 40,
                          fontWeight: FontWeight.w700,
                          color: i < on.length && on[i] == 'on' ? Colors.white : const Color(0xFF8A7439))),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }

  /// A small table of label and value rows, the way the live app shows dates
  /// and numbers.
  Widget _kvCard(CardSpec card, Content c) {
    final colours = (card.tone ?? '').split(',');
    final rows = <Widget>[];
    for (var i = 0; i + 1 < card.pills.length; i += 2) {
      final ci = i ~/ 2;
      rows.add(Container(
        padding: const EdgeInsets.symmetric(vertical: 30),
        decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: Color(0x59C8A24A), width: 1.5))),
        child: Row(
          children: [
            Expanded(
              child: Text(c.t(card.pills[i]),
                  style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 40, color: Color(0xFF4C5B53))),
            ),
            Text(c.t(card.pills[i + 1]),
                style: TextStyle(
                    fontFamily: NafasFonts.body,
                    fontSize: 48,
                    fontWeight: FontWeight.w700,
                    color: _hexColor(ci < colours.length ? colours[ci] : null, const Color(0xFF0B4C3D)))),
          ],
        ),
      ));
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (card.title != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Text(c.t(card.title!),
                style: TextStyle(fontFamily: NafasFonts.body, fontSize: 50, height: 1.2, fontWeight: FontWeight.w700, color: NafasColors.ink)),
          ),
        ...rows,
      ],
    );
  }

  /// A card the live app draws as a picture: the little charts on the
  /// breathing, medicine and stats screens.
  Widget _svgCard(CardSpec card, Content c) {
    final parts = (card.accent ?? '930x300').split('x');
    final w = double.tryParse(parts.first) ?? 930;
    final h = double.tryParse(parts.length > 1 ? parts[1] : '300') ?? 300;
    return SizedBox(
      width: double.infinity,
      child: AspectRatio(
        aspectRatio: w / h,
        child: SvgPicture.asset(card.icon!, fit: BoxFit.contain),
      ),
    );
  }

  /// A yes/no question with its two answers sitting beside it.
  Widget _qrowCard(CardSpec card, Content c) {
    return Row(
      children: [
        Expanded(
          child: Text(c.t(card.title!),
              style: TextStyle(fontFamily: NafasFonts.body, fontSize: 44, height: 1.5, color: NafasColors.ink)),
        ),
        for (var i = 0; i < card.pills.length; i++)
          Padding(
            padding: EdgeInsets.only(right: i == 0 ? 0 : 12, left: i == 0 ? 12 : 0),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 22),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                gradient: i == 0
                    ? const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF145F4B), Color(0xFF0A3D30)])
                    : null,
                color: i == 0 ? null : const Color(0xFFFFFCF4),
                border: Border.all(color: i == 0 ? const Color(0xFFE6C97F) : const Color(0x80C8A24A), width: 1.5),
              ),
              child: Text(c.t(card.pills[i]),
                  style: TextStyle(
                      fontFamily: NafasFonts.body,
                      fontSize: 36,
                      fontWeight: FontWeight.w600,
                      color: i == 0 ? const Color(0xFFFBF3DE) : const Color(0xFF0B4C3D))),
            ),
          ),
      ],
    );
  }

  /// The traffic-light rows on the parent's guide screen: a coloured rail with
  /// its letter on one side and the text on the other.
  Widget _railCard(CardSpec card, Content c) {
    Color hex(String? v, Color fallback) {
      if (v == null) return fallback;
      return Color(int.parse(v.replaceFirst('#', '0xFF')));
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(44),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFFFFCF4),
          border: Border.all(color: const Color(0x80C8A24A), width: 1.5),
        ),
        child: IntrinsicHeight(
          child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: 170,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [hex(card.bgFrom, const Color(0xFF3E9B6E)), hex(card.bgTo, const Color(0xFF1E6A4B))],
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 28),
                child: Text(c.t(card.glyph!),
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 70, fontWeight: FontWeight.w700, color: Colors.white)),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(44, 38, 44, 38),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(c.t(card.title!),
                        style: TextStyle(
                            fontFamily: NafasFonts.body, fontSize: 48, fontWeight: FontWeight.w700, color: hex(card.accent, const Color(0xFF0B4C3D)))),
                    const SizedBox(height: 8),
                    Text(c.t(card.body!),
                        style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 34, height: 1.6, color: Color(0xFF4C5B53))),
                  ],
                ),
              ),
            ),
          ],
        ),
        ),
      ),
    );
  }

  Widget _tintedCard(CardSpec card, Content c) {
    Color hex(String? v, Color fallback) {
      if (v == null) return fallback;
      return Color(int.parse(v.replaceFirst('#', '0xFF')));
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 54, vertical: 60),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [hex(card.bgFrom, const Color(0xFF1E7A5A)), hex(card.bgTo, const Color(0xFF0A3D30))],
        ),
        borderRadius: BorderRadius.circular(48),
        border: Border.all(color: const Color(0xFFE6C97F), width: 2),
        boxShadow: const [BoxShadow(color: Color(0x803C280A), offset: Offset(0, 30), blurRadius: 50, spreadRadius: -28)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (card.eyebrow != null)
            Text(c.t(card.eyebrow!),
                style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 34, color: Color(0xCCFFFFFF))),
          if (card.title != null)
            Padding(
              padding: const EdgeInsets.only(top: 6, bottom: 12),
              child: Text(c.t(card.title!),
                  style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 66, height: 1.3, fontWeight: FontWeight.w700, color: Colors.white)),
            ),
          if (card.body != null)
            Text(c.t(card.body!),
                style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 38, height: 1.5, color: Color(0xEBFFFFFF))),
        ],
      ),
    );
  }

  Widget _illustrationCard(CardSpec card, Content c) {
    return Column(
      children: [
        SvgPicture.asset(card.icon!, width: double.tryParse(card.tone ?? '') ?? 980),
        if (card.pills.isNotEmpty)
          // the live markup lays these labels out left-to-right, under the art
          Directionality(
            textDirection: TextDirection.ltr,
            child: Row(
            children: [
              for (final k in card.pills)
                Expanded(
                  child: Text(c.t(k),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontFamily: NafasFonts.body, fontSize: 36, fontWeight: FontWeight.w600, color: NafasColors.muted)),
                ),
            ],
            ),
          ),
      ],
    );
  }

  /// S03 — the setup form: name field, age chips, reminder switch.
  List<Widget> _s03Cards(Content c) {
    const chips = ['S03_7', 'S03_8', 'S03_9', 'S03_10'];
    return [
      Text(c.t('S03_4'),
          textAlign: TextAlign.end,
          style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 34, fontWeight: FontWeight.w600, color: Color(0xFF0B4C3D))),
      const SizedBox(height: 18),
      NafasCard(
        padding: const EdgeInsets.symmetric(horizontal: 52, vertical: 44),
        child: Row(
          children: [
            Expanded(
              child: Text(c.t('S03_5'),
                  style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 48, fontWeight: FontWeight.w600, color: Color(0xFF0B4C3D))),
            ),
            Container(width: 4, height: 58, color: const Color(0xFFC8A24A)),
          ],
        ),
      ),
      const SizedBox(height: 26),
      Text(c.t('S03_6'),
          textAlign: TextAlign.end,
          style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 34, fontWeight: FontWeight.w600, color: Color(0xFF0B4C3D))),
      const SizedBox(height: 18),
      Wrap(
        spacing: 18,
        runSpacing: 18,
        children: [
          for (var i = 0; i < chips.length; i++)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 22),
              decoration: BoxDecoration(
                color: i == 1 ? null : const Color(0xFFFFFCF4),
                gradient: i == 1
                    ? const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF145F4B), Color(0xFF0A3D30)])
                    : null,
                border: Border.all(color: i == 1 ? const Color(0xFFE6C97F) : const Color(0x80C8A24A), width: 1.5),
                borderRadius: BorderRadius.circular(50),
              ),
              child: Text(c.t(chips[i]),
                  style: TextStyle(
                      fontFamily: NafasFonts.body,
                      fontSize: 36,
                      fontWeight: FontWeight.w600,
                      color: i == 1 ? const Color(0xFFFBF3DE) : const Color(0xFF0B4C3D))),
            ),
        ],
      ),
      const SizedBox(height: 26),
      Text(c.t('S03_11'),
          textAlign: TextAlign.end,
          style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 34, fontWeight: FontWeight.w600, color: Color(0xFF0B4C3D))),
      const SizedBox(height: 18),
      NafasCard(
        padding: const EdgeInsets.symmetric(horizontal: 52, vertical: 40),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(c.t('S03_12'),
                      style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 44, fontWeight: FontWeight.w700, color: Color(0xFF0B4C3D))),
                  const SizedBox(height: 6),
                  Text(c.t('S03_13'),
                      style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 32, fontWeight: FontWeight.w400, color: Color(0xB30B4C3D))),
                ],
              ),
            ),
            Container(
              width: 130,
              height: 74,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(40),
                gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF145F4B), Color(0xFF0A3D30)]),
                border: Border.all(color: const Color(0xFFE6C97F), width: 2),
              ),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Container(width: 58, height: 58, decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFFFBEBBF))),
                ),
              ),
            ),
          ],
        ),
      ),
    ];
  }

  /// S09 — the symptom log: last seven days, symptom chips, severity bars.
  List<Widget> _s09Cards(Content c) {
    const days = ['S09_5', 'S09_6', 'S09_7', 'S09_8', 'S09_9', 'S09_10', 'S09_11'];
    const chips = ['S09_13', 'S09_14', 'S09_15', 'S09_16', 'S09_17'];
    const bars = [Color(0xFF3E9B6E), Color(0xFFE3B54A), Color(0xFFE3B54A), Color(0xFFD8D0BC), Color(0xFFD8D0BC)];
    return [
      NafasCard(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(c.t('S09_4'),
                      style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 48, fontWeight: FontWeight.w700, color: Color(0xFF0B4C3D))),
                  const SizedBox(height: 30),
                  Row(
                    children: [
                      for (var i = 0; i < days.length; i++)
                        Expanded(
                          child: Column(
                            children: [
                              Container(
                                width: 108,
                                height: 108,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: const Color(0xFFF2E7CE),
                                  border: Border.all(color: const Color(0x80C8A24A), width: 2),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(c.t(days[i]),
                                  style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 28, color: Color(0xFF4C5B53))),
                            ],
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 26),
            Container(
              width: 96,
              height: 96,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF145F4B), Color(0xFF0A3D30)]),
              ),
              child: SvgPicture.asset('assets/svg/icons/S09_0.svg', width: 64, height: 64),
            ),
          ],
        ),
      ),
      const SizedBox(height: 26),
      Text(c.t('S09_12'),
          textAlign: TextAlign.end,
          style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 34, fontWeight: FontWeight.w600, color: Color(0xFF0B4C3D))),
      const SizedBox(height: 18),
      Wrap(
        spacing: 18,
        runSpacing: 18,
        children: [
          for (var i = 0; i < chips.length; i++)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 22),
              decoration: BoxDecoration(
                color: i == 2 ? null : const Color(0xFFFFFCF4),
                gradient: i == 2
                    ? const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF145F4B), Color(0xFF0A3D30)])
                    : null,
                border: Border.all(color: i == 2 ? const Color(0xFFE6C97F) : const Color(0x80C8A24A), width: 1.5),
                borderRadius: BorderRadius.circular(50),
              ),
              child: Text(c.t(chips[i]),
                  style: TextStyle(
                      fontFamily: NafasFonts.body,
                      fontSize: 36,
                      fontWeight: FontWeight.w600,
                      color: i == 2 ? const Color(0xFFFBF3DE) : const Color(0xFF0B4C3D))),
            ),
        ],
      ),
      const SizedBox(height: 26),
      NafasCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(c.t('S09_18'),
                style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 48, fontWeight: FontWeight.w700, color: Color(0xFF0B4C3D))),
            const SizedBox(height: 22),
            Row(
              children: [
                for (var i = 0; i < bars.length; i++) ...[
                  if (i > 0) const SizedBox(width: 18),
                  Expanded(child: Container(height: 30, decoration: BoxDecoration(color: bars[i], borderRadius: BorderRadius.circular(15)))),
                ],
              ],
            ),
            const SizedBox(height: 20),
            Text(c.t('S09_19'),
                style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 34, fontWeight: FontWeight.w500, color: Color(0xB30B4C3D))),
          ],
        ),
      ),
    ];
  }

  /// S10 — the reminder screen is built at runtime in the live app: a clock
  /// card with the weekday row, the reminder line, and a switch.
  List<Widget> _s10Cards(Content c, bool dark) {
    const days = ['S10_6', 'S10_7', 'S10_8', 'S10_9', 'S10_10', 'S10_11', 'S10_12'];
    // The clock card follows the theme in the live app: cream by day, the dark
    // card surface at night.
    final face = dark ? const Color(0xFF173A2F) : const Color(0xFFFBF3E2);
    final ink = dark ? const Color(0xFFF3EADA) : const Color(0xFF0B4C3D);
    return [
      Container(
        padding: const EdgeInsets.fromLTRB(40, 70, 40, 70),
        decoration: BoxDecoration(
          color: face,
          borderRadius: BorderRadius.circular(44),
          border: Border.all(color: const Color(0x6BC8A24A), width: 1.5),
          boxShadow: const [BoxShadow(color: Color(0x2E3C280A), offset: Offset(0, 24), blurRadius: 44, spreadRadius: -20)],
        ),
        child: Column(
          children: [
            Text(c.t('S10_4'),
                textAlign: TextAlign.center,
                style: TextStyle(fontFamily: NafasFonts.display, fontSize: 210, height: 1.1, color: ink)),
            const SizedBox(height: 6),
            Text(c.t('S10_5'),
                textAlign: TextAlign.center,
                style: TextStyle(fontFamily: NafasFonts.body, fontSize: 40, fontWeight: FontWeight.w400, color: ink)),
            const SizedBox(height: 36),
            Container(height: 2, color: const Color(0x33C8A24A)),
            const SizedBox(height: 20),
            Text('الساعة',
                textAlign: TextAlign.end,
                style: TextStyle(fontFamily: NafasFonts.body, fontSize: 30, fontWeight: FontWeight.w500, color: ink.withValues(alpha: .55))),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 0; i < days.length; i++) ...[
                  if (i > 0) const SizedBox(width: 10),
                  Container(
                    width: 66,
                    height: 66,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: i == 4 ? ink : (dark ? const Color(0xFF1D463A) : const Color(0xFFF6EBD2)),
                      border: Border.all(color: const Color(0x66C8A24A), width: 1.5),
                    ),
                    child: Text(c.t(days[i]),
                        style: TextStyle(
                            fontFamily: NafasFonts.body,
                            fontSize: 28,
                            fontWeight: FontWeight.w600,
                            color: i == 4 ? face : ink)),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
      const SizedBox(height: 26),
      NafasCard(
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(c.t('S10_13'),
                      style: TextStyle(fontFamily: NafasFonts.body, fontSize: 48, fontWeight: FontWeight.w700, color: ink)),
                  const SizedBox(height: 8),
                  Text(c.t('S10_14'),
                      style: TextStyle(fontFamily: NafasFonts.body, fontSize: 38, height: 1.5, fontWeight: FontWeight.w400, color: ink.withValues(alpha: .7))),
                ],
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 26),
      NafasCard(
        padding: const EdgeInsets.symmetric(horizontal: 52, vertical: 44),
        child: Row(
          children: [
            Expanded(
              child: Text(c.t('S10_15'),
                  style: TextStyle(fontFamily: NafasFonts.body, fontSize: 48, fontWeight: FontWeight.w700, color: ink)),
            ),
            Container(
              width: 130,
              height: 74,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(40),
                gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF145F4B), Color(0xFF0A3D30)]),
                border: Border.all(color: const Color(0xFFE6C97F), width: 2),
              ),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Container(width: 58, height: 58, decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFFFBEBBF))),
                ),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 24),
      Text(c.t('S10_16'),
          textAlign: TextAlign.center,
          style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 30, height: 1.5, color: Color(0xB3F7EEDC))),
    ];
  }

  /// The live app leaves out any row whose copy is empty in this language.
  bool _showCard(CardSpec card, Content c) {
    if (card.type == 'svg' || card.type == 'illustration') return true;
    final t = card.title == null ? '' : c.t(card.title!);
    final b = card.body == null ? '' : c.t(card.body!);
    final hasText = (t + b).trim().isNotEmpty;
    if (card.type == 'med') return hasText;
    if (card.icon != null || card.pills.isNotEmpty) return true;
    return hasText;
  }

  /// The gold gradient row the live app uses to close a list (C09).
  Widget _goldCard(CardSpec card, Content c) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 46),
      decoration: BoxDecoration(
        gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFFF3DCA6), Color(0xFFC29B45)]),
        borderRadius: BorderRadius.circular(44),
        boxShadow: const [BoxShadow(color: Color(0x33000000), offset: Offset(0, 18), blurRadius: 34, spreadRadius: -16)],
      ),
      child: Text(c.t(card.title ?? ''),
          textAlign: TextAlign.center,
          style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 56, fontWeight: FontWeight.w700, color: Color(0xFF0B3B30))),
    );
  }

  Widget _textCard(CardSpec card, Content c) {
    return SizedBox(
      width: double.infinity,
      child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (card.title != null)
          Text(c.t(card.title!),
              style: TextStyle(fontFamily: NafasFonts.body, fontSize: 44, fontWeight: FontWeight.w700, color: NafasColors.ink)),
        if (card.body != null) ...[
          const SizedBox(height: 10),
          Text(c.t(card.body!),
              style: TextStyle(fontFamily: NafasFonts.body, fontSize: 30, height: 1.6, color: NafasColors.muted)),
        ],
      ],
      ),
    );
  }

  void _primary(BuildContext context, String code) {
    final target = buttonTarget(code);
    if (target == '__dial') {
      _callEmergency(context);
      return;
    }
    openScreen(context, target);
  }

  /// «دوس ١٢٣ دلوقتي» hands 123 to the phone's dialer, the way the live app
  /// does; on the web there is no dialer, so the number is shown instead.
  Future<void> _callEmergency(BuildContext context) async {
    final uri = Uri.parse('tel:123');
    var opened = false;
    try {
      opened = await launchUrl(uri);
    } catch (_) {
      opened = false;
    }
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('123'), duration: Duration(seconds: 4)),
      );
    }
  }
}

class _Seal extends StatelessWidget {
  const _Seal({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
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
          SvgPicture.string(
            '<svg width="30" height="30" viewBox="0 0 24 24" fill="none"><path d="M12 3v9" stroke="#FFF6E6" stroke-width="2.6" stroke-linecap="round"/><circle cx="12" cy="17.5" r="2.4" fill="#FFF6E6"/><path d="M4.5 6.5C3 8.3 2 10.6 2 13" stroke="#FFF6E6" stroke-width="2" stroke-linecap="round" opacity=".55"/><path d="M19.5 6.5C21 8.3 22 10.6 22 13" stroke="#FFF6E6" stroke-width="2" stroke-linecap="round" opacity=".55"/></svg>',
            width: 30,
            height: 30,
          ),
          const SizedBox(height: 2),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(label,
                  style: const TextStyle(
                      fontFamily: NafasFonts.body, fontSize: 23, fontWeight: FontWeight.w700, color: Color(0xFFFFF6E6))),
            ),
          ),
        ],
      ),
    );
  }

}

/// A05 — «اختبار التحكّم»: four questions, each answered «لأ» or «أيوه», and a
/// result card that fills itself in once all four are answered.
class _A05Control extends StatefulWidget {
  const _A05Control({required this.spec});

  final ScreenSpec spec;

  @override
  State<_A05Control> createState() => _A05ControlState();
}

class _A05ControlState extends State<_A05Control> {
  final List<int?> _answers = List<int?>.filled(4, null);

  @override
  Widget build(BuildContext context) {
    final c = AppScope.of(context).content;
    final rows = widget.spec.cards.where((x) => x.type == 'qrow').toList();
    final done = _answers.where((x) => x != null).length == rows.length;
    final yes = _answers.where((x) => x == 1).length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < rows.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 22),
            child: NafasCard(
              padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 40),
              child: Row(
                children: [
                  Expanded(
                    child: Text(c.t(rows[i].title!),
                        style: TextStyle(fontFamily: NafasFonts.body, fontSize: 44, height: 1.5, color: NafasColors.ink)),
                  ),
                  for (var k = 0; k < rows[i].pills.length; k++)
                    Padding(
                      padding: EdgeInsets.only(right: k == 0 ? 0 : 12, left: k == 0 ? 12 : 0),
                      child: GestureDetector(
                        onTap: () => setState(() => _answers[i] = k),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 22),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            gradient: _answers[i] == k
                                ? const LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [Color(0xFF145F4B), Color(0xFF0A3D30)])
                                : null,
                            color: _answers[i] == k ? null : const Color(0xFFFFFCF4),
                            border: Border.all(
                                color: _answers[i] == k ? const Color(0xFFE6C97F) : const Color(0x80C8A24A), width: 1.5),
                          ),
                          child: Text(c.t(rows[i].pills[k]),
                              style: TextStyle(
                                  fontFamily: NafasFonts.body,
                                  fontSize: 36,
                                  fontWeight: FontWeight.w600,
                                  color: _answers[i] == k ? const Color(0xFFFBF3DE) : const Color(0xFF0B4C3D))),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 52, vertical: 44),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
                begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF0D4A3B), Color(0xFF062E24)]),
            borderRadius: BorderRadius.circular(40),
            border: Border.all(color: const Color(0xFFE6C97F), width: 2),
          ),
          child: Column(
            children: [
              Text(c.t('A05_16'),
                  style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 32, color: Color(0xFFF3D99B))),
              const SizedBox(height: 6),
              Text(c.t(done ? (yes > 0 ? 'A05_17' : 'A05_21') : 'A05_23'),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontFamily: NafasFonts.body, fontSize: 64, fontWeight: FontWeight.w700, color: Color(0xFFFCF7EC))),
              const SizedBox(height: 6),
              Text('${c.t(done ? (yes > 0 ? 'A05_18' : 'A05_22') : 'A05_24')} · ${c.t('A05_19')}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontFamily: NafasFonts.body, fontSize: 32, height: 1.5, color: Color(0xD9F7EEDC))),
            ],
          ),
        ),
      ],
    );
  }
}

/// One line of a checklist: the live app lets the person tick and untick it.
class _CheckTile extends StatefulWidget {
  const _CheckTile({required this.label, required this.initial});

  final String label;
  final bool initial;

  @override
  State<_CheckTile> createState() => _CheckTileState();
}

class _CheckTileState extends State<_CheckTile> {
  late bool _on = widget.initial;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => setState(() => _on = !_on),
      child: Row(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: _on ? const LinearGradient(colors: [Color(0xFF3E9B6E), Color(0xFF1E6A4B)]) : null,
              color: _on ? null : const Color(0xFFFFFCF4),
              border: Border.all(color: _on ? NafasColors.gold2 : NafasColors.gold, width: _on ? 2 : 3),
            ),
            child: Center(
              child: _on ? const Text('✓', style: TextStyle(fontSize: 44, color: Colors.white, height: 1)) : const SizedBox.shrink(),
            ),
          ),
          const SizedBox(width: 24),
          Expanded(
            child: Text(widget.label,
                style: TextStyle(fontFamily: NafasFonts.body, fontSize: 46, fontWeight: FontWeight.w700, color: NafasColors.ink)),
          ),
        ],
      ),
    );
  }
}

/// C14 — «رتّب الخطوات»: the steps have to be tapped in the right order. Each
/// right tap turns the row green; a wrong one shakes.
class _OrderGame extends StatefulWidget {
  const _OrderGame({required this.spec});

  final ScreenSpec spec;

  @override
  State<_OrderGame> createState() => _OrderGameState();
}

class _OrderGameState extends State<_OrderGame> {
  int _step = 0;
  int? _shaking;

  @override
  Widget build(BuildContext context) {
    final c = AppScope.of(context).content;
    final rows = widget.spec.cards.where((x) => x.type == 'num').toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < rows.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 26),
            child: GestureDetector(
              onTap: () {
                if (i == _step) {
                  setState(() => _step += 1);
                } else {
                  setState(() => _shaking = i);
                  Future.delayed(const Duration(milliseconds: 620), () {
                    if (mounted) setState(() => _shaking = null);
                  });
                }
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                transform: _shaking == i ? (Matrix4.identity()..translateByDouble(10.0, 0, 0, 1)) : Matrix4.identity(),
                decoration: BoxDecoration(
                  gradient: i < _step
                      ? const LinearGradient(
                          begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF3E9B6E), Color(0xFF1E6A4B)])
                      : null,
                  borderRadius: BorderRadius.circular(36),
                ),
                child: NafasCard(
                  padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 40),
                  child: Row(
                    children: [
                      Container(
                        width: 92,
                        height: 92,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                              begin: const Alignment(-0.6, -0.8),
                              end: const Alignment(0.6, 0.8),
                              colors: [const Color(0xFF145F4B), NafasColors.hero]),
                          border: Border.all(color: NafasColors.gold2, width: 2),
                        ),
                        child: Center(
                          child: Text(rows[i].glyph != null ? c.t(rows[i].glyph!) : '',
                              style: const TextStyle(
                                  fontFamily: NafasFonts.body, fontSize: 50, fontWeight: FontWeight.w700, color: Color(0xFFFFF6E6))),
                        ),
                      ),
                      const SizedBox(width: 26),
                      Expanded(
                        child: Text(rows[i].title != null ? c.t(rows[i].title!) : '',
                            style: TextStyle(
                                fontFamily: NafasFonts.body,
                                fontSize: 46,
                                height: 1.4,
                                fontWeight: FontWeight.w700,
                                color: i < _step ? const Color(0xFFFFF6E6) : NafasColors.ink)),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// C07 — a sound tile that can be picked and unpicked, with the gold ring the
/// live app draws around the chosen ones.
class _TriggerTile extends StatefulWidget {
  const _TriggerTile({required this.card, required this.child});

  final CardSpec card;
  final Widget child;

  @override
  State<_TriggerTile> createState() => _TriggerTileState();
}

class _TriggerTileState extends State<_TriggerTile> {
  String get _key => widget.card.pills.isNotEmpty ? widget.card.pills.first : '';

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final on = app.triggers.contains(_key);
    return GestureDetector(
      onTap: () => app.toggleTrigger(_key),
      child: AnimatedScale(
        duration: const Duration(milliseconds: 150),
        scale: on ? 1.03 : 1,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(40),
            border: Border.all(color: on ? const Color(0xFFE6C97F) : Colors.transparent, width: 5),
          ),
          child: widget.child,
        ),
      ),
    );
  }
}
