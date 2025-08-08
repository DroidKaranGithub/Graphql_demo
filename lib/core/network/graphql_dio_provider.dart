import 'package:dio/dio.dart';
import 'package:flutter_avatar_connex/core/network/app_interceptor.dart';
import 'package:flutter_avatar_connex/services/secure_token_storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

SecureTokenStorageService? tokenStorage;
final graphqlUserDioProvider = Provider<Dio>((ref) {
  tokenStorage = ref.watch(secureTokenStorageServiceProvider);

  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://preprod.avatarconnex.creto.space/user/graphql',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {
        'Content-Type': 'application/json',
      },
    ),
  );

  dio.interceptors.add(
    LogInterceptor(
      requestBody: true,
      responseBody: true,
    ),
  );
  dio.interceptors.add(AppInterceptor(ref));
  return dio;
});


final graphqlNotificationDioProvider = Provider<Dio>((ref) {
  tokenStorage = ref.watch(secureTokenStorageServiceProvider);

  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://preprod.avatarconnex.creto.space/notification/graphql',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {
        'Content-Type': 'application/json',
      },
    ),
  );

  dio.interceptors.add(
    LogInterceptor(
      requestBody: true,
      responseBody: true,
    ),
  );
  dio.interceptors.add(AppInterceptor(ref));
  return dio;
});


final graphqlFinanceDioProvider = Provider<Dio>((ref) {
  tokenStorage = ref.watch(secureTokenStorageServiceProvider);

  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://preprod.avatarconnex.creto.space/finance/graphql',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {
        'Content-Type': 'application/json',
      },
    ),
  );

  dio.interceptors.add(
    LogInterceptor(
      requestBody: true,
      responseBody: true,
    ),
  );
  dio.interceptors.add(AppInterceptor(ref));
  return dio;
});
