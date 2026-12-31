import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../app_state.dart';
import '../content.dart';
import '../theme/nafas_theme.dart';

/// The two round buttons that sit at the top of every screen: switch the
/// theme, and switch between Arabic and English.
class ChromeBar extends StatelessWidget {
  const ChromeBar({super.key});

  static const _sun =
      '<svg viewBox="0 0 24 24" fill="none"><circle cx="12" cy="12" r="4.4" stroke="currentColor" stroke-width="1.8"/><path d="M12 2.6v2.4M12 19v2.4M2.6 12h2.4M19 12h2.4M5.4 5.4l1.7 1.7M16.9 16.9l1.7 1.7M18.6 5.4l-1.7 1.7M7.1 16.9l-1.7 1.7" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/></svg>';
  static const _moon =
      '<svg viewBox="0 0 24 24" fill="none"><path d="M20 14.4A8.4 8.4 0 019.6 4a8.4 8.4 0 1010.4 10.4z" stroke="currentColor" stroke-width="1.8" stroke-linejoin="round"/></svg>';

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final dark = app.isDark;
    return SizedBox(
      height: 132,
      child: Center(
        child: Row(
          textDirection: TextDirection.ltr,
          mainAxisSize: MainAxisSize.min,
          children: [
            _btn(
              child: SvgPicture.string(
                dark ? _sun : _moon,
                width: 44,
                height: 44,
                colorFilter: ColorFilter.mode(dark ? const Color(0xFFF7EEDC) : NafasColors.ink, BlendMode.srcIn),
              ),
              onTap: app.toggleTheme,
            ),
            const SizedBox(width: 18),
            _btn(
              child: Text(app.isArabic ? 'EN' : 'ع',
                  style: TextStyle(
                    fontFamily: NafasFonts.body,
                    fontSize: 30,
                    fontWeight: FontWeight.w700,
                    color: dark ? const Color(0xFFF7EEDC) : NafasColors.ink,
                  )),
              onTap: app.toggleLang,
            ),
          ],
        ),
      ),
    );
  }

  Widget _btn({required Widget child, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 88,
        height: 88,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: const Color(0xFFFFFBF0),
          border: Border.all(color: const Color(0x99C8A24A), width: 1.5),
          boxShadow: const [BoxShadow(color: Color(0x8C000000), offset: Offset(0, 10), blurRadius: 22, spreadRadius: -12)],
        ),
        child: Center(child: child),
      ),
    );
  }
}
