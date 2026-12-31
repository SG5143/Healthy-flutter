import 'package:flutter_test/flutter_test.dart';
import 'package:healthy_application/core/repositories/theme_repository.dart';
import 'package:healthy_application/core/storage/preferences_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('기본값·잘못된 값·복원', () async {
    SharedPreferences.setMockInitialValues({'theme_mode': 'invalid'});
    final repo = ThemeRepository(PreferencesService());
    expect(await repo.load(), ThemePreference.light);
    await repo.save(ThemePreference.dark);
    expect(
      await ThemeRepository(PreferencesService()).load(),
      ThemePreference.dark,
    );
  });
}
