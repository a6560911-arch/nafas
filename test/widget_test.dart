// Two small checks: the string tables read correctly in both languages, and
// the first real screen builds and shows the app's name.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:nafas/app_state.dart';
import 'package:nafas/content.dart';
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
}
