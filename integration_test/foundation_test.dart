import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:healthy_application/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('실제 앱 진입, 경로 이동, 테마 변경', (tester) async {
    final timer = Stopwatch()..start();
    app.main();
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    expect(find.text('공통 기반'), findsOneWidget);
    timer.stop();
    final tile = find.byKey(const Key('theme-switch'));
    bool current() => tester.widget<SwitchListTile>(tile).value;
    final original = current();
    // 사용자 정보나 저장 값 대신 밝음/어두움 모드 및 시험 시간만 기록한다.
    // ignore: avoid_print
    print(
      'FOUNDATION_READY_MS=${timer.elapsedMilliseconds} INITIAL_THEME=${original ? 'dark' : 'light'}',
    );
    const expected = String.fromEnvironment('FOUNDATION_EXPECT_THEME');
    const target = String.fromEnvironment('FOUNDATION_NEXT_THEME');
    if (expected.isNotEmpty) expect(original, expected == 'dark');
    final desired = target.isEmpty ? !original : target == 'dark';
    try {
      if (current() != desired) {
        await tester.tap(tile);
        await tester.pumpAndSettle();
      }
      expect(current(), desired);
      await tester.tap(find.text('화면 이동 확인'));
      await tester.pumpAndSettle();
      expect(find.text('검증 화면'), findsOneWidget);
      await tester.tap(find.byTooltip('뒤로'));
      await tester.pumpAndSettle();
      expect(current(), desired);
      // ignore: avoid_print
      print(
        'VERIFIED_THEME=${original ? "dark" : "light"} NEXT_THEME=${desired ? "dark" : "light"}',
      );
    } finally {
      if (target.isEmpty &&
          tile.evaluate().isNotEmpty &&
          current() != original) {
        await tester.tap(tile);
        await tester.pumpAndSettle();
      }
    }
  });
}
