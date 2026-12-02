import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('welcome page opens registration and login', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Welcome to EAU'), findsOneWidget);
    expect(find.text('Register'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);

    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome back'), findsOneWidget);

    await tester.tap(find.byTooltip('Back to welcome page'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Register'));
    await tester.pumpAndSettle();
    expect(find.text('Create your account'), findsOneWidget);
  });

  testWidgets('registration validates required fields', (tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Register'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Register'));
    await tester.tap(find.text('Register'));
    await tester.pumpAndSettle();

    expect(find.text('Name is required'), findsOneWidget);
    expect(find.text('Please select a faculty'), findsOneWidget);
  });

  testWidgets('registered student can log in and see dashboard', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Register'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), 'Amina Hassan');
    await tester.enterText(
      find.byType(TextFormField).at(1),
      'amina@example.com',
    );
    await tester.enterText(find.byType(TextFormField).at(2), '+252611234567');
    await tester.enterText(find.byType(TextFormField).at(3), 'secure123');
    await tester.enterText(find.byType(TextFormField).at(4), 'secure123');

    final facultyField = find.byType(DropdownButtonFormField<String>);
    await tester.ensureVisible(facultyField);
    await tester.tap(facultyField);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Engineering').last);
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Register'));
    await tester.tap(find.text('Register'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome back'), findsOneWidget);

    await tester.enterText(
      find.byType(TextFormField).at(0),
      'amina@example.com',
    );
    await tester.enterText(find.byType(TextFormField).at(1), 'secure123');
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();

    expect(find.text('Hello, Amina Hassan'), findsOneWidget);
    expect(find.text('Engineering'), findsOneWidget);
    expect(find.text('About the university'), findsOneWidget);

    await tester.tap(find.text('Sign out'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome to EAU'), findsOneWidget);

    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byType(TextFormField).at(0),
      'amina@example.com',
    );
    await tester.enterText(find.byType(TextFormField).at(1), 'secure123');
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();
    expect(find.text('Hello, Amina Hassan'), findsOneWidget);
  });
}
