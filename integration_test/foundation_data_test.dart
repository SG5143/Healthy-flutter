import 'dart:io';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:healthy_application/core/database/app_database.dart';
import 'package:healthy_application/core/repositories/local_data_repository.dart';
import 'package:healthy_application/core/storage/secure_storage_service.dart';
import 'package:healthy_application/core/time/app_time.dart';
import 'package:uuid/uuid.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('iOS 데이터·Keychain·시간대', (_) async {
    final folder = await Directory.systemTemp.createTemp('foundation_fixture');
    final file = File('${folder.path}/fixture.sqlite');
    var db = AppDatabase(NativeDatabase(file));
    final secure = SecureStorageService();
    final key = 'fixture.${const Uuid().v4()}';
    final other = '$key.other';
    try {
      await db.openAndVerify();
      expect(db.schemaVersion, 1);
      var repo = LocalDataRepository(db);
      expect(await repo.readMedicines(), isEmpty);
      final parent = const Uuid().v4();
      await repo.storeMedicineFixture(
        LocalMedicinesCompanion.insert(
          syncId: parent,
          name: '시험',
          registrationSource: 'custom',
          dosageMode: 'ongoing',
          lastUpdatedAt: 1,
          localRevision: const Value(2),
          imageChangeState: const Value('upsert'),
          pendingImagePath: const Value('images/fixture.jpg'),
        ),
      );
      await repo.storeLogFixture(
        LocalMedicationLogsCompanion.insert(
          syncId: const Uuid().v4(),
          medicineSyncId: parent,
          moodScore: 3,
          takenAt: 1,
          lastUpdatedAt: 1,
          isDeleted: const Value(true),
          localRevision: const Value(2),
        ),
      );
      await db.close();
      db = AppDatabase(NativeDatabase(file));
      repo = LocalDataRepository(db);
      expect(
        (await repo.readMedicines()).single.pendingImagePath,
        'images/fixture.jpg',
      );
      expect((await repo.readMedicines()).single.localRevision, 2);
      expect((await repo.readLogs()).single.isDeleted, true);
      await secure.write(key, 'fixture-value');
      await secure.write(other, 'other-value');
      expect(await secure.read(key), 'fixture-value');
      await secure.delete(key);
      expect(await secure.read(key), isNull);
      expect(await secure.read(other), 'other-value');

      final time = AppTime();
      final before = time.parseUtc('2026-12-31T14:59:59.999999Z');
      final after = time.parseUtc('2027-01-01T00:00:00+09:00');
      // 시간대 이름과 오프셋만 시험 기록에 남긴다.
      final local = DateTime(2027, 1, 1);
      // ignore: avoid_print
      print('검증 기기 시간대: ${local.timeZoneName}, ${local.timeZoneOffset}');
      expect(time.toIsoUtc(before), '2026-12-31T14:59:59.999Z');
      expect(time.koreanTime(before).day, 31);
      expect(time.toIsoUtc(after), '2026-12-31T15:00:00.000Z');
      expect(time.koreanDayRange(2027, 1, 1).start, after);
      expect(
        time.koreanDayRange(2027, 1, 1).end,
        after.add(const Duration(days: 1)),
      );
    } finally {
      await db.close();
      await secure.delete(key);
      await secure.delete(other);
      await folder.delete(recursive: true);
    }
  });
}
