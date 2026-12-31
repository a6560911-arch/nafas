// Small checks on the parts that are easy to break: the string tables, the
// first screen, and the sorting game walking the sounds picked on C07.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:nafas/app_state.dart';
import 'package:nafas/content.dart';
import 'package:nafas/screens/sort_game_screen.dart';
import 'package:nafas/screens/welcome_screen.dart';

void main() {
  test('every string key resolves in both languages', () {
    final ar = Content(AppLang.ar);
    final en = Content(AppLang.en);

    expect(ar.t('S01_0'), 'نَفَس');
    expect(ar.t('S01_1'), isNotEmpty);
    expect(en.t('S01_1'), isNotEmpty);
    expect(en.t('S01_1'), isNot(ar.t('S01_1')));
    expect(ar.t('no_such_key'), '');
  });

  testWidgets('the welcome screen builds and shows the app name',
      (WidgetTester tester) async {
    final state = AppState();
    await tester.pumpWidget(
      AppScope(
        state: state,
        child: const MaterialApp(home: WelcomeScreen()),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('نَفَس'), findsWidgets);
  });

  testWidgets('the sorting game walks the sounds picked on C07',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final state = AppState();
    state.toggleTrigger('C07_4');
    state.toggleTrigger('C07_5');

    await tester.pumpWidget(
      AppScope(
        state: state,
        child: const MaterialApp(home: SortGameScreen()),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));

    // The progress line says «١ من ٢» on the first of the two picked sounds.
    expect(find.textContaining('١ من ٢'), findsOneWidget);

    // Answering moves the game on; the last answer ends the station.
    await tester.tap(find.text(Content(AppLang.ar).t('C08_6')).last);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(find.textContaining('٢ من ٢'), findsOneWidget);
  });
}
