// This is a basic Flutter widget test for FZ Pay app.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:appfz/main.dart';

void main() {
  testWidgets('FZ Pay app basic structure test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the app has the correct title
    final MaterialApp app = tester.widget(find.byType(MaterialApp));
    expect(app.title, 'FZ PAY');
    expect(app.debugShowCheckedModeBanner, false);
    
    // Pump and settle to handle any pending timers
    await tester.pumpAndSettle();
  });

  testWidgets('FZ Pay app loads splash screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the app shows the splash screen
    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.byType(Scaffold), findsOneWidget); // Splash screen uses Scaffold
    expect(find.text('FZ PAY'), findsOneWidget); // App title on splash screen
    
    // Pump and settle to handle any pending timers
    await tester.pumpAndSettle();
  });
}