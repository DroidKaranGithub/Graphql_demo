import 'package:dio/dio.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/core/network/graphql_dio_provider.dart';
import 'package:flutter_avatar_connex/gql/gql_queries.dart';
import 'package:flutter_avatar_connex/models/category_response_list/category_response_list.dart';
import 'package:flutter_avatar_connex/services/secure_token_storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class GraphQLService {
  GraphQLService(this._dio, this._notificationDio, this._tokenStorage);

  final Dio _dio;
  final Dio _notificationDio;
  final SecureTokenStorageService _tokenStorage;

  Future<CategoryResponseList> getCategoryList() async {
    try {
      final token = await _tokenStorage.getAccessToken();
       AppLogger.info('getCategoryList:: $token');
      final response = await _dio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': GraphQlQueries.categoriesFetch,
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );
      AppLogger.info('RESPONSE: $response');
      AppLogger.info('RESPONSE: ${response.statusCode}');

      if (response.data != null && response.data!['data'] != null) {
        return CategoryResponseList.fromJson(
          response.data!['data'] as Map<String, dynamic>,
        );
      } else {
        throw Exception('No category data received');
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

  Future<Map<String, dynamic>> getAllInfluencersList() async {
    try {
      final token = await _tokenStorage.getAccessToken();
      AppLogger.info('getAllInfluencersList:: $token');
      final response = await _dio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': GraphQlQueries.allInfluencersListFetch,
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );
      AppLogger.info('RESPONSE: $response');
      AppLogger.info('RESPONSE: ${response.statusCode}');
      if (response.data != null && response.data!['data'] != null) {
        return response.data!['data'] as Map<String, dynamic>;
      } else {
        throw Exception('No all influencer data received');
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

  Future<Map<String, dynamic>> getNotificationList({double? limit}) async {
    try {
      final token = await _tokenStorage.getAccessToken();
      final response = await _notificationDio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': GraphQlQueries.notificationListFetch,
          'variables': {'limit': limit},
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );
      AppLogger.info('RESPONSE: $response');
      AppLogger.info('RESPONSE: ${response.statusCode}');

      if (response.data != null && response.data!['data'] != null) {
        return response.data!['data'] as Map<String, dynamic>;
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
}

final graphqlServiceProvider = Provider<GraphQLService>((ref) {
  final userDio = ref.watch(graphqlUserDioProvider);
  final notificationDio = ref.watch(graphqlNotificationDioProvider);
  final tokenStorage = ref.watch(secureTokenStorageServiceProvider);
  return GraphQLService(userDio, notificationDio, tokenStorage);
});
