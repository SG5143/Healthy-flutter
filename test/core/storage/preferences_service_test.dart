import 'package:flutter_test/flutter_test.dart';
import 'package:healthy_application/core/storage/preferences_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('환경 값 저장 조회 삭제와 별도 값 보존', () async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferencesService();
    await store.write('one', 'light');
    await store.write('two', true);
    expect(await store.read('one'), 'light');
    await store.remove('one');
    expect(await store.read('one'), isNull);
    expect(await store.read('two'), true);
  });
}
