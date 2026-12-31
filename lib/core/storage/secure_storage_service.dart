import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  SecureStorageService({FlutterSecureStorage? storage})
    : _storage =
          storage ??
          const FlutterSecureStorage(
            iOptions: IOSOptions(synchronizable: false),
          );
  final FlutterSecureStorage _storage;
  static const _prefix = 'healthy_application.v1.';
  Future<void> prepare() async {
    await read('foundation.prepare');
  }

  Future<String?> read(String key) async {
    try {
      return await _storage.read(key: '$_prefix$key');
    } catch (_) {
      throw StateError('보안 저장소를 읽을 수 없습니다.');
    }
  }

  Future<void> write(String key, String value) async {
    try {
      await _storage.write(key: '$_prefix$key', value: value);
    } catch (_) {
      throw StateError('보안 저장소에 저장할 수 없습니다.');
    }
  }

  Future<void> delete(String key) async {
    try {
      await _storage.delete(key: '$_prefix$key');
    } catch (_) {
      throw StateError('보안 저장소에서 삭제할 수 없습니다.');
    }
  }
}
