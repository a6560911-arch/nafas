// The «اللغة والخط» sheet: language, text size and theme.
import 'package:flutter/material.dart';

import '../app_state.dart';
import '../theme/nafas_theme.dart';

/// The panel the live app opens from «اللغة والخط» in «حسابي»: language, text
/// size and theme, each a pair of pills, closed with a gold «تمام».
Future<void> showSettingsPanel(BuildContext context) {
  return showDialog<void>(
    context: context,
    barrierColor: const Color(0x8C082820),
    builder: (ctx) => const _SettingsPanel(),
  );
}

class _SettingsPanel extends StatelessWidget {
  const _SettingsPanel();

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final en = !app.isArabic;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 620),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 34),
            decoration: BoxDecoration(
              color: const Color(0xFFFFFCF4),
              borderRadius: BorderRadius.circular(44),
              border: Border.all(color: const Color(0xB3C8A24A), width: 2),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _group(
                  context,
                  label: en ? 'Language' : 'اللغة',
                  a: en ? 'English' : 'عربي',
                  b: en ? 'Arabic' : 'English',
                  onA: true,
                  onA_: () {},
                  onB: app.toggleLang,
                ),
                const SizedBox(height: 26),
                _group(
                  context,
                  label: en ? 'Text size' : 'حجم الخط',
                  a: en ? 'Normal' : 'عادي',
                  b: en ? 'Large' : 'كبير',
                  onA: !app.bigText,
                  onA_: () => app.setBigText(false),
                  onB: () => app.setBigText(true),
                ),
                const SizedBox(height: 26),
                _group(
                  context,
                  label: en ? 'Theme' : 'الثيم',
                  a: en ? 'Light' : 'فاتح',
                  b: en ? 'Dark' : 'دارك',
                  onA: !app.isDark,
                  onA_: () {
                    if (app.isDark) app.toggleTheme();
                  },
                  onB: () {
                    if (!app.isDark) app.toggleTheme();
                  },
                ),
                const SizedBox(height: 26),
                GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Container(
                    height: 70,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0xFFF6DFA6), Color(0xFFD9B45F)]),
                      borderRadius: BorderRadius.circular(35),
                    ),
                    child: Text(en ? 'Done' : 'تمام',
                        style: const TextStyle(
                            fontFamily: NafasFonts.body, fontSize: 26, fontWeight: FontWeight.w700, color: Color(0xFF0B3B2E))),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _group(
    BuildContext context, {
    required String label,
    required String a,
    required String b,
    required bool onA,
    required VoidCallback onA_,
    required VoidCallback onB,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(label,
            style: const TextStyle(fontFamily: NafasFonts.body, fontSize: 26, fontWeight: FontWeight.w600, color: Color(0xFF7A6A48))),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _pill(a, onA, onA_)),
            const SizedBox(width: 14),
            Expanded(child: _pill(b, !onA, onB)),
          ],
        ),
      ],
    );
  }

  Widget _pill(String text, bool on, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 64,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: on ? const Color(0xFF0E5C46) : const Color(0xFFFFFCF4),
          borderRadius: BorderRadius.circular(32),
          border: Border.all(color: const Color(0xD9C8A24A), width: 1.5),
        ),
        child: Text(text,
            style: TextStyle(
                fontFamily: NafasFonts.body,
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: on ? const Color(0xFFF7EEDC) : const Color(0xFF0B4C3D))),
      ),
    );
  }
}
