import 'dart:async';
import 'package:flutter_test/flutter_test.dart';
import 'package:healthy_application/core/repositories/theme_repository.dart';
import 'package:healthy_application/features/foundation/providers/foundation_view_model.dart';

void main() {
  test('실패·재시도 및 중복 실행 방지', () async {
    var count = 0;
    final pending = Completer<ThemePreference>();
    final vm = FoundationViewModel(() async {
      count++;
      if (count == 1) throw StateError('시험 실패');
      return pending.future;
    });
    await vm.start();
    expect(vm.state, FoundationState.failed);
    final a = vm.retry();
    final b = vm.retry();
    expect(vm.state, FoundationState.initializing);
    expect(count, 2);
    pending.complete(ThemePreference.dark);
    await Future.wait([a, b]);
    expect(vm.state, FoundationState.ready);
    expect(vm.initialTheme, ThemePreference.dark);
    vm.dispose();
  });
  test('해제 후 완료되어도 알림 오류 없음', () async {
    final pending = Completer<ThemePreference>();
    final vm = FoundationViewModel(() => pending.future);
    final operation = vm.start();
    vm.dispose();
    pending.complete(ThemePreference.light);
    await operation;
  });
}
