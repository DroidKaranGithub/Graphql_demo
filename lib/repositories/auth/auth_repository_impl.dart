import 'package:dio/dio.dart';
import 'package:flutter_avatar_connex/core/network/dio_provider.dart';
import 'package:flutter_avatar_connex/features/dashboard/graphql/queries/login_user_data.graphql.dart';
import 'package:flutter_avatar_connex/repositories/auth/auth_repository.dart';
import 'package:flutter_avatar_connex/services/secure_token_storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._dio, this._tokenStorage);

  final Dio _dio;
  final SecureTokenStorageService _tokenStorage;
  String? _otpType;

  @override
  Future<bool> isLoggedIn() async {
    return _tokenStorage.hasValidSession();
  }

  @override
  Future<void> logout() async {
    await _tokenStorage.clearTokens();
  }

  @override
  Future<Map<String, dynamic>> login({
    required String username,
    required String password,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/v1/auth/password/signin',
        data: {
          'loginId': username,
          'password': password,
        },
      );

      final data = response.data;
      if (data != null && data.containsKey('sessionJwt')) {
        final token = data['sessionJwt'] as String;
        
        // Store token securely
        await _tokenStorage.storeToken(
          accessToken: token,
          // Add proper token expiration parsing from JWT
          expiresAt: DateTime.now().add(const Duration(hours: 24)),
        );
        
        final userData = Query$Me$me.fromJson(data);
        // Store user data securely
        await _tokenStorage.storeUserData(userData);
        
        // Return success with the full user data for storage in UserRepository
        return {
          'success': true,
          'userData': data,
        };
      } else {
        return {'success': false, 'message': 'Invalid response format'};
      }
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  @override
  Future<bool> sendEmailOtp({required String loginId}) async {
    try {
      await _dio.post<void>('/v1/auth/otp/signin/email', data: {'loginId': loginId});
      return true;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<bool> sendSmsOtp({required String loginId}) async {
    try {
      await _dio.post<void>('/v1/auth/otp/signin/sms', data: {'loginId': loginId});
      return true;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<bool> verifySmsOtp({
    required String loginId,
    required String code,
  }) async {
    try {
      await _dio.post<void>(
        '/v1/auth/otp/verify/sms',
        data: {
          'loginId': loginId,
          'code': code,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<bool> verifyEmailOtp({
    required String loginId,
    required String code,
  }) async {
    try {
      await _dio.post<void>(
        '/v1/auth/otp/verify/email',
        data: {
          'loginId': loginId,
          'code': code,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  @override
  String? get otpType => _otpType;

  @override
  void setOtpType(String otpType) {
    _otpType = otpType;
  }

  /// Get current access token
  Future<String?> getCurrentToken() async {
    return _tokenStorage.getAccessToken();
  }

  /// Get stored user data
  Future<Query$Me$me?> getStoredUserData() async {
    return _tokenStorage.getUserData();
  }

}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final dio = ref.watch(dioProvider);
  final tokenStorage = ref.watch(secureTokenStorageServiceProvider);
  return AuthRepositoryImpl(dio, tokenStorage);
});
