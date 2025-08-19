class AppConfig {
  const AppConfig({
    required this.descopeProjectId,
    required this.descopeFlowUrl,
    required this.apiBaseUrl,
  });

  final String descopeProjectId;
  final String descopeFlowUrl;
  final String apiBaseUrl;

  static late AppConfig _instance;

  static AppConfig get instance => _instance;

  static void init({
    required String descopeProjectId,
    required String descopeFlowUrl,
    required String apiBaseUrl,
  }) {
    _instance = AppConfig(
      descopeProjectId: descopeProjectId,
      descopeFlowUrl: descopeFlowUrl,
      apiBaseUrl: apiBaseUrl,
    );
  }
}
