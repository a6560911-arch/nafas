import 'package:flutter_test/flutter_test.dart';
import 'package:nafas/main.dart';

void main() {
  testWidgets('the app opens on the welcome screen and keeps its content',
      (WidgetTester tester) async {
    await tester.pumpWidget(const NafasApp());
    await tester.pump(const Duration(milliseconds: 400));

    // The first screen carries the app name; nothing should be missing from
    // the string table while it builds.
    expect(find.textContaining('نَفَس'), findsWidgets);
  });
}
