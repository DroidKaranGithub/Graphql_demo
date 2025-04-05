import 'package:dio/dio.dart';
import 'package:flutter_avatar_connex/core/network/dio_provider.dart';
import 'package:flutter_avatar_connex/repositories/auth/auth_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._dio);

  final Dio _dio;
  String? _token;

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
        _dio.options.headers['Authorization'] = 'Bearer $token';
        _token = token;
        return {'success': true};
      } else {
        return {'success': false, 'message': 'Invalid response format'};
      }
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return AuthRepositoryImpl(dio);
});
