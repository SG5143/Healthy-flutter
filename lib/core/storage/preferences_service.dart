import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  Future<SharedPreferences> _preferences() => SharedPreferences.getInstance();

  Future<Object?> read(String key) async {
    try {
      return (await _preferences()).get(key);
    } catch (_) {
      throw StateError('환경 설정을 읽을 수 없습니다.');
    }
  }

  Future<void> write(String key, Object value) async {
    try {
      final store = await _preferences();
      final saved = await (switch (value) {
        String v => store.setString(key, v),
        bool v => store.setBool(key, v),
        int v => store.setInt(key, v),
        double v => store.setDouble(key, v),
        List<String> v => store.setStringList(key, v),
        _ => Future<bool>.value(false),
      });
      if (!saved) throw StateError('저장 실패');
    } catch (_) {
      throw StateError('환경 설정을 저장할 수 없습니다.');
    }
  }

  Future<void> remove(String key) async {
    try {
      if (!await (await _preferences()).remove(key)) throw StateError('삭제 실패');
    } catch (_) {
      throw StateError('환경 설정을 삭제할 수 없습니다.');
    }
  }
}
