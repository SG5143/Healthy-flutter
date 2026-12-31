import 'package:drift/drift.dart';
import 'local_medicines.dart';

@TableIndex(name: 'reminders_medicine_sync_id', columns: {#medicineSyncId})
class LocalMedicineReminders extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get medicineSyncId => text().references(
    LocalMedicines,
    #syncId,
    onDelete: KeyAction.restrict,
  )();
  IntColumn get hour => integer()();
  IntColumn get minute => integer()();
  TextColumn get label => text().nullable()();
  BoolColumn get isEnabled => boolean().withDefault(const Constant(true))();
  TextColumn get repeatDays =>
      text().withDefault(const Constant('1,2,3,4,5,6,7'))();
  @override
  List<String> get customConstraints => [
    'CHECK (hour BETWEEN 0 AND 23)',
    'CHECK (minute BETWEEN 0 AND 59)',
  ];
}
