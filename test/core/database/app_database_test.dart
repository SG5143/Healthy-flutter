import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:healthy_application/core/database/app_database.dart';
import 'package:healthy_application/core/models/local_data_validation.dart';
import 'package:uuid/uuid.dart';

void main() {
  test('v1 빈 스키마, 네 조합 및 재개방', () async {
    final directory = await Directory.systemTemp.createTemp('foundation_db');
    final file = File('${directory.path}/test.sqlite');
    var db = AppDatabase(NativeDatabase(file));
    try {
      await db.openAndVerify();
      expect(db.schemaVersion, 1);
      expect(await db.select(db.localMedicines).get(), isEmpty);
      for (final source in ['catalog', 'custom']) {
        for (final mode in ['targetCount', 'ongoing']) {
          await db
              .into(db.localMedicines)
              .insert(
                LocalMedicinesCompanion.insert(
                  syncId: const Uuid().v4(),
                  name: '시험',
                  registrationSource: source,
                  dosageMode: mode,
                  itemSeq: Value(source == 'catalog' ? '1' : null),
                  totalSteps: Value(mode == 'targetCount' ? 2 : null),
                  lastUpdatedAt: 1,
                  localRevision: const Value(3),
                ),
              );
        }
      }
      final duplicate = (await db.select(db.localMedicines).get()).first;
      await expectLater(
        db
            .into(db.localMedicines)
            .insert(
              LocalMedicinesCompanion.insert(
                syncId: duplicate.syncId,
                name: '중복',
                registrationSource: 'custom',
                dosageMode: 'ongoing',
                lastUpdatedAt: 1,
              ),
            ),
        throwsA(anything),
      );
      await (db.update(
        db.localMedicines,
      )..where((t) => t.id.equals(duplicate.id))).write(
        const LocalMedicinesCompanion(
          serverId: Value('server-fixture'),
          imageChangeState: Value('upsert'),
          pendingImagePath: Value('images/fixture.jpg'),
        ),
      );
      await expectLater(
        db
            .into(db.localMedicines)
            .insert(
              LocalMedicinesCompanion.insert(
                syncId: const Uuid().v4(),
                name: '중복 서버 ID',
                registrationSource: 'custom',
                dosageMode: 'ongoing',
                lastUpdatedAt: 1,
                serverId: const Value('server-fixture'),
              ),
            ),
        throwsA(anything),
      );
      final parent = (await db.select(db.localMedicines).get()).first;
      await db
          .into(db.localMedicationLogs)
          .insert(
            LocalMedicationLogsCompanion.insert(
              syncId: const Uuid().v4(),
              medicineSyncId: parent.syncId,
              moodScore: 3,
              takenAt: 1,
              lastUpdatedAt: 1,
              isDeleted: const Value(true),
              localRevision: const Value(2),
            ),
          );
      await db
          .into(db.localMedicineReminders)
          .insert(
            LocalMedicineRemindersCompanion.insert(
              medicineSyncId: parent.syncId,
              hour: 8,
              minute: 0,
            ),
          );
      await expectLater(
        (db.delete(
          db.localMedicines,
        )..where((t) => t.syncId.equals(parent.syncId))).go(),
        throwsA(anything),
      );
      await expectLater(
        db
            .into(db.localMedicineReminders)
            .insert(
              LocalMedicineRemindersCompanion.insert(
                medicineSyncId: 'missing',
                hour: 8,
                minute: 0,
              ),
            ),
        throwsA(anything),
      );
      await db.close();
      db = AppDatabase(NativeDatabase(file));
      final medicines = await db.select(db.localMedicines).get();
      expect(medicines.length, 4);
      expect(medicines.first.pendingImagePath, 'images/fixture.jpg');
      expect(medicines.first.localRevision, 3);
      expect(
        (await db.select(db.localMedicationLogs).get()).single.localRevision,
        2,
      );
      expect(
        (await db.select(db.localMedicationLogs).get()).single.isDeleted,
        true,
      );
      expect(
        (await db.select(db.localMedicineReminders).get()).single.repeatDays,
        '1,2,3,4,5,6,7',
      );
      expect(LocalDataValidation.normalizeDays([7, 1, 1]), '1,7');
    } finally {
      await db.close();
      await directory.delete(recursive: true);
    }
  });
}
