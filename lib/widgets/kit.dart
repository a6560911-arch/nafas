// The shared kit: cards, buttons, gold text, status bar, chips.
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../theme/nafas_theme.dart';

/// Gold gradient lettering used for every screen title.
class GoldText extends StatelessWidget {
  const GoldText(this.text, {super.key, required this.style, this.textAlign});

  final String text;
  final TextStyle style;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (rect) => NafasGradients.goldText.createShader(rect),
      child: Text(text, style: style.copyWith(color: Colors.white), textAlign: textAlign),
    );
  }
}

/// The breathing mascot «نَفّوس».
class Mascot extends StatefulWidget {
  const Mascot({super.key, this.width = 420, this.height = 500, this.breathing = true});

  final double width;
  final double height;
  final bool breathing;

  @override
  State<Mascot> createState() => _MascotState();
}

class _MascotState extends State<Mascot> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 4200),
  );

  @override
  void initState() {
    super.initState();
    if (widget.breathing) _c.repeat(reverse: true);
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (context, child) {
        final v = Curves.easeInOut.transform(_c.value);
        return Transform.translate(
          offset: Offset(0, -6 * v),
          child: Transform.scale(scale: 1 + 0.018 * v, child: child),
        );
      },
      child: SvgPicture.asset(
        'assets/svg/mascot.svg',
        width: widget.width,
        height: widget.height,
      ),
    );
  }
}

/// The main pill button: green, gold or coral.
enum NafasButtonTone { green, gold, coral }

class NafasButton extends StatelessWidget {
  const NafasButton({
    super.key,
    required this.label,
    this.onTap,
    this.tone = NafasButtonTone.green,
    this.icon,
    this.height = 128,
  });

  final String label;
  final VoidCallback? onTap;
  final NafasButtonTone tone;
  final Widget? icon;
  final double height;

  @override
  Widget build(BuildContext context) {
    final gradient = switch (tone) {
      NafasButtonTone.green => NafasGradients.buttonGreen,
      NafasButtonTone.gold => NafasGradients.buttonGold,
      NafasButtonTone.coral => NafasGradients.buttonCoral,
    };
    final textColor = tone == NafasButtonTone.gold ? NafasColors.ink : NafasColors.onHero;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(height / 2),
          boxShadow: const [
            BoxShadow(color: Color(0x4D031A14), offset: Offset(0, 30), blurRadius: 50, spreadRadius: -20),
          ],
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.all(7),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(height / 2 - 7),
                    border: Border.all(color: const Color(0x73E6C97F), width: 1.5),
                  ),
                ),
              ),
            ),
            Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(label, style: TextStyle(fontFamily: NafasFonts.body, fontSize: 44, fontWeight: FontWeight.w600, color: textColor)),
                  if (icon != null) ...[const SizedBox(width: 18), icon!],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The green "watch the video" bar the live app adds to the station, adult and
/// parent screens; it opens V01.
class VideoLinkButton extends StatelessWidget {
  const VideoLinkButton({
    super.key,
    required this.label,
    this.height = 150,
    this.radius = 40,
    this.fontSize = 38,
    this.onTap,
  });

  final String label;
  final double height;
  final double radius;
  final double fontSize;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: const Color(0xFF0E5C46),
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(color: const Color(0xCCE6C97F), width: 1.5),
          boxShadow: const [BoxShadow(color: Color(0xB306281E), offset: Offset(0, 10), blurRadius: 20, spreadRadius: -12)],
        ),
        child: Center(
          child: Text('▶  $label',
              textAlign: TextAlign.center,
              style: TextStyle(fontFamily: NafasFonts.body, fontSize: fontSize, fontWeight: FontWeight.w600, color: const Color(0xFFF7EEDC))),
        ),
      ),
    );
  }
}

/// A cream paper card with the gold hairline border.
class NafasCard extends StatelessWidget {
  const NafasCard({super.key, required this.child, this.padding = const EdgeInsets.fromLTRB(44, 40, 44, 40), this.onTap});

  final Widget child;
  final EdgeInsets padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final card = Container(
      padding: padding,
      decoration: BoxDecoration(
        gradient: NafasGradients.cardFace,
        borderRadius: BorderRadius.circular(44),
        border: Border.all(color: const Color(0x6BC8A24A), width: 1.5),
        boxShadow: const [
          BoxShadow(color: Color(0x61F5EBD4), offset: Offset(0, -2), blurRadius: 0, spreadRadius: 0),
          BoxShadow(color: Color(0x8C3C2A0A), offset: Offset(0, 30), blurRadius: 50, spreadRadius: -28),
        ],
      ),
      child: child,
    );
    if (onTap == null) return card;
    return GestureDetector(onTap: onTap, child: card);
  }
}

/// The hand-drawn status bar on top of every screen.
class NafasStatusBar extends StatelessWidget {
  const NafasStatusBar({super.key, required this.time, this.onDark = false});

