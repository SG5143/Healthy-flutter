import 'package:flutter_test/flutter_test.dart';
import 'package:healthy_application/core/repositories/theme_repository.dart';
import 'package:healthy_application/core/storage/preferences_service.dart';
import 'package:healthy_application/features/foundation/providers/theme_view_model.dart';

class FakeThemeRepository extends ThemeRepository {
  FakeThemeRepository() : super(PreferencesService());
  bool fail = false;
  ThemePreference? saved;
  @override
  Future<void> save(ThemePreference mode) async {
    if (fail) throw StateError('저장 실패');
    saved = mode;
  }
}

void main() {
  test('저장 성공만 반영하고 실패 시 이전 테마 유지', () async {
    final repo = FakeThemeRepository();
    final vm = ThemeViewModel(repo);
    await vm.setMode(ThemePreference.dark);
    expect(vm.mode, ThemePreference.dark);
    expect(repo.saved, ThemePreference.dark);
    repo.fail = true;
    await vm.setMode(ThemePreference.light);
    expect(vm.mode, ThemePreference.dark);
    expect(vm.hasError, true);
    vm.dispose();
  });
}
