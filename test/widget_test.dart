import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:muon/main.dart';

void main() {
  testWidgets('shows the app', (WidgetTester tester) async {
    await tester.pumpWidget(const MuonApp());

    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.byType(Scaffold), findsOneWidget);
  });
}
