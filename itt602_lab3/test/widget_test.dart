import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:itt602_lab3/main.dart';

void main() {
  testWidgets('Counter increments on tap and resets on long press', (
    WidgetTester tester,
  ) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that counter starts at 0.
    expect(find.text('Hello World! 0'), findsOneWidget);
    expect(find.text('Hello World! 1'), findsNothing);

    // Tap the Start button and trigger a frame.
    await tester.tap(find.byKey(const Key('btnStart')));
    await tester.pump();

    // Verify that counter has incremented to 1.
    expect(find.text('Hello World! 0'), findsNothing);
    expect(find.text('Hello World! 1'), findsOneWidget);

    // Long-press the Start button and trigger a frame.
    await tester.longPress(find.byKey(const Key('btnStart')));
    await tester.pump();

    // Verify that counter has reset to 0.
    expect(find.text('Hello World! 0'), findsOneWidget);
    expect(find.text('Hello World! 1'), findsNothing);

    // Verify Search icon is on the app bar.
    expect(find.byIcon(Icons.search), findsOneWidget);

    // Verify OutlinedButton and TextButton are present.
    expect(find.byType(OutlinedButton), findsOneWidget);
    expect(find.byType(TextButton), findsOneWidget);
  });
}
