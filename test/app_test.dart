import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sprouty/app.dart';

void main() {
  testWidgets('shows English texts for English locale', (tester) async {
    tester.platformDispatcher.localesTestValue = [const Locale('en')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);

    await tester.pumpWidget(const SproutyApp());
    await tester.pumpAndSettle();

    expect(find.text('Welcome to Sprouty'), findsOneWidget);
  });

  testWidgets('shows German texts for German locale', (tester) async {
    tester.platformDispatcher.localesTestValue = [const Locale('de')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);

    await tester.pumpWidget(const SproutyApp());
    await tester.pumpAndSettle();

    expect(find.text('Willkommen bei Sprouty'), findsOneWidget);
  });
}
