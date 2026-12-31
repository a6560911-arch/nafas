# نَفَس · Nafas

تطبيق «نَفَس» — صاحبك في الربو. تطبيق واحد مكتوب بـ Flutter للأطفال والكبار والأهل،
يعمل على أندرويد وعلى الويب، ويشتغل من غير إنترنت.

**Nafas** is an asthma-awareness app for children, adults and parents. It is one Flutter
project that runs on Android and on the web, entirely offline.

---

## بالعربي

### التطبيق بيعمل إيه
من أول شاشة بيختار المستخدم طريقه: «عندي ربو» للكبار، «ابني أو بنتي عنده ربو» للأهل،
أو «أنا صغير وعايز ألعب» للطفل (رحلة من ٨ محطات فيها دروس وألعاب وأسئلة وشارات وشهادة).
اللغتين عربي وإنجليزي، ووضع نهاري وليلي، وكل الكلام جوه التطبيق — مفيش سيرفر ومفيش أي طلب شبكة.

### شكل المشروع
```
lib/
  main.dart                 نقطة البداية وضبط الاتجاه (RTL/LTR)
  app_state.dart            المسار واللغة والوضع الليلي وحجم الخط
  navigation.dart           خريطة الشاشات: أي كارت أو زرار بيفتح إيه
  content.dart              قراءة أي نص بالمفتاح حسب اللغة
  content_strings.dart      كل نصوص التطبيق بالعربي والإنجليزي، مفتاح لكل جملة
  data/
    screen_spec.dart        شكل الشاشة الواحدة (عنوان، كروت، أيقونات)
    screen_specs.dart       تعريف كل شاشة من الشاشات
    panels.dart             لوحة «نَفّوس» الليلية لكل شاشة
  theme/nafas_theme.dart    الألوان والتدرجات والخطوط
  widgets/                  العناصر المشتركة: الكروت، الأزرار، نَفّوس، شريط التابات
  screens/                  الشاشات المكتوبة بخط اليد (الترحيب، المسارات، الخريطة، الألعاب)
assets/                     الرسم (SVG)، الخطوط، الأيقونة، الفيديوهات
legacy_web/                 نسخة الويب القديمة من نفس التطبيق، محفوظة للمراجعة
test/widget_test.dart       اختبار بسيط إن التطبيق بيفتح
```

### التشغيل
```
flutter pub get
flutter run -d chrome          # أو flutter run -d <اسم الجهاز>
flutter test                   # اختبارات سريعة
flutter build apk --release
flutter build web --release
```

---

## In English

### What the app does
The first screen asks which path fits: **adult** («عندي ربو»), **parent** («ابني أو بنتي عنده ربو»),
or **child** («أنا صغير وعايز ألعب»), an eight-station journey with lessons, mini-games, quizzes,
badges and a certificate. Arabic and English, light and dark, everything bundled in the app:
no server, no network call, no account.

### Project structure
The tree above is the whole app. Screens that share a layout are described as data in
`lib/data/screen_specs.dart` and drawn by `lib/screens/spec_screen.dart`; screens with their own
behaviour (the journey map, the quizzes, the sort game, the breathing exercise, the certificate,
the badge shelf, the video) are hand-written widgets in `lib/screens/`. All copy lives in
`lib/content_strings.dart`, one key per string, so no clinical text is hard-coded in a widget.

Screens are drawn on the 1170 × 2532 canvas they were designed on and scaled to the phone
(`lib/widgets/design_canvas.dart`), so proportions match the original build.

### Run it
```
flutter pub get
flutter run -d chrome
flutter test
flutter build apk --release
```

`flutter analyze` is clean and `flutter test` passes.

### legacy_web
`legacy_web/` holds the earlier HTML/CSS/JS build of the same app, kept for reference only.
The Flutter app does not use it.
