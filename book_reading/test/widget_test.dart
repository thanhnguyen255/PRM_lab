import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:book_reading/main.dart';

void main() {
  testWidgets('App renders HomeScreen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const BookReadingApp());

    // Verify the library screen renders
    expect(find.text('Thư Viện Của Tôi'), findsOneWidget);
  });
}
