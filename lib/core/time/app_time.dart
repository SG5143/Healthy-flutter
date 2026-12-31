import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

class AppTime {
  AppTime() {
    tz_data.initializeTimeZones();
    _seoul = tz.getLocation('Asia/Seoul');
  }
  late final tz.Location _seoul;

  int toEpochMilliseconds(DateTime value) {
    final micros = value.microsecondsSinceEpoch;
    final truncated = micros ~/ 1000;
    return micros < 0 && micros % 1000 != 0 ? truncated - 1 : truncated;
  }

  DateTime fromEpochMilliseconds(int value) =>
      DateTime.fromMillisecondsSinceEpoch(value, isUtc: true);

  DateTime parseUtc(String value) {
    final match = RegExp(
      r'^(\d{4})-(\d{2})-(\d{2})T(\d{2}):(\d{2}):(\d{2})(?:\.\d+)?(Z|[+-]\d{2}:?\d{2})$',
    ).firstMatch(value);
    if (match == null) throw const FormatException('시간대가 필요한 시각입니다.');
    final year = int.parse(match.group(1)!);
    final month = int.parse(match.group(2)!);
    final day = int.parse(match.group(3)!);
    final date = DateTime.utc(year, month, day);
    final offset = match.group(7)!;
    if (date.year != year ||
        date.month != month ||
        date.day != day ||
        int.parse(match.group(4)!) > 23 ||
        int.parse(match.group(5)!) > 59 ||
        int.parse(match.group(6)!) > 59 ||
        (offset != 'Z' &&
            (int.parse(offset.substring(1, 3)) > 23 ||
                int.parse(offset.substring(offset.length - 2)) > 59))) {
      throw const FormatException('유효하지 않은 시각입니다.');
    }
    try {
      return fromEpochMilliseconds(toEpochMilliseconds(DateTime.parse(value)));
    } on FormatException {
      throw const FormatException('유효하지 않은 시각입니다.');
    }
  }

  String toIsoUtc(DateTime value) =>
      fromEpochMilliseconds(toEpochMilliseconds(value)).toIso8601String();

  tz.TZDateTime koreanTime(DateTime value) => tz.TZDateTime.from(
    fromEpochMilliseconds(toEpochMilliseconds(value)),
    _seoul,
  );

  ({DateTime start, DateTime end}) koreanDayRange(
    int year,
    int month,
    int day,
  ) => (
    start: tz.TZDateTime(_seoul, year, month, day).toUtc(),
    end: tz.TZDateTime(_seoul, year, month, day + 1).toUtc(),
  );
}
