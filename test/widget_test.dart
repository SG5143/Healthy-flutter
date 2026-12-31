import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:healthy_application/core/repositories/theme_repository.dart';
import 'package:healthy_application/features/foundation/providers/foundation_view_model.dart';
import 'package:healthy_application/main.dart';

void main() {
  testWidgets('기본 화면 이동 및 복귀', (tester) async {
    final vm = FoundationViewModel(() async => ThemePreference.light);
    await tester.pumpWidget(FoundationApp(viewModel: vm));
    await tester.pumpAndSettle();
    expect(find.text('공통 기반'), findsOneWidget);
    await tester.tap(find.text('화면 이동 확인'));
    await tester.pumpAndSettle();
    expect(find.text('검증 화면'), findsOneWidget);
    await tester.tap(find.byTooltip('뒤로'));
    await tester.pumpAndSettle();
    expect(find.text('공통 기반'), findsOneWidget);
    expect(vm.state, FoundationState.ready);
    await tester.pumpWidget(const SizedBox());
    vm.dispose();
  });

  testWidgets('등록되지 않은 경로에서 기본 화면 복귀', (tester) async {
    final vm = FoundationViewModel(() async => ThemePreference.light);
    await tester.pumpWidget(FoundationApp(viewModel: vm));
    await tester.pumpAndSettle();
    Navigator.of(tester.element(find.text('공통 기반'))).pushNamed('/invalid');
    await tester.pumpAndSettle();
    expect(find.text('화면을 찾을 수 없습니다.'), findsOneWidget);
    await tester.tap(find.text('기본 화면으로 돌아가기'));
    await tester.pumpAndSettle();
    expect(find.text('공통 기반'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    vm.dispose();
  });

  testWidgets('실패 안내 및 재시도', (tester) async {
    var attempts = 0;
    final vm = FoundationViewModel(() async {
      if (++attempts == 1) throw StateError('private fixture');
      return ThemePreference.light;
    });
    await tester.pumpWidget(FoundationApp(viewModel: vm));
    await tester.pumpAndSettle();
    expect(find.text('초기화에 실패했습니다.'), findsOneWidget);
    expect(find.textContaining('private fixture'), findsNothing);
    await tester.tap(find.text('다시 시도'));
    await tester.pumpAndSettle();
    expect(find.text('공통 기반'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    vm.dispose();
  });
}
