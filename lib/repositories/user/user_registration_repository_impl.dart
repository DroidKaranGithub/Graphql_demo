import 'package:descope/descope.dart';
import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/repositories/user/user_registration_repository.dart';
import 'package:flutter_avatar_connex/services/user_registration_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class UserRegistrationRepositoryImpl implements UserRegistrationRepository {
  UserRegistrationRepositoryImpl(this._registrationService);

  final UserRegistrationService _registrationService;

  @override
  Future<Map<String, dynamic>> registerDescopeUser({
    required DescopeUser descopeUser,
    required bool isFirstAuthentication,
    required String sessionJwt,
  }) async {
    if (!isFirstAuthentication) {
      return {
        'success': true,
        'message': 'User already exists',
      };
    }

    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final email = descopeUser.email ?? '';
    final username = descopeUser.loginIds.isNotEmpty
        ? descopeUser.loginIds.first
        : email.split('@').first;

    final randomEmail = 'testuser_$timestamp@example.com';
    final uniqueUsername = '${username}_$timestamp';
    debugPrint('USER REGISTER -> ${descopeUser.email}');
    debugPrint('USER REGISTER -> ${descopeUser.name}');
    debugPrint('USER REGISTER -> ${descopeUser.middleName}');
    return _registrationService.registerFanUser(
      firstName: descopeUser.name ?? email.split(' ').first,
      lastName: descopeUser.name ?? '',
      email: randomEmail,
      username: uniqueUsername,
      sessionJwt: sessionJwt,
    );
  }
}

final userRegistrationRepositoryProvider =
    Provider<UserRegistrationRepository>((ref) {
  final registrationService = ref.watch(userRegistrationServiceProvider);
  return UserRegistrationRepositoryImpl(registrationService);
});
