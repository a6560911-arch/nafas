// Looks up a string by key in the chosen language.
import 'content_strings.dart';

/// Language of the app. Arabic is the app's first language; English is a
/// full second copy of the same 1,348 strings.
enum AppLang { ar, en }

/// One place to read every word in the app from.
class Content {
  Content(this.lang);

  final AppLang lang;

  bool get isArabic => lang == AppLang.ar;

  Map<String, String> get _table => isArabic ? kContentAr : kContentEn;

  /// Text for a content key, e.g. `t('S01_7')`.
  String t(String key) => _table[key] ?? kContentAr[key] ?? '';
}
