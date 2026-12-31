import 'dart:typed_data';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:healthy_application/core/config/app_config.dart';
import 'package:healthy_application/core/network/dio_client.dart';
import 'package:healthy_application/core/network/network_failure.dart';

class FakeAdapter implements HttpClientAdapter {
  FakeAdapter(this.type, this.status);
  final DioExceptionType? type;
  final int status;
  int calls = 0;
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    calls++;
    if (type != null) {
      throw DioException(
        requestOptions: options,
        type: type!,
        message: 'private-fixture',
      );
    }
    return ResponseBody.fromString(
      '{}',
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  test('응답·오류 분류와 원문 민감 값 차단', () async {
    final cases = [
      (null, 200, null),
      (null, 500, NetworkFailureKind.httpFailure),
      (
        DioExceptionType.connectionError,
        0,
        NetworkFailureKind.connectionFailure,
      ),
      (DioExceptionType.receiveTimeout, 0, NetworkFailureKind.timeoutFailure),
      (DioExceptionType.cancel, 0, NetworkFailureKind.cancelled),
      (DioExceptionType.unknown, 0, NetworkFailureKind.unexpectedFailure),
    ];
    for (final (type, status, failure) in cases) {
      final adapter = FakeAdapter(type, status);
      final client = DioClient(
        const AppConfig(baseUrl: 'https://example.invalid'),
        adapter: adapter,
      );
      expect(adapter.calls, 0);
      if (failure == null) {
        expect((await client.request('GET', '/fixture')).statusCode, 200);
      } else {
        await expectLater(
          client.request('GET', '/fixture'),
          throwsA(
            isA<NetworkFailure>()
                .having((x) => x.kind, '종류', failure)
                .having(
                  (x) => x.toString(),
                  '안전한 오류',
                  isNot(contains('private-fixture')),
                ),
          ),
        );
      }
      client.close();
    }
    final client = DioClient(const AppConfig());
    await expectLater(
      client.request('GET', '/fixture'),
      throwsA(
        isA<NetworkFailure>().having(
          (x) => x.kind,
          '종류',
          NetworkFailureKind.configurationFailure,
        ),
      ),
    );
    client.close();
  });
}
