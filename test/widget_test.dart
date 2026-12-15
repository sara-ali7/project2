import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profile_card/main.dart';

void main() {
  testWidgets('Profile screen displays info and toggles theme', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    // Verify header and section content appear.
    expect(find.text('My Profile'), findsOneWidget);
    expect(find.text('Meet Sara Ali'), findsOneWidget);
    expect(find.text('Ready to Work Together?'), findsOneWidget);

    // Wait for the 2-second loading delay and verify projects appear.
    await tester.pump(const Duration(seconds: 2));
    expect(find.text('Weather App'), findsOneWidget);

    // Tap the theme button and verify the icon switches.
    expect(find.byIcon(Icons.dark_mode), findsOneWidget);
    await tester.tap(find.byIcon(Icons.dark_mode));
    await tester.pump();
    expect(find.byIcon(Icons.light_mode), findsOneWidget);
  });
}
