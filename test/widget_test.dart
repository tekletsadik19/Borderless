import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:borderless/main.dart';
import 'package:borderless/src/app/router/app_router.dart';
import 'package:borderless/src/app/router/routes/auth_routes.dart';

Future<void> pumpAuthOptions(WidgetTester tester) async {
  AppRouter.router.goNamed(AuthRoutes.optionsName);
  await tester.pumpWidget(const BorderlessApp());
  await tester.pumpAndSettle();
}

Future<void> pumpAuthTransition(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
}

Future<void> openHomeAfterLogin(WidgetTester tester) async {
  await pumpAuthOptions(tester);

  await tester.ensureVisible(find.text('Log in'));
  await tester.tap(find.text('Log in'));
  await tester.pumpAndSettle();

  await tester.enterText(find.byType(TextField), '5559876543');
  await tester.tap(find.text('Continue'));
  await pumpAuthTransition(tester);

  await tester.enterText(
    find.byKey(const ValueKey('otp-code-field')),
    '123456',
  );
  await tester.tap(find.text('Verify'));
  await pumpAuthTransition(tester);
}

Future<void> selectSignupDateOfBirth(WidgetTester tester) async {
  await tester.ensureVisible(find.text('Date of birth'));
  await tester.tap(find.text('Date of birth').first);
  await tester.pumpAndSettle();

  await tester.tap(find.text('2006'));
  await tester.pump();

  await tester.tap(find.text('Jun'));
  await tester.pump();

  await tester.tap(find.text('13'));
  await tester.pump();

  await tester.tap(find.text('Set date'));
  await tester.pumpAndSettle();
}

Future<void> selectSignupResidenceCountry(WidgetTester tester) async {
  await tester.ensureVisible(find.text('Country of residence'));
  await tester.tap(find.text('Country of residence').first);
  await tester.pumpAndSettle();

  final country = find.text('United States').first;
  await tester.ensureVisible(country);
  await tester.pumpAndSettle();
  await tester.tap(country);
  await tester.pumpAndSettle();
}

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
    await pumpAuthOptions(tester);

    await tester.tap(find.text('Sign up'));
    await tester.pumpAndSettle();

    expect(find.text('Create your account'), findsOneWidget);
    expect(find.text('Create account'), findsOneWidget);
    expect(find.text('Full legal name'), findsOneWidget);
    expect(find.text('Date of birth'), findsOneWidget);
    expect(find.text('Email address'), findsOneWidget);
    expect(find.text('Phone number'), findsOneWidget);
    expect(find.text('United States'), findsNothing);
    expect(find.text('+1'), findsOneWidget);
    expect(find.text('Password'), findsNothing);
    expect(find.text('Confirm password'), findsNothing);
    expect(find.textContaining('Terms'), findsNothing);
  });

  testWidgets('opens otp page after signup details are valid', (
    WidgetTester tester,
  ) async {
    await pumpAuthOptions(tester);

    await tester.tap(find.text('Sign up'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).at(0), 'Amina Stone');
    await tester.enterText(find.byType(TextField).at(1), 'amina@example.com');
    await tester.enterText(find.byType(TextField).at(2), '5551234567');
    await selectSignupResidenceCountry(tester);
    await selectSignupDateOfBirth(tester);
    await tester.tap(find.text('Create account'));
    await pumpAuthTransition(tester);

    expect(find.text('Verify your phone'), findsOneWidget);
    expect(
      find.text('We sent a 6-digit code to +1 5551234567.'),
      findsOneWidget,
    );
    expect(find.text('Verify'), findsOneWidget);
  });

  testWidgets('opens login page with phone field only', (
    WidgetTester tester,
  ) async {
    await pumpAuthOptions(tester);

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

    await tester.enterText(find.byType(TextField), '5559876543');
    await tester.tap(find.text('Continue'));
    await pumpAuthTransition(tester);

    expect(find.text('Enter verification code'), findsOneWidget);
    expect(
      find.text('We sent a 6-digit code to +1 5559876543.'),
      findsOneWidget,
    );
    expect(find.byKey(const ValueKey('otp-code-field')), findsOneWidget);

    await tester.tap(find.byTooltip('Back'));
    await pumpAuthTransition(tester);

    expect(find.text('Phone number'), findsOneWidget);
  });

  testWidgets('opens home page after login verification succeeds', (
    WidgetTester tester,
  ) async {
    await openHomeAfterLogin(tester);

    expect(find.byKey(const ValueKey('home-screen')), findsOneWidget);
    expect(find.text('Log in'), findsNothing);
  });

  testWidgets('opens wallet tab from home', (WidgetTester tester) async {
    await openHomeAfterLogin(tester);

    await tester.tap(find.text('Wallet').first);
    await pumpAuthTransition(tester);

    expect(find.text('Cards'), findsOneWidget);

    final walletScrollView = find.byKey(const ValueKey('wallet-scroll-view'));
    await tester.drag(walletScrollView, const Offset(0, -520));
    await pumpAuthTransition(tester);
    expect(find.text('Card controls'), findsOneWidget);

    await tester.drag(walletScrollView, const Offset(0, -520));
    await pumpAuthTransition(tester);
    expect(find.text('Currency accounts'), findsOneWidget);
  });
}
