import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/core/network/graphql_client.dart';
import 'package:flutter_avatar_connex/features/signup/graphql/queries/register_user.graphql.dart';
import 'package:flutter_avatar_connex/features/signup/graphql_schema/schema.graphql.dart';
import 'package:flutter_avatar_connex/router/app_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:http/http.dart' as http;

class UserRegistrationService {
  UserRegistrationService(
    this._client,
  );

  final GraphQLClient _client;

  Future<Map<String, dynamic>> registerFanUser({
    required String firstName,
    required String lastName,
    required List<String> categories,
    String? email,
    String? username,
    String? sessionJwt,
    String? profileImagePath,
  }) async {
    try {
      final file = await http.MultipartFile.fromPath(
        'profileImage',
        profileImagePath!,
        filename: profileImagePath.split('/').last,
      );
      final result = await _client.mutate$RegisterUser(
        Options$Mutation$RegisterUser(
          fetchPolicy: FetchPolicy.networkOnly,
          variables: Variables$Mutation$RegisterUser(
            input: Input$RegisterUserInput(
              firstName: firstName,
              lastName: lastName,
              userType: Enum$UserType.FAN,
              fanProfile: Input$FanProfileInput(
                name: '$firstName $lastName',
              ),
              categoryIds: categories,
            ),
            profileImage: file,
          ),
        ),
      );

      AppLogger.info('Register Fan User Result: $result');
      if (result.hasException) {
        throw Exception(result.hasException.toString());
      }

      final data = result.data;
      if (data == null) {
        return {
          'success': false,
          'message': 'Unknown error occurred during registration',
        };
      }
      AppLogger.info('Register Fan User data: $data');
      return {
        'success': true,
        'message': 'Register user successful',
      };
    } catch (e) {
      AppLogger.error('Registration service error', 'REGISTRATION', e);
      ScaffoldMessenger.of(navigatorKey.currentContext!).showSnackBar(
        const SnackBar(
          behavior: SnackBarBehavior.floating,
          duration: Duration(seconds: 3),
          content: Text(
            'Something went wrong, Restart the app',
          ),
        ),
      );
      return {
        'success': false,
        'message': 'Unknown error occurred during registration',
      };
    }
  }
}

final userRegistrationServiceProvider =
    Provider<UserRegistrationService>((ref) {
  final client = ref.read(graphqlUserClientProvider);
  return UserRegistrationService(client);
});
