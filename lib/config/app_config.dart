class AppConfig {
  const AppConfig({
    required this.descopeProjectId,
    required this.descopeFlowUrl,
  });

  final String descopeProjectId;
  final String descopeFlowUrl;

  static late AppConfig _instance;

  static AppConfig get instance => _instance;

  static void init({
    required String descopeProjectId,
    required String descopeFlowUrl,
  }) {
    _instance = AppConfig(
      descopeProjectId: descopeProjectId,
      descopeFlowUrl: descopeFlowUrl,
    );
  }
}
