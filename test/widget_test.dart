import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:cpp_learner/app.dart';

void main() {
  testWidgets('App starts and shows MaterialApp', (WidgetTester tester) async {
    await tester.pumpWidget(const CppQuestApp());

    // Check that MaterialApp exists
    expect(find.byType(MaterialApp), findsOneWidget);

    // Check that title is correct
    final MaterialApp app = tester.widget(find.byType(MaterialApp));
    expect(app.title, 'C++ Quest');
  });

  testWidgets('SplashScreen is present on start', (WidgetTester tester) async {
    await tester.pumpWidget(const CppQuestApp());
    await tester.pumpAndSettle();

    expect(find.text('C++ Quest'), findsWidgets);
  });
}