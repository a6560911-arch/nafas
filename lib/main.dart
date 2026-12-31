import 'package:flutter/material.dart';

import 'app_state.dart';
import 'screens/welcome_screen.dart';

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
          // Arabic is right-to-left, English left-to-right, everywhere.
          return Directionality(
            textDirection: _state.isArabic ? TextDirection.rtl : TextDirection.ltr,
            child: child ?? const SizedBox.shrink(),
          );
        },
        home: const WelcomeScreen(),
      ),
    );
  }
}
