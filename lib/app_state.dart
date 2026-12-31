// What the app remembers: path (adult/parent/child), language, dark mode, text size, finished stations.
import 'package:flutter/material.dart';

import 'content.dart';

/// What the person chose on the first screens, kept for the whole session.
class AppState extends ChangeNotifier {
  AppLang _lang = AppLang.ar;
  bool _dark = false;
  String _path = 'adult'; // adult | parent | child
  String _name = '';
  bool _bigText = false;

  AppLang get lang => _lang;
  bool get isDark => _dark;
  Content get content => Content(_lang);
  bool get isArabic => _lang == AppLang.ar;
  String get path => _path;
  String get name => _name;
  bool get bigText => _bigText;

  /// The live app's «حجم الخط» setting zooms screen text by 1.12.
  double get textScale => _bigText ? 1.12 : 1.0;

  void setBigText(bool v) {
    _bigText = v;
    notifyListeners();
  }

  void setLang(AppLang v) {
    if (_lang == v) return;
    _lang = v;
    notifyListeners();
  }

  void toggleTheme() {
    _dark = !_dark;
    notifyListeners();
  }

  void toggleLang() {
    _lang = _lang == AppLang.ar ? AppLang.en : AppLang.ar;
    notifyListeners();
  }

  final Set<String> _stations = {};

  /// The live app marks a station done the moment its primary button is used.
  int get stationsDone => _stations.length;

  void markStation(String code) {
    if (!code.startsWith('C') || code == 'C01') return;
    if (_stations.add(code)) notifyListeners();
  }

  /// The sounds a child picked on C07 («المحفزات»); the sorting game on C08
  /// runs through exactly those, the way the live app does.
  final List<String> _triggers = [];

  List<String> get triggers => List.unmodifiable(_triggers);

  void toggleTrigger(String key) {
    if (!_triggers.remove(key)) _triggers.add(key);
    notifyListeners();
  }

  void setPath(String v) {
    _path = v;
    notifyListeners();
  }

  void setName(String v) {
    _name = v;
    notifyListeners();
  }
}

/// Reachable from any screen: `AppScope.of(context)`.
class AppScope extends InheritedNotifier<AppState> {
  const AppScope({super.key, required AppState state, required super.child}) : super(notifier: state);

  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'AppScope is missing above this widget');
    return scope!.notifier!;
  }
}
