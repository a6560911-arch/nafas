// App entry: the MaterialApp, the RTL/LTR direction, and the theme switch.
import 'package:flutter/material.dart';

import 'app_state.dart';
import 'theme/nafas_theme.dart';
import 'navigation.dart';
import 'screens/launch_screen.dart';

void main() => runApp(const NafasApp());

class NafasApp extends StatefulWidget {
  const NafasApp({super.key});

  @override
  State<NafasApp> createState() => _NafasAppState();
}

class _NafasAppState extends State<NafasApp> {
  final AppState _state = AppState();

  @override
  Widget build(BuildContext context) {
    return AppScope(
      state: _state,
      child: MaterialApp(
        title: 'نَفَس',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(useMaterial3: true, scaffoldBackgroundColor: const Color(0xFF03150F)),
        builder: (context, child) {
          // Arabic is right-to-left, English left-to-right, everywhere, and the
          // paper turns dark when the night theme is on.
          return ListenableBuilder(
            listenable: _state,
            builder: (context, _) {
              NafasColors.dark = _state.isDark;
              return Directionality(
                textDirection: _state.isArabic ? TextDirection.rtl : TextDirection.ltr,
                child: child ?? const SizedBox.shrink(),
              );
            },
          );
        },
        home: Builder(builder: (context) {
          // the web app opens straight to a screen when the address carries one
          final f = Uri.base.fragment;
          if (f.isNotEmpty) return buildScreen(context, f);
          return const LaunchScreen();
        }),
      ),
    );
  }
}
