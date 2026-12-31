import 'package:flutter_test/flutter_test.dart';
import 'package:healthy_application/core/time/app_time.dart';

void main() {
  final time = AppTime();
  test('밀리초 내림과 UTC 왕복', () {
    expect(
      time.toEpochMilliseconds(
        DateTime.fromMicrosecondsSinceEpoch(-1, isUtc: true),
      ),
      -1,
    );
    final value = time.parseUtc('2026-12-31T14:59:59.999999Z');
    expect(time.toIsoUtc(value), '2026-12-31T14:59:59.999Z');
    expect(
      time.fromEpochMilliseconds(time.toEpochMilliseconds(value)).isUtc,
      true,
    );
  });
  test('오프셋 및 한국 날짜 경계', () {
    final instant = time.parseUtc('2027-01-01T00:00:00+09:00');
    expect(time.toIsoUtc(instant), '2026-12-31T15:00:00.000Z');
    expect(time.koreanTime(instant).day, 1);
    expect(
      time.koreanTime(instant.subtract(const Duration(milliseconds: 1))).day,
      31,
    );
    final range = time.koreanDayRange(2027, 1, 1);
    expect(range.start, instant);
    expect(range.end, instant.add(const Duration(days: 1)));
    expect(() => time.parseUtc('2027-01-01T00:00:00'), throwsFormatException);
    expect(() => time.parseUtc('2027-02-30T00:00:00Z'), throwsFormatException);
  });
}
