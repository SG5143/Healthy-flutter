import 'package:path/path.dart' as p;
import 'medicine_enums.dart';

class LocalDataValidation {
  static void uuid(String value) {
    if (!RegExp(
      r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-4[0-9a-fA-F]{3}-[89aAbB][0-9a-fA-F]{3}-[0-9a-fA-F]{12}$',
    ).hasMatch(value)) {
      throw const FormatException('유효하지 않은 식별자입니다.');
    }
  }

  static void revision(int value) {
    if (value < 1) throw const FormatException('유효하지 않은 변경 버전입니다.');
  }

  static void medicine({
    required String syncId,
    required String name,
    required String source,
    required String mode,
    required String? itemSeq,
    required int? totalSteps,
    required int localRevision,
    required String imageState,
    required String? imagePath,
    required bool isSynced,
  }) {
    uuid(syncId);
    revision(localRevision);
    final validSource = source == RegistrationSource.catalog.name
        ? itemSeq != null && itemSeq.trim().isNotEmpty
        : source == RegistrationSource.custom.name && itemSeq == null;
    final validMode = mode == DosageMode.targetCount.name
        ? totalSteps != null && totalSteps > 0
        : mode == DosageMode.ongoing.name && totalSteps == null;
    final validPath =
        imagePath != null &&
        imagePath.trim().isNotEmpty &&
        !p.isAbsolute(imagePath) &&
        !p.split(imagePath).contains('..') &&
        !imagePath.contains('\\') &&
        !imagePath.contains(':');
    final validImage = switch (imageState) {
      'none' => imagePath == null,
      'upsert' => validPath && !isSynced,
      'delete' => imagePath == null && !isSynced,
      _ => false,
    };
    if (name.trim().isEmpty || !validSource || !validMode || !validImage) {
      throw const FormatException('유효하지 않은 약 데이터입니다.');
    }
  }

  static String normalizeDays(Iterable<int> days) {
    final values = days.toSet().toList()..sort();
    if (values.isEmpty || values.any((day) => day < 1 || day > 7)) {
      throw const FormatException('유효하지 않은 반복 요일입니다.');
    }
    return values.join(',');
  }
}
