import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:muon/dev/bench_screen.dart';

void main() {
  testWidgets('shows the bench screen', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: BenchScreen(autoStart: false),
      ),
    );

    expect(find.byType(BenchScreen), findsOneWidget);
    expect(find.byType(Scaffold), findsOneWidget);
  });
}
