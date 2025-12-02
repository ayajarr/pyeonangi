import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:pyeonangi/main.dart';

void main() {
  testWidgets('App loads with bottom navigation', (WidgetTester tester) async {
    // Build our app and trigger a frame
    await tester.pumpWidget(const ProviderScope(child: PyeonangiApp()));

    // Verify that the navigation bar is present
    expect(find.byType(NavigationBar), findsOneWidget);

    // Verify that the app starts on the first tab (Breathing)
    expect(find.byType(BreathingScreen), findsOneWidget);
  });
}
