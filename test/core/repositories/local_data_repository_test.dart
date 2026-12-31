import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:healthy_application/core/database/app_database.dart';
import 'package:healthy_application/core/repositories/local_data_repository.dart';
import 'package:uuid/uuid.dart';

LocalMedicinesCompanion medicine({
  String? syncId,
  String source = 'custom',
  String mode = 'ongoing',
  String? itemSeq,
  int? totalSteps,
  int revision = 1,
  String imageState = 'none',
  String? pendingPath,
  bool synced = false,
}) => LocalMedicinesCompanion.insert(
  syncId: syncId ?? const Uuid().v4(),
  name: '시험 약',
  registrationSource: source,
  dosageMode: mode,
  itemSeq: Value(itemSeq),
  totalSteps: Value(totalSteps),
  localRevision: Value(revision),
  imageChangeState: Value(imageState),
  pendingImagePath: Value(pendingPath),
  isSynced: Value(synced),
  lastUpdatedAt: 123,
);

void main() {
  late AppDatabase db;
  late LocalDataRepository repo;
  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repo = LocalDataRepository(db);
  });
  tearDown(() => db.close());

  test('분류 조합 및 버전·이미지 상태 유효성', () async {
    for (final source in ['catalog', 'custom']) {
      for (final mode in ['targetCount', 'ongoing']) {
        await repo.storeMedicineFixture(
          medicine(
            source: source,
            mode: mode,
            itemSeq: source == 'catalog' ? '1' : null,
            totalSteps: mode == 'targetCount' ? 3 : null,
          ),
        );
      }
    }
    for (final value in [
      medicine(source: 'catalog'),
      medicine(mode: 'targetCount'),
      medicine(revision: 0),
      medicine(syncId: 'bad'),
      medicine(imageState: 'upsert'),
      medicine(imageState: 'delete', pendingPath: 'x'),
      medicine(imageState: 'upsert', pendingPath: 'images/x', synced: true),
      medicine(imageState: 'upsert', pendingPath: '../x'),
      medicine(pendingPath: 'images/x'),
    ]) {
      await expectLater(
        repo.storeMedicineFixture(value),
        throwsFormatException,
      );
    }
    await repo.storeMedicineFixture(
      medicine(revision: 2, imageState: 'upsert', pendingPath: 'images/x'),
    );
    await repo.storeMedicineFixture(
      medicine(revision: 3, imageState: 'delete'),
    );
    final all = await repo.readMedicines();
    expect(all.length, 6);
    expect(all.last.imageChangeState, 'delete');
    expect(all[4].pendingImagePath, 'images/x');
    expect(all[4].localRevision, 2);
  });

  test('부모 관계와 로그 삭제 확인 상태', () async {
    final key = const Uuid().v4();
    await repo.storeMedicineFixture(medicine(syncId: key));
    for (final confirmed in [false, true]) {
      await repo.storeLogFixture(
        LocalMedicationLogsCompanion.insert(
          syncId: const Uuid().v4(),
          medicineSyncId: key,
          moodScore: 3,
          takenAt: 100,
          lastUpdatedAt: 101,
          localRevision: const Value(2),
          isDeleted: const Value(true),
          isSynced: Value(confirmed),
        ),
      );
    }
    final logs = await repo.readLogs();
    expect(logs.map((l) => l.isSynced), [false, true]);
    expect(logs.every((l) => l.isDeleted && l.localRevision == 2), true);
    await repo.storeReminderFixture(
      LocalMedicineRemindersCompanion.insert(
        medicineSyncId: key,
        hour: 8,
        minute: 0,
        repeatDays: const Value('7,1,1'),
      ),
    );
    expect((await repo.readReminders()).single.repeatDays, '1,7');
    await expectLater(
      repo.storeReminderFixture(
        LocalMedicineRemindersCompanion.insert(
          medicineSyncId: 'missing',
          hour: 8,
          minute: 0,
        ),
      ),
      throwsStateError,
    );
  });
}
