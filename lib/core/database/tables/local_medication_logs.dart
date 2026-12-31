import 'package:drift/drift.dart';
import 'local_medicines.dart';

@TableIndex(name: 'logs_medicine_sync_id', columns: {#medicineSyncId})
class LocalMedicationLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get syncId => text().unique()();
  TextColumn get serverId => text().nullable().unique()();
  TextColumn get medicineSyncId => text().references(
    LocalMedicines,
    #syncId,
    onDelete: KeyAction.restrict,
  )();
  IntColumn get moodScore => integer()();
  TextColumn get sideEffectNote => text().nullable()();
  IntColumn get takenAt => integer()();
  IntColumn get lastUpdatedAt => integer()();
  IntColumn get localRevision => integer().withDefault(const Constant(1))();
  BoolColumn get isSynced => boolean().withDefault(const Constant(false))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  @override
  List<String> get customConstraints => [
    'CHECK (mood_score BETWEEN 1 AND 5)',
    'CHECK (local_revision >= 1)',
  ];
}
