import 'package:flutter_avatar_connex/config/app_config.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class EnvProduction {
  static Future<void> init() async {
    await dotenv.load(fileName: '.env.production');
    AppConfig.init(
      descopeProjectId: dotenv.env['DESCOPE_PROJECT_ID'] ?? '',
      descopeFlowUrl: dotenv.env['DESCOPE_FLOW_URL'] ?? '',
      apiBaseUrl: dotenv.env['API_BASE_URL'] ?? 'https://api.avatarconnex.creto.space',
    );
  }
}
