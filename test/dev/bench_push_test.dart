import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:muon/dev/bench_screen.dart';
import 'package:muon/platform/push/push_log.dart';

void main() {
  testWidgets('the bench screen shows the push token', (tester) async {
    const token = 'bench-token-value';
    await tester.pumpWidget(
      const MaterialApp(
        home: BenchScreen(autoStart: false, pushToken: token),
      ),
    );

    expect(find.text(token), findsOneWidget);
  });

  test('the push log line does not include the token', () {
    const token = 'secret-token-value';
    final line = pushReceivedLog();
    expect(line, 'push received');
    expect(line.contains(token), isFalse);
  });
}
