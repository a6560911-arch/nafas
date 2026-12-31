# Nafas (نَفَس)

An offline asthma-awareness app: 74 screens, Arabic first with an English mode, no network calls.
Every word on screen comes from the content files; nothing clinical is written into the code.

## Layout

- `www/` the app itself. `index.html` boots it, `app.js` renders, `screens.js` holds each screen's
  markup and per-screen styles, `content.js` and `content-en.js` hold every visible string.
- `android/` a minimal Android project that packages `assets/www` in a WebView.
- `build.sh` builds and signs the debug APK.
- `rebuild.sh` copies `www/` into `android/assets/www`, builds, prints the APK md5 and the
  content-file hashes from inside the APK, then runs the local checks.

## Build

```
bash rebuild.sh            # writes /downloads/Nafas-1.0.apk
```

Needs the Android build-tools and a JDK 17 on the paths set at the top of `build.sh`.

## Content

`content.js` (Arabic) and `content-en.js` (English) are flat key/value files, 965 keys each.
A key whose value is an empty string is rendered as an empty state: the row disappears on
list screens, and stays as a blank field on the form screen (P06), driven by screen code.

Copy rules: no drug names, no doses, every treatment line reads «زي ما الدكتور كاتبه»,
emergency is 123, and the doctor's name stays a placeholder.

## Checks

`_walk.html` follows real taps from S01 and reports coverage and dead ends; `_vis.html` reports
text elements that render invisible. Both are local test pages and are excluded from the APK.
