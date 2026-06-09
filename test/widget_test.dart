import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scorekeeper/main.dart';

void main() {
  testWidgets('score can be increased, decreased, and reset', (tester) async {
    await tester.pumpWidget(const ScoreKeeperApp());

    expect(find.text('0'), findsNWidgets(2));

    await tester.tap(find.widgetWithText(FilledButton, '+1').first);
    await tester.pump();

    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, '-1').first);
    await tester.pump();

    expect(find.text('0'), findsNWidgets(2));

    await tester.tap(find.widgetWithText(FilledButton, '+1').last);
    await tester.pump();
    await tester.tap(find.text('RESET'));
    await tester.pump();

    expect(find.text('0'), findsNWidgets(2));
  });
}
