import 'package:drift/drift.dart';
import '../database/app_database.dart';
import '../models/local_data_validation.dart';

/// 공통 기반의 격리 검증 데이터 접근 경계.
class LocalDataRepository {
  LocalDataRepository(this._database);
  final AppDatabase _database;

  Future<int> storeMedicineFixture(LocalMedicinesCompanion data) async {
    LocalDataValidation.medicine(
      syncId: data.syncId.value,
      name: data.name.value,
      source: data.registrationSource.value,
      mode: data.dosageMode.value,
      itemSeq: data.itemSeq.value,
      totalSteps: data.totalSteps.value,
      localRevision: data.localRevision.present ? data.localRevision.value : 1,
      imageState: data.imageChangeState.present
          ? data.imageChangeState.value
          : 'none',
      imagePath: data.pendingImagePath.value,
      isSynced: data.isSynced.present && data.isSynced.value,
    );
    try {
      return await _database.into(_database.localMedicines).insert(data);
    } catch (_) {
      throw StateError('약 데이터 저장 실패');
    }
  }

  Future<int> storeLogFixture(LocalMedicationLogsCompanion data) async {
    LocalDataValidation.uuid(data.syncId.value);
    LocalDataValidation.revision(
      data.localRevision.present ? data.localRevision.value : 1,
    );
    try {
      return await _database.into(_database.localMedicationLogs).insert(data);
    } catch (_) {
      throw StateError('복용 기록 저장 실패');
    }
  }

  Future<int> storeReminderFixture(LocalMedicineRemindersCompanion data) async {
    final days = data.repeatDays.present
        ? data.repeatDays.value.split(',').map(int.parse)
        : [1, 2, 3, 4, 5, 6, 7];
    final normalized = LocalDataValidation.normalizeDays(days);
    try {
      return await _database
          .into(_database.localMedicineReminders)
          .insert(data.copyWith(repeatDays: Value(normalized)));
    } catch (_) {
      throw StateError('알림 설정 저장 실패');
    }
  }

  Future<List<LocalMedicine>> readMedicines() async {
    try {
      return await _database.select(_database.localMedicines).get();
    } catch (_) {
      throw StateError('약 데이터 조회 실패');
    }
  }

  Future<List<LocalMedicationLog>> readLogs() async {
    try {
      return await _database.select(_database.localMedicationLogs).get();
    } catch (_) {
      throw StateError('복용 기록 조회 실패');
    }
  }

  Future<List<LocalMedicineReminder>> readReminders() async {
    try {
      return await _database.select(_database.localMedicineReminders).get();
    } catch (_) {
      throw StateError('알림 설정 조회 실패');
    }
  }
}
