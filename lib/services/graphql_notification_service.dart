import 'package:dio/dio.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/core/network/graphql_client.dart';
import 'package:flutter_avatar_connex/core/network/graphql_dio_provider.dart';
import 'package:flutter_avatar_connex/features/notification_page/graphql/queries/get_notification_list.graphql.dart';
import 'package:flutter_avatar_connex/gql/gql_notification_queries.dart';
import 'package:flutter_avatar_connex/services/secure_token_storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class GraphQlNotificationService {
  GraphQlNotificationService(
    this._notificationDio,
    this._tokenStorage,
    this._client,
  );
  final Dio _notificationDio;
  final SecureTokenStorageService _tokenStorage;
  final GraphQLClient _client;

  Future<Query$GetNotificationList?> getNotificationList({
    double? limit = 20,
  }) async {
    final variables = Variables$Query$GetNotificationList(
      limit: limit,
      offset: null,
      notificationType: null,
    );

    final options = QueryOptions(
      document: documentNodeQueryGetNotificationList,
      variables: variables.toJson(),
      fetchPolicy: FetchPolicy.networkOnly,
    );

    final result = await _client.query(options);

    if (result.hasException) {
      throw Exception(result.exception.toString());
    }

    final data = result.data;
    if (data == null) return null;

    return Query$GetNotificationList.fromJson(data);
  }

// Future<GetNotificationResponse> getNotificationList({double? limit}) async {
//   try {
//     final token = await _tokenStorage.getAccessToken();
//     final response = await _notificationDio.post<Map<String, dynamic>>(
//       '',
//       data: {
//         'query': GraphQlNotificationQueries.notificationListFetch,
//         'variables': {
//           'notificationType': null,
//           'limit': limit,
//           'offset': null,
//         },
//       },
//       options: Options(
//         headers: {
//           'Content-Type': 'application/json',
//           if (token != null) 'Authorization': 'Bearer $token',
//         },
//       ),
//     );
//     AppLogger.info('RESPONSE : $response');
//     AppLogger.info('RESPONSE: ${response.statusCode}');
//     AppLogger.info(
//       'RESPONSE getNotificationList: ${response.data}',
//     );

//     if (response.data != null && response.data!['data'] != null) {
//       return GetNotificationResponse.fromJson(
//         response.data!,
//       );
//     } else {
//       throw Exception('No notification data received');
//     }
//   } catch (e) {
//     AppLogger.error('GraphQL Service Error: $e');
//     if (e is DioException) {
//       AppLogger.error(
//         'DioException details: Status=${e.response?.statusCode}, '
//         'Data=${e.response?.data}',
//       );
//     }
//     rethrow; // Rethrow to let Dio interceptor handle it
//   }
// }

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
  final noticiationDio = ref.read(graphqlNotificationDioProvider);
  final tokenStorage = ref.read(secureTokenStorageServiceProvider);
  final client = ref.read(graphqlNotificationClientProvider);
  return GraphQlNotificationService(
    noticiationDio,
    tokenStorage,
    client,
  );
});
