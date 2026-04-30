import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:shahabuddin_training_institute/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      const ProviderScope(
        child: ShahabuddinTrainingApp(),
      ),
    );

    // Verify that the splash screen shows up initially
    expect(find.text('Shahabuddin Training Institute'), findsOneWidget);
    expect(find.text('Initializing...'), findsOneWidget);
  });
}