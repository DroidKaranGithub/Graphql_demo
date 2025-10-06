import 'package:dio/dio.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/core/network/graphql_dio_provider.dart';
import 'package:flutter_avatar_connex/gql/gql_notification_queries.dart';
import 'package:flutter_avatar_connex/models/get_notification/get_notification_response.dart';
import 'package:flutter_avatar_connex/services/secure_token_storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class GraphQlNotificationService {
  GraphQlNotificationService(
    this._notificationDio,
    this._tokenStorage,
  );
  final Dio _notificationDio;
  final SecureTokenStorageService _tokenStorage;

  Future<GetNotificationResponse> getNotificationList({double? limit}) async {
    try {
      final token = await _tokenStorage.getAccessToken();
      final response = await _notificationDio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': GraphQlNotificationQueries.notificationListFetch,
          'variables': {
            'notificationType': null,
            'limit': limit,
            'offset': null,
          },
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );
      AppLogger.info('RESPONSE : $response');
      AppLogger.info('RESPONSE: ${response.statusCode}');
      AppLogger.info(
        'RESPONSE getNotificationList: ${response.data}',
      );

      if (response.data != null && response.data!['data'] != null) {
        return GetNotificationResponse.fromJson(
          response.data!,
        );
      } else {
        throw Exception('No notification data received');
      }
    } catch (e) {
      AppLogger.error('GraphQL Service Error: $e');
      if (e is DioException) {
        AppLogger.error(
          'DioException details: Status=${e.response?.statusCode}, '
          'Data=${e.response?.data}',
        );
      }
      rethrow; // Rethrow to let Dio interceptor handle it
    }
  }

  Future<Map<String, dynamic>> markNotificationReadAPI() async {
    try {
      final token = await _tokenStorage.getAccessToken();
      final response = await _notificationDio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': GraphQlNotificationQueries.markAllNotificationsAsReadFetch,
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );
      AppLogger.info('RESPONSE : $response');
      AppLogger.info('RESPONSE: ${response.statusCode}');
      AppLogger.info(
        'RESPONSE markNotificationReadAPI: ${response.data}',
      );

      if (response.data != null && response.data!['data'] != null) {
        final data = response.data!;
        return data;
      } else {
        throw Exception('No markNotificationReadAPI data received');
      }
    } catch (e) {
      AppLogger.error('GraphQL Service Error: $e');
      if (e is DioException) {
        AppLogger.error(
          'DioException details: Status=${e.response?.statusCode}, '
          'Data=${e.response?.data}',
        );
      }
      rethrow; // Rethrow to let Dio interceptor handle it
    }
  }
}

final graphqlNotificationServiceProvider =
    Provider<GraphQlNotificationService>((ref) {
  final noticiationDio = ref.watch(graphqlNotificationDioProvider);
  final tokenStorage = ref.watch(secureTokenStorageServiceProvider);
  return GraphQlNotificationService(
    noticiationDio,
    tokenStorage,
  );
});
