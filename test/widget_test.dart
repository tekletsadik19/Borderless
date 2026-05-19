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
    expect(find.byTooltip('Change language'), findsNothing);
  });

  testWidgets('opens signup page from auth options', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const BorderlessApp());
    await tester.pump(const Duration(milliseconds: 2400));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Sign up'));
    await tester.pumpAndSettle();

    expect(find.text('Create your account'), findsOneWidget);
    expect(find.text('Create account'), findsOneWidget);
    expect(find.text('Full legal name'), findsOneWidget);
    expect(find.text('Email address'), findsOneWidget);
    expect(find.text('Phone number'), findsOneWidget);
    expect(find.text('United States'), findsOneWidget);
    expect(find.text('+1'), findsOneWidget);
    expect(find.text('Password'), findsNothing);
    expect(find.text('Confirm password'), findsNothing);
    expect(find.textContaining('Terms'), findsNothing);
  });

  testWidgets('opens login page with phone field only', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const BorderlessApp());
    await tester.pump(const Duration(milliseconds: 2400));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Log in'));
    await tester.tap(find.text('Log in'));
    await tester.pumpAndSettle();

    expect(find.text('Log in'), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);
    expect(find.text('Phone number'), findsOneWidget);
    expect(find.text('+1'), findsOneWidget);
    expect(find.text('Full legal name'), findsNothing);
    expect(find.text('Email address'), findsNothing);
    expect(find.text('Country of residence'), findsNothing);
    expect(find.text('Password'), findsNothing);

    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();

    expect(find.text('Sign up'), findsOneWidget);
  });
}
