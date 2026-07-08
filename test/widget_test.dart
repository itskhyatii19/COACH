// Copyright 2024 PosePilot AI. All rights reserved.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:posepilot_ai/app.dart';

void main() {
  testWidgets('PosePilotApp renders without errors', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: PosePilotApp(),
      ),
    );

    // Verify the app renders with the Material 3 theme.
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
