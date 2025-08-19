import 'package:flutter_avatar_connex/config/app_config.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class EnvDevelopment {
  static Future<void> init() async {
    await dotenv.load(fileName: '.env.development');
    AppConfig.init(
      descopeProjectId: dotenv.env['DESCOPE_PROJECT_ID'] ?? '',
      descopeFlowUrl: dotenv.env['DESCOPE_FLOW_URL'] ?? '',
      apiBaseUrl: dotenv.env['API_BASE_URL'] ?? 'https://preprod.avatarconnex.creto.space',
    );
  }
}
