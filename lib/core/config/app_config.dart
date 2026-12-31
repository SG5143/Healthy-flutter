class AppConfig {
  const AppConfig({
    this.baseUrl = const String.fromEnvironment('API_BASE_URL'),
  });
  final String baseUrl;
  static const connectTimeout = Duration(seconds: 10);
  static const sendTimeout = Duration(seconds: 15);
  static const receiveTimeout = Duration(seconds: 15);

  bool get hasValidBaseUrl {
    final uri = Uri.tryParse(baseUrl);
    return uri != null &&
        uri.scheme == 'https' &&
        uri.host.isNotEmpty &&
        uri.userInfo.isEmpty &&
        !uri.hasQuery &&
        !uri.hasFragment;
  }
}
