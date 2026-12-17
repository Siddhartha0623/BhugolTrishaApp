// This is a basic Flutter widget test for Bhugol Trisha.
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:bhugol_trisha/main.dart';

void main() {
  testWidgets('Bhugol Trisha app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const BhugolTrishaApp());
    await tester.pumpAndSettle();

    // Verify that the app renders without errors
    // The splash screen shows "Bhugol Trisha" as institute name
    expect(find.byType(SplashScreen), findsOneWidget);
  });
}

// Import the splash screen type for the test
import 'package:bhugol_trisha/features/auth/screens/splash_screen.dart';
