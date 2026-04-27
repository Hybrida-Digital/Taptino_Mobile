import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:taptino/screens/login_screen.dart';

void main() {
  testWidgets('LoginScreen renders buttons', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
    expect(find.text('Login'), findsOneWidget);
    expect(find.text('Sign Up'), findsOneWidget);
  });
}
