enum NetworkFailureKind {
  httpFailure,
  connectionFailure,
  timeoutFailure,
  cancelled,
  configurationFailure,
  unexpectedFailure,
}

class NetworkFailure implements Exception {
  const NetworkFailure(this.kind, {this.statusCode});
  final NetworkFailureKind kind;
  final int? statusCode;
  @override
  String toString() =>
      '통신 오류 (${kind.name}${statusCode == null ? '' : ', $statusCode'})';
}
