import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:borderless/main.dart';

void main() {
  testWidgets('renders branded splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const BorderlessApp());

    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.byType(Scaffold), findsOneWidget);
    expect(find.text('Borderless'), findsOneWidget);
    expect(find.text('Money without borders'), findsOneWidget);
  });

  testWidgets('transitions to auth options screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const BorderlessApp());
    await tester.pump(const Duration(milliseconds: 2400));
    await tester.pumpAndSettle();

    expect(find.text('Log in'), findsOneWidget);
    expect(find.text('Sign up'), findsOneWidget);
    expect(find.byIcon(Icons.login_rounded), findsNothing);
    expect(find.byIcon(Icons.person_add_alt_1_rounded), findsNothing);
    expect(find.byTooltip('Change language'), findsOneWidget);
  });
}
