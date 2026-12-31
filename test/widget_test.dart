import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:muon/app/routes.dart';
import 'package:muon/main.dart';

void main() {
  testWidgets('shows the app', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: MuonApp()));
    await tester.pumpAndSettle();

    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.byType(Scaffold), findsWidgets);
    expect(find.byKey(tabBarKey), findsOneWidget);
  });
}
