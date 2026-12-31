import 'network_failure.dart';

/// 진단에 허용되는 오류 종류와 HTTP 상태만 반환한다.
String safeNetworkDiagnostic(NetworkFailure failure) => failure.toString();
