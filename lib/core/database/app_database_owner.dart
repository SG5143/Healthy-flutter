import 'app_database.dart';

/// 실패한 연결만 폐기하고 같은 파일을 다시 열 수 있게 한다.
class AppDatabaseOwner {
  AppDatabaseOwner({AppDatabase Function()? create})
    : _create = create ?? AppDatabase.new;
  final AppDatabase Function() _create;
  AppDatabase? _database;
  Future<void>? _preparing;
  bool _closed = false;

  AppDatabase get database => _database ?? (throw StateError('DB 준비 전입니다.'));

  Future<void> prepare() {
    if (_closed) return Future.error(StateError('DB가 닫혔습니다.'));
    if (_database != null) return Future.value();
    return _preparing ??= _prepare().whenComplete(() => _preparing = null);
  }

  Future<void> _prepare() async {
    final candidate = _create();
    try {
      await candidate.openAndVerify();
      _database = candidate;
    } catch (_) {
      try {
        await candidate.close();
      } catch (_) {
        // 열기에 실패한 연결의 해제 오류도 외부로 노출하지 않는다.
      }
      throw StateError('로컬 저장소를 준비할 수 없습니다.');
    }
  }

  Future<void> close() async {
    _closed = true;
    try {
      await _preparing;
    } catch (_) {
      // 실패한 연결은 준비 작업에서 정리한다.
    }
    final current = _database;
    _database = null;
    await current?.close();
  }
}