  final String time;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final color = onDark ? NafasColors.onHero : NafasColors.ink;
    return SizedBox(
      height: 96,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 72),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(time, style: TextStyle(fontFamily: NafasFonts.body, fontSize: 30, fontWeight: FontWeight.w500, letterSpacing: .5, color: color)),
            Row(children: [
              _svgBars(color),
              const SizedBox(width: 12),
              _svgWifi(color),
              const SizedBox(width: 12),
              _svgBattery(color),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _svgBars(Color c) => SvgPicture.string(
        '<svg width="34" height="22" viewBox="0 0 34 22"><rect x="0" y="14" width="5" height="8" rx="1.5" fill="${_hex(c)}"/><rect x="8" y="10" width="5" height="12" rx="1.5" fill="${_hex(c)}"/><rect x="16" y="6" width="5" height="16" rx="1.5" fill="${_hex(c)}"/><rect x="24" y="2" width="5" height="20" rx="1.5" fill="${_hex(c)}"/></svg>',
      );

  Widget _svgWifi(Color c) => SvgPicture.string(
        '<svg width="30" height="22" viewBox="0 0 30 22" fill="none"><path d="M15 19.4l-2.6-2.6a3.7 3.7 0 015.2 0L15 19.4z" fill="${_hex(c)}"/><path d="M8.6 13a9.2 9.2 0 0112.8 0" stroke="${_hex(c)}" stroke-width="2" stroke-linecap="round"/><path d="M3.4 7.8a16.4 16.4 0 0123.2 0" stroke="${_hex(c)}" stroke-width="2" stroke-linecap="round"/></svg>',
      );

  Widget _svgBattery(Color c) => SvgPicture.string(
        '<svg width="46" height="22" viewBox="0 0 46 22"><rect x="1" y="2" width="38" height="18" rx="5" stroke="${_hex(c)}" stroke-opacity=".55" stroke-width="2" fill="none"/><rect x="4" y="5" width="30" height="12" rx="3" fill="${_hex(c)}"/><rect x="41" y="7" width="3" height="8" rx="1.5" fill="${_hex(c)}" opacity=".55"/></svg>',
      );

  static String _hex(Color c) {
    final v = c.toARGB32().toRadixString(16).padLeft(8, '0');
    return '#${v.substring(2)}';
  }
}

/// Page indicator dots.
class PageDots extends StatelessWidget {
  const PageDots({super.key, required this.count, required this.index, this.onLight = false});

  final int count;
  final int index;
  final bool onLight;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (i) {
        final on = i == index;
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 6),
          width: on ? 34 : 12,
          height: 12,
          decoration: BoxDecoration(
            color: on ? NafasColors.gold2 : (onLight ? const Color(0xFFDCC9A4) : const Color(0x59F7EEDC)),
            borderRadius: BorderRadius.circular(6),
          ),
        );
      }),
    );
  }
}

/// Round back button used in the header of every inner screen.
class NafasBackButton extends StatelessWidget {
  const NafasBackButton({super.key, this.onDark = true, this.onTap});

  final bool onDark;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ?? () => Navigator.of(context).maybePop(),
      child: Container(
        width: 96,
        height: 96,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: onDark ? const Color(0x1AF7EEDC) : const Color(0xFFFFFBF0),
          border: Border.all(color: onDark ? const Color(0x73E6C97F) : const Color(0x80C8A24A), width: 1.5),
          boxShadow: const [BoxShadow(color: Color(0x80000000), offset: Offset(0, 10), blurRadius: 24, spreadRadius: -8)],
        ),
        child: Center(
          // Arabic reads right to left, so the arrow points that way; the
          // English side of the app mirrors it, as the live app does.
          child: Transform.scale(
            scaleX: Directionality.of(context) == TextDirection.ltr ? -1 : 1,
            child: SvgPicture.string(
              '<svg width="40" height="40" viewBox="0 0 24 24" fill="none"><path d="M9 5l7 7-7 7" stroke="${onDark ? '#F7EEDC' : '#0B4C3D'}" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"/></svg>',
              width: 40,
              height: 40,
            ),
          ),
        ),
      ),
    );
  }
}

/// Small pill label (station counter, category, ...).
class NafasChip extends StatelessWidget {
  const NafasChip({super.key, required this.label, this.icon, this.onDark = true});

  final String label;
  final Widget? icon;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 76,
      padding: const EdgeInsets.symmetric(horizontal: 28),
      decoration: BoxDecoration(
        color: onDark ? const Color(0x6B041E19) : const Color(0x0F0B4C3D),
        borderRadius: BorderRadius.circular(38),
        border: Border.all(color: onDark ? const Color(0x80E6C97F) : const Color(0x66C8A24A), width: 1.5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[icon!, const SizedBox(width: 12)],
          Text(label,
              style: TextStyle(
                  fontFamily: NafasFonts.body,
                  fontSize: 32,
                  fontWeight: FontWeight.w600,
                  color: onDark ? NafasColors.onHero : NafasColors.ink)),
        ],
      ),
    );
  }
}

/// Centred screen title in gold, with the sub line and the little gold rule.
class NafasTitle extends StatelessWidget {
  const NafasTitle({super.key, required this.title, this.sub, this.onDark = true, this.size = 108});

  final String title;
  final String? sub;
  final bool onDark;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GoldText(title,
            textAlign: TextAlign.center,
            style: TextStyle(fontFamily: NafasFonts.display, fontWeight: FontWeight.w700, fontSize: size, height: 1.15)),
        if (sub != null) ...[
          const SizedBox(height: 2),
          Text(sub!,
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontFamily: NafasFonts.body,
                  fontSize: 31,
                  letterSpacing: 1,
                  color: onDark ? const Color(0xCCF7EEDC) : NafasColors.muted)),
        ],
        const SizedBox(height: 12),
        Container(
          width: 170,
          height: 2,
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [Color(0x00E6C97F), Color(0xE6E6C97F), Color(0x00E6C97F)]),
          ),
        ),
      ],
    );
  }
}


/// The live app prints numbers in Arabic-Indic digits when the app is in
/// Arabic (`arDigits()`), plain digits in English.
String arNum(int n, bool ar) {
  final d = n.toString();
  if (!ar) return d;
  const map = {'0': '٠', '1': '١', '2': '٢', '3': '٣', '4': '٤', '5': '٥', '6': '٦', '7': '٧', '8': '٨', '9': '٩'};
  return d.split('').map((ch) => map[ch] ?? ch).join();
}
