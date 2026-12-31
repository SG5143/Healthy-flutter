import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'tables/local_medicines.dart';
import 'tables/local_medication_logs.dart';
import 'tables/local_medicine_reminders.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [LocalMedicines, LocalMedicationLogs, LocalMedicineReminders],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(
        executor ??
            LazyDatabase(() async {
              final directory = await getApplicationDocumentsDirectory();
              return NativeDatabase(
                File(p.join(directory.path, 'healthy_v1.sqlite')),
              );
            }),
      );

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    beforeOpen: (_) async => customStatement('PRAGMA foreign_keys = ON'),
  );

  Future<void> openAndVerify() async {
    await (select(localMedicines)..limit(0)).get();
    await (select(localMedicationLogs)..limit(0)).get();
    await (select(localMedicineReminders)..limit(0)).get();
  }
}
