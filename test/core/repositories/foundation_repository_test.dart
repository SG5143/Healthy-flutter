import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:healthy_application/core/config/app_config.dart';
import 'package:healthy_application/core/database/app_database.dart';
import 'package:healthy_application/core/database/app_database_owner.dart';
import 'package:drift/drift.dart';
import 'package:healthy_application/core/network/dio_client.dart';
import 'package:healthy_application/core/repositories/foundation_repository.dart';
import 'package:healthy_application/core/repositories/theme_repository.dart';
import 'package:healthy_application/core/storage/preferences_service.dart';
import 'package:healthy_application/core/storage/secure_storage_service.dart';

class TestTheme extends ThemeRepository {
  TestTheme() : super(PreferencesService());
  int reads = 0;
  @override
  Future<ThemePreference> load() async {
    reads++;
    return ThemePreference.dark;
  }
}

class TestSecure extends SecureStorageService {
  int attempts = 0;
  @override
  Future<void> prepare() async {
    attempts++;
    if (attempts == 1) throw StateError('시험 실패');
  }
}

void main() {
  test('DB 열기 실패 후 새 연결로 재시도', () async {
    var created = 0;
    final owner = AppDatabaseOwner(
      create: () {
        created++;
        if (created == 1) {
          return AppDatabase(
            LazyDatabase(() async => throw StateError('fixture')),
          );
        }
        return AppDatabase(NativeDatabase.memory());
      },
    );
    await expectLater(owner.prepare(), throwsStateError);
    await owner.prepare();
    await owner.prepare();
    expect(created, 2);
    expect(owner.database.schemaVersion, 1);
    await owner.close();
  });

  test('부분 실패 후 성공 단계 보존 및 재시도', () async {
    final db = AppDatabase(NativeDatabase.memory());
    final dio = DioClient(const AppConfig());
    final theme = TestTheme();
    final secure = TestSecure();
    final owner = AppDatabaseOwner(create: () => db);
    final repo = FoundationRepository(theme, secure, owner, dio);
    await expectLater(repo.initialize(), throwsStateError);
    expect(await repo.initialize(), ThemePreference.dark);
    expect(theme.reads, 1);
    expect(secure.attempts, 2);
    expect(await repo.initialize(), ThemePreference.dark);
    expect(secure.attempts, 2);
    await owner.close();
    dio.close();
  });
}
