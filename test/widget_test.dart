import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:borderless/main.dart';

void main() {
  testWidgets('renders empty app shell', (WidgetTester tester) async {
    await tester.pumpWidget(const BorderlessApp());

    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.byType(Scaffold), findsOneWidget);
  });
}
