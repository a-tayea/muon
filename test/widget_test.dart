import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:muon/dev/bench_screen.dart';
import 'package:muon/main.dart';

void main() {
  testWidgets('shows an empty bench screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MuonApp());

    expect(find.byType(BenchScreen), findsOneWidget);
    expect(find.byType(Scaffold), findsOneWidget);
    expect(find.byType(Text), findsNothing);
    expect(find.byType(FloatingActionButton), findsNothing);
  });
}
