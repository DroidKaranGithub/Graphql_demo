import 'package:dio/dio.dart';
import 'package:flutter_avatar_connex/config/app_config.dart';
import 'package:flutter_avatar_connex/core/network/access_token_interceptor.dart';
import 'package:flutter_avatar_connex/core/network/app_interceptor.dart';
import 'package:flutter_avatar_connex/services/secure_token_storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

SecureTokenStorageService? tokenStorage;
final graphqlUserDioProvider = Provider<Dio>((ref) {
  tokenStorage = ref.read(secureTokenStorageServiceProvider);

  final dio = Dio(
    BaseOptions(
      baseUrl: '${AppConfig.instance.apiBaseUrl}/user/graphql',
      connectTimeout: const Duration(seconds: 120),
      receiveTimeout: const Duration(seconds: 240),
      sendTimeout: const Duration(seconds: 240),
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
  tokenStorage = ref.read(secureTokenStorageServiceProvider);

  final dio = Dio(
    BaseOptions(
      baseUrl: '${AppConfig.instance.apiBaseUrl}/notification/graphql',
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 60),
      sendTimeout: const Duration(seconds: 60),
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
  tokenStorage = ref.read(secureTokenStorageServiceProvider);

  final dio = Dio(
    BaseOptions(
      baseUrl: '${AppConfig.instance.apiBaseUrl}/finance/graphql',
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 60),
      sendTimeout: const Duration(seconds: 60),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${tokenStorage?.getAccessToken()}',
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

final graphqlUploadDioProvider = Provider<Dio>((ref) {
  tokenStorage = ref.read(secureTokenStorageServiceProvider);

  final dio = Dio(
    BaseOptions(
      baseUrl: '${AppConfig.instance.apiBaseUrl}/user/graphql',
      connectTimeout: const Duration(seconds: 120),
      receiveTimeout: const Duration(seconds: 300),
      sendTimeout: const Duration(seconds: 300),
      headers: {
        'Connection': 'keep-alive',
        'Accept': 'application/json',
      },
      maxRedirects: 5,
      followRedirects: true,
    ),
  );

  dio.interceptors.add(
    LogInterceptor(
      responseBody: true,
    ),
  );
  dio.interceptors.add(AppInterceptor(ref));
  return dio;
});

final graphqlAvatarDioProvider = Provider<Dio>((ref) {
  tokenStorage = ref.read(secureTokenStorageServiceProvider);

  final dio = Dio(
    BaseOptions(
      baseUrl: '${AppConfig.instance.apiBaseUrl}/avatar/graphql',
      connectTimeout: const Duration(seconds: 120),
      receiveTimeout: const Duration(seconds: 300),
      sendTimeout: const Duration(seconds: 300),
      headers: {
        'Connection': 'keep-alive',
        'Accept': 'application/json',
      },
      maxRedirects: 5,
      followRedirects: true,
    ),
  );
  dio.interceptors.add(AccessTokenInterceptor(ref));
  dio.interceptors.add(
    LogInterceptor(
      responseBody: true,
    ),
  );
  dio.interceptors.add(AppInterceptor(ref));
  return dio;
});

final graphqlChatDioProvider = Provider<Dio>((ref) {
  tokenStorage = ref.read(secureTokenStorageServiceProvider);

  final dio = Dio(
    BaseOptions(
      baseUrl: '${AppConfig.instance.apiBaseUrl}/chat/graphql',
      connectTimeout: const Duration(seconds: 120),
      receiveTimeout: const Duration(seconds: 300),
      sendTimeout: const Duration(seconds: 300),
      headers: {
        'Connection': 'keep-alive',
        'Accept': 'application/json',
      },
      maxRedirects: 5,
      followRedirects: true,
    ),
  );
  dio.interceptors.add(AccessTokenInterceptor(ref));
  dio.interceptors.add(
    LogInterceptor(
      responseBody: true,
    ),
  );
  dio.interceptors.add(AppInterceptor(ref));
  return dio;
});
 

 

// Future<void> _refreshSession() async {
//     if (_isRefreshing) {
//       final c = Completer<void>();
//       _waiters.add(c);
//       return c.future;
//     }
//     _isRefreshing = true;
//     try {
//       // Get refresh token from current session
//       final refreshJwt = Descope.sessionManager.session?.refreshToken.jwt;
//       if (refreshJwt == null || refreshJwt.isEmpty) {
//         throw Exception('No refresh token available');
//       }
 
//       // Ask Descope for a new session
//       final authResponse = await Descope.auth.refreshSession(refreshJwt);
//       final newSession = DescopeSession.fromAuthenticationResponse(
//           authResponse as AuthenticationResponse);
 
//       // persist tokens
//       final storage = ref.read(secureTokenStorageServiceProvider);
//       await storage.storeToken(
//         accessToken: newSession.sessionJwt,
//         refreshToken: newSession.refreshJwt,
//       );
 
//       // tell Riverpod: auth changed
//       ref.read(tokenVersionProvider.notifier).state++;
//       AppLogger.auth('Session refreshed and tokens stored');
//     } finally {
//       _isRefreshing = false;
//       for (final w in _waiters) {
//         if (!w.isCompleted) w.complete();
//       }
//       _waiters.clear();
//     }
//   }
 
