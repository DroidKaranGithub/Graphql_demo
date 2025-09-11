// lib/core/network/access_token_interceptor.dart
import 'package:dio/dio.dart';
import 'package:flutter_avatar_connex/services/secure_token_storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AccessTokenInterceptor extends Interceptor {
  AccessTokenInterceptor(this.ref);
  final Ref ref;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final storage = ref.read(secureTokenStorageServiceProvider);
    final access = await storage.getAccessToken();
    if (access != null && access.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $access';
    }
    handler.next(options);
  }
}
