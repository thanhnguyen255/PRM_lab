// Widget tests for the CineVault Movie Detail App.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab5/main.dart';

void main() {
  testWidgets('Home screen shows app title', (WidgetTester tester) async {
    // Build the CineVault app.
    await tester.pumpWidget(const CineVaultApp());
    // Allow network images and animations to settle.
    await tester.pump();

    // Verify the app name appears on the home screen.
    expect(find.text('CineVault'), findsOneWidget);
  });

  testWidgets('Home screen shows Popular Movies header',
      (WidgetTester tester) async {
    await tester.pumpWidget(const CineVaultApp());
    await tester.pump();

    expect(find.text('Popular Movies'), findsOneWidget);
  });

  testWidgets('Home screen shows movie titles from sample data',
      (WidgetTester tester) async {
    await tester.pumpWidget(const CineVaultApp());
    await tester.pump();

    // At least one well-known title from sample_data.dart must appear.
    expect(find.text('Oppenheimer'), findsOneWidget);
  });
}
