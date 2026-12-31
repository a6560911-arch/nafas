# Nafas (نَفَس)

نَفَس — صاحبك في الربو. An offline asthma-awareness app for children, adults and parents,
built as one Flutter project for Android and the web.

## What it is

- Three paths from the first screen: «عندي ربو» (adult), «ابني أو بنتي عنده ربو» (parent),
  and «أنا صغير وعايز ألعب» (child, an eight-station journey with lessons, mini-games,
  quizzes, badges and a certificate).
- Arabic first, with a full English mode. Light and dark.
- All content lives in the app; there is no server and no network call.
- Every word is in `lib/content_strings.dart`, one key per string, exactly as the app was
  written; nothing clinical is hard-coded into a widget.

## Layout

```
lib/
  main.dart              app entry
  app_state.dart         chosen path, language, theme
  navigation.dart        the screen map: which card or button opens what
  content.dart           reads a string by key in the chosen language
  content_strings.dart   every string, Arabic and English
  data/
    screen_spec.dart     the shape of a content screen
    screen_specs.dart    one entry per screen: its strings, cards and icons
  theme/nafas_theme.dart the palette, gradients and fonts of the hand-drawn world
  widgets/               the shared kit: cards, buttons, chrome, mascot, nav bar
  screens/               the hand-written screens (welcome, paths, journey map, quizzes)
assets/
  svg/                   the drawn world: mascot, screen headers, card icons
  fonts/                 Alexandria, Aref Ruqaa, Lemonada
  img/, videos/          paper grain, app icon, the two videos
legacy_web/              the earlier HTML/CSS/JS build of the same app, kept for reference
```

## Run

```
flutter pub get
flutter run -d chrome      # or: flutter run -d <device>
flutter build apk --release
```

## Design

The look is the app's own art direction: a night-green world, gold light on cream paper,
drawn hills, stars and the mascot «نَفّوس». Screens are drawn on the same 1170 × 2532 canvas
they were designed on and scaled to the phone, so proportions match the original build.
