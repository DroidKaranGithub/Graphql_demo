import 'package:dio/dio.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/core/network/graphql_dio_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class UserRegistrationService {
  UserRegistrationService(this._dio);

  final Dio _dio;

  Future<Map<String, dynamic>> registerFanUser({
    required String firstName,
    required String lastName,
    required String email,
    required String username,
    required String sessionJwt,
  }) async {
    const mutation = r'''
      mutation RegisterUser($input: RegisterUserInput!) {
        registerUser(input: $input) {
          success
          message
          user {
            id
            fullName
            profileImageTimestamp
            profileImagePath
          }
        }
      }
    ''';

    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '',
        options: Options(
          headers: {
            'Authorization': 'Bearer $sessionJwt',
            'x-auth-email': email,
            'x-auth-username': username,
          },
        ),
        data: {
          'query': mutation,
          'variables': {
            'input': {
              'firstName': firstName,
              'lastName': lastName,
              'userType': 'FAN',
            },
          },
        },
      );

      final data = response.data;
      if (data != null && data['data'] != null) {
        final innerData = data['data'] as Map<String, dynamic>;
        final registerUserResponse =
            innerData['registerUser'] as Map<String, dynamic>;
        return registerUserResponse;
      }

      if (data != null && data['errors'] != null) {
        final errors = data['errors'] as List<Map<String, dynamic>>;
        if (errors.isNotEmpty) {
          return {
            'success': false,
            'message': errors[0]['message'] ?? 'Registration failed',
          };
        }
      }

      return {
        'success': false,
        'message': 'Unknown error occurred during registration',
      };
    } catch (e) {
      AppLogger.error('Registration service error', 'REGISTRATION', e);
      return {
        'success': false,
        'message': 'Network error during registration',
      };
    }
  }
}

final userRegistrationServiceProvider =
    Provider<UserRegistrationService>((ref) {
  final dio = ref.watch(graphqlUserDioProvider);
  return UserRegistrationService(dio);
});
