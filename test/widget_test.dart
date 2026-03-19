import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fertilizerapp/main.dart';
import 'package:fertilizerapp/landing_screen.dart';

void main() {
  testWidgets('Landing screen has login and signup buttons', (WidgetTester tester) async {
    // Build the FertilizerApp widget
    await tester.pumpWidget(const FertilizerApp());

    // Verify that the landing screen contains "Login" and "Sign Up" buttons
    expect(find.text('Login'), findsOneWidget);
    expect(find.text('Sign Up'), findsOneWidget);

    // Tap the "Login" button
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle(); // wait for navigation animation

    // Verify that LoginScreen is displayed
    expect(find.byType(LandingScreen), findsNothing); // LandingScreen should be gone
    expect(find.text('Login'), findsWidgets); // The LoginScreen may also contain text 'Login'

    // Go back
    await tester.pageBack();
    await tester.pumpAndSettle();

    // Tap the "Sign Up" button
    await tester.tap(find.text('Sign Up'));
    await tester.pumpAndSettle();

    // Verify that SignupScreen is displayed
    expect(find.byType(LandingScreen), findsNothing);
    expect(find.text('Sign Up'), findsWidgets);
  });
}