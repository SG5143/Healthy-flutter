import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:healthy_application/core/storage/secure_storage_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('지정 키 저장·조회·삭제 및 초기화 보존', () async {
    FlutterSecureStorage.setMockInitialValues({});
    final store = SecureStorageService();
    await store.write('first', 'fixture');
    await store.write('second', 'other');
    await store.prepare();
    expect(await store.read('first'), 'fixture');
    await store.delete('first');
    expect(await store.read('first'), isNull);
    expect(await store.read('second'), 'other');
  });
}
