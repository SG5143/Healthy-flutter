import '../storage/preferences_service.dart';

enum ThemePreference { light, dark }

class ThemeRepository {
  ThemeRepository(this._preferences);
  final PreferencesService _preferences;
  static const _key = 'theme_mode';

  Future<ThemePreference> load() async =>
      await _preferences.read(_key) == 'dark'
      ? ThemePreference.dark
      : ThemePreference.light;

  Future<void> save(ThemePreference mode) =>
      _preferences.write(_key, mode.name);
}
