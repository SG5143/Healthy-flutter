import 'package:drift/drift.dart';

class LocalMedicines extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get syncId => text().unique()();
  TextColumn get serverId => text().nullable().unique()();
  TextColumn get itemSeq => text().nullable()();
  TextColumn get name => text()();
  TextColumn get imageUrl => text().nullable()();
  TextColumn get imageChangeState =>
      text().withDefault(const Constant('none'))();
  TextColumn get pendingImagePath => text().nullable()();
  TextColumn get registrationSource => text()();
  TextColumn get dosageMode => text()();
  IntColumn get totalSteps => integer().nullable()();
  IntColumn get currentStep => integer().withDefault(const Constant(0))();
  TextColumn get status => text().withDefault(const Constant('active'))();
  IntColumn get lastTakenAt => integer().nullable()();
  TextColumn get efcyQesitm => text().nullable()();
  TextColumn get useMethodQesitm => text().nullable()();
  TextColumn get atpnWarnQesitm => text().nullable()();
  TextColumn get atpnQesitm => text().nullable()();
  TextColumn get intrcQesitm => text().nullable()();
  TextColumn get seQesitm => text().nullable()();
  TextColumn get depositMethodQesitm => text().nullable()();
  IntColumn get lastUpdatedAt => integer()();
  IntColumn get localRevision => integer().withDefault(const Constant(1))();
  BoolColumn get isSynced => boolean().withDefault(const Constant(false))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();

  @override
  List<String> get customConstraints => [
    "CHECK (length(trim(name)) > 0)",
    "CHECK (registration_source IN ('catalog', 'custom'))",
    "CHECK (dosage_mode IN ('targetCount', 'ongoing'))",
    "CHECK (status IN ('active', 'completed', 'archived'))",
    "CHECK (image_change_state IN ('none', 'upsert', 'delete'))",
    "CHECK (current_step >= 0)",
    "CHECK (local_revision >= 1)",
    "CHECK ((registration_source = 'catalog' AND item_seq IS NOT NULL AND length(trim(item_seq)) > 0) OR (registration_source = 'custom' AND item_seq IS NULL))",
    "CHECK ((dosage_mode = 'targetCount' AND total_steps IS NOT NULL AND total_steps > 0) OR (dosage_mode = 'ongoing' AND total_steps IS NULL))",
    "CHECK ((image_change_state = 'upsert' AND pending_image_path IS NOT NULL AND length(trim(pending_image_path)) > 0) OR (image_change_state IN ('none','delete') AND pending_image_path IS NULL))",
    "CHECK (image_change_state = 'none' OR is_synced = 0)",
  ];
}
