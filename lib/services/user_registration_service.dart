import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/core/network/graphql_dio_provider.dart';
import 'package:flutter_avatar_connex/router/app_router.dart';
import 'package:flutter_avatar_connex/services/secure_token_storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class UserRegistrationService {
  UserRegistrationService(this._dio, this._tokenStorage);

  final Dio _dio;

  final SecureTokenStorageService _tokenStorage;

  Future<Map<String, dynamic>> registerFanUser({
    required String firstName,
    required String lastName,
    required List<String> categories,
    String? email,
    String? username,
    String? sessionJwt,
    String? profileImagePath,
  }) async {
    final token = await _tokenStorage.getAccessToken();
    const mutation = r'''
      mutation RegisterUser($input: RegisterUserInput!, $profileImage: Upload) {
  registerUser(input: $input, profileImage: $profileImage) {
    success
    message
    user {
      id
      firstName
      lastName
      fullName
      email
      phoneNumber
      userType
      status
      isEmailVerified
      isPhoneNumberVerified
      isTwoFactorEnabled
      profileImagePath
      profileImageTimestamp
      ciamUserId
      interests {
        id
        name
        displayName
        description
        cms_category_id
        base64Icon
        icon
        active
      }
      chatExperience
      createdAt
      updatedAt
      fan {
        id
        userId
        name
        username
        status
        profileImage
        imageAssets {
          id
          userId
          imageUrl
          imageType
          alt
          originalFilename
          contentType
          uploadedAt
          updatedAt
        }
        createdAt
        updatedAt
      }
      imageAssets {
        id
        userId
        imageUrl
        imageType
        alt
        originalFilename
        uploadedAt
        createdAt
        updatedAt
      }
      fanId
      influencerId
    }
    credits {
      credits
      currency
      message
    }
  }
}
    ''';

    final variables = {
      'input': {
        'firstName': firstName,
        'lastName': lastName,
        'userType': 'FAN',
        'fanProfile': {'name': '$firstName $lastName'},
        'categoryIds': categories,
      },
      'profileImage': null, // placeholder for Upload
    };

    try {
      Response<Map<String, dynamic>> response;

      if (profileImagePath != null && profileImagePath.isNotEmpty) {
        final operations = {
          'query': mutation,
          'variables': variables,
        };

        final map = {
          '0': ['variables.profileImage'],
        };

        final file = await MultipartFile.fromFile(
          profileImagePath,
          filename: profileImagePath.split('/').last,
        );

        final formData = FormData.fromMap({
          'operations': jsonEncode(operations),
          'map': jsonEncode(map),
          '0': file,
        });

        response = await _dio.post<Map<String, dynamic>>(
          '',
          data: formData,
          options: Options(
            headers: {
              'Authorization': 'Bearer $token',
              'Content-Type': 'multipart/form-data',
            },
          ),
        );
      } else {
        response = await _dio.post<Map<String, dynamic>>(
          '',
          options: Options(
            headers: {
              'Authorization': 'Bearer $token',
            },
          ),
          data: {
            'query': mutation,
            'variables': variables,
          },
        );
      }

      final data = response.data;
      if (data != null && data['data'] != null) {
        return data['data']!['registerUser'] as Map<String, dynamic>;
      }

      if (data != null && data['errors'] != null) {
        final errors = data['errors'] as List<dynamic>;
        if (errors.isNotEmpty) {
          return {
            'success': false,
            'message':
                (errors.first as Map)['message'] ?? 'Registration failed',
          };
        }
      }

      return {
        'success': false,
        'message': 'Unknown error occurred during registration',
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
      return {'success': false, 'message': 'Network error during registration'};
    }
  }
}

final userRegistrationServiceProvider =
    Provider<UserRegistrationService>((ref) {
  final dio = ref.watch(graphqlUserDioProvider);

  final tokenStorage = ref.watch(secureTokenStorageServiceProvider);
  return UserRegistrationService(dio, tokenStorage);
});
