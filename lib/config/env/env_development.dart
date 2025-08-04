import 'package:flutter_avatar_connex/config/app_config.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class EnvDevelopment {
  static Future<void> init() async {
    // Load development environment file
    await dotenv.load(fileName: '.env.development');
    
    AppConfig.init(
      descopeProjectId: dotenv.env['DESCOPE_PROJECT_ID'] ?? 
        const String.fromEnvironment('DESCOPE_PROJECT_ID'),
      descopeFlowUrl: dotenv.env['DESCOPE_FLOW_URL'] ?? 
        const String.fromEnvironment('DESCOPE_FLOW_URL'),
    );
  }
}
