import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:academy_portal/main.dart';

void main() {
  testWidgets('Smoke test for AcademyApp shell', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const AcademyApp());

    // Verify that our main branding logo text is present on-screen.
    expect(find.text('AptitudeAcademy'), findsOneWidget);
  });
}
