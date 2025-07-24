import 'package:flutter_avatar_connex/config/app_config.dart';

class EnvProduction {
  static void init() {
    AppConfig.init(
      descopeProjectId: const String.fromEnvironment(
        'DESCOPE_PROJECT_ID',
      ),
      descopeFlowUrl: const String.fromEnvironment(
        'DESCOPE_FLOW_URL',
      ),
    );
  }
}
