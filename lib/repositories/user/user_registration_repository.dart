import 'package:descope/descope.dart';

abstract class UserRegistrationRepository {
  Future<Map<String, dynamic>> registerDescopeUser({
    required DescopeUser descopeUser,
    required bool isFirstAuthentication,
    required String sessionJwt,
  });
  Future<Map<String, dynamic>> registerDescopeUserApi({
    required String firstName,
    required String lastName,
    required List<String> categories,
     String profileImagePath,
  });
}
