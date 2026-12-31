import 'package:dio/dio.dart';
import '../config/app_config.dart';
import 'network_failure.dart';

class DioClient {
  DioClient(this.config, {HttpClientAdapter? adapter})
    : _dio = Dio(
        BaseOptions(
          baseUrl: config.hasValidBaseUrl ? config.baseUrl : '',
          connectTimeout: AppConfig.connectTimeout,
          sendTimeout: AppConfig.sendTimeout,
          receiveTimeout: AppConfig.receiveTimeout,
          followRedirects: false,
        ),
      ) {
    if (adapter != null) _dio.httpClientAdapter = adapter;
  }
  final AppConfig config;
  final Dio _dio;

  Future<Response<dynamic>> request(
    String method,
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    CancelToken? cancelToken,
  }) async {
    final uri = Uri.tryParse(path);
    if (!config.hasValidBaseUrl ||
        uri == null ||
        uri.hasScheme ||
        uri.hasAuthority ||
        !path.startsWith('/') ||
        path.startsWith('//') ||
        path.contains('\\') ||
        uri.hasFragment) {
      throw const NetworkFailure(NetworkFailureKind.configurationFailure);
    }
    try {
      return await _dio.request<dynamic>(
        path,
        data: data,
        queryParameters: queryParameters,
        cancelToken: cancelToken,
        options: Options(method: method),
      );
    } on DioException catch (error) {
      final kind = switch (error.type) {
        DioExceptionType.badResponse => NetworkFailureKind.httpFailure,
        DioExceptionType.connectionError =>
          NetworkFailureKind.connectionFailure,
        DioExceptionType.connectionTimeout ||
        DioExceptionType.sendTimeout ||
        DioExceptionType.receiveTimeout => NetworkFailureKind.timeoutFailure,
        DioExceptionType.cancel => NetworkFailureKind.cancelled,
        _ => NetworkFailureKind.unexpectedFailure,
      };
      throw NetworkFailure(kind, statusCode: error.response?.statusCode);
    } catch (_) {
      throw const NetworkFailure(NetworkFailureKind.unexpectedFailure);
    }
  }

  void close() => _dio.close(force: true);
}
