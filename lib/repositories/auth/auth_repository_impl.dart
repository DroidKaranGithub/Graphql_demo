import 'package:dio/dio.dart';
import 'package:flutter_avatar_connex/core/network/dio_provider.dart';
import 'package:flutter_avatar_connex/repositories/auth/auth_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._dio);

  final Dio _dio;
  String? _token;
  String? _otpType;

  @override
  bool isLoggedIn() {
    return _token != null && _token!.isNotEmpty;
  }

  @override
  Future<void> logout() async {
    _token = null;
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
        // _dio.options.headers['Authorization'] = 'Bearer $token';
        _token = token;
        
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
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return AuthRepositoryImpl(dio);
});
