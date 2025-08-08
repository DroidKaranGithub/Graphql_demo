import 'package:dio/dio.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/core/network/graphql_dio_provider.dart';
import 'package:flutter_avatar_connex/gql/gql_queries.dart';
import 'package:flutter_avatar_connex/models/category_response_list/category_response_list.dart';
import 'package:flutter_avatar_connex/services/secure_token_storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class GraphQLService {
  GraphQLService(
    this._dio,
    this._notificationDio,
    this._financeDio,
    this._tokenStorage,
  );

  final Dio _dio;
  final Dio _notificationDio;
  final Dio _financeDio;
  final SecureTokenStorageService _tokenStorage;

  Future<CategoryResponseList> getCategoryList() async {
    try {
      final token = await _tokenStorage.getAccessToken();
      AppLogger.info('getCategoryList:: Token available: ${token != null}');

      if (token == null) {
        AppLogger.warning('No token available for getCategoryList');
      }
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
      AppLogger.info(
        'getAllInfluencersList:: Token available: ${token != null}',
      );

      if (token == null) {
        AppLogger.warning('No token available for getAllInfluencersList');
      }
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
        return response.data ?? {};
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

  Future<Map<String, dynamic>> getCreditsListPlans() async {
    try {
      final token = await _tokenStorage.getAccessToken();
      final response = await _financeDio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': GraphQlQueries.creditsListPlansFetch,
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
        throw Exception('No Credits List Plans data received');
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

  Future<Map<String, dynamic>> submitAccessibilityFeedback({
    required String issueType,
    required String description,
    required String severity,
    required String deviceInfo,
    String? assistiveTechnology,
    String? email,
  }) async {
    try {
      final token = await _tokenStorage.getAccessToken();
      AppLogger.info(
        'submitAccessibilityFeedback:: Token available: ${token != null}',
      );

      final response = await _dio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': GraphQlQueries.submitAccessibilityFeedback,
          'variables': {
            'issueType': issueType,
            'description': description,
            'assistiveTechnology': assistiveTechnology,
            'severity': severity,
            'deviceInfo': deviceInfo,
            'email': email,
          },
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );

      AppLogger.info('submitAccessibilityFeedback RESPONSE: $response');
      AppLogger.info(
        'submitAccessibilityFeedback RESPONSE: ${response.statusCode}',
      );

      if (response.data != null && response.data!['data'] != null) {
        return response.data!['data']['submitAccessibilityFeedback']
            as Map<String, dynamic>;
      } else {
        throw Exception('Failed to submit accessibility feedback');
      }
    } catch (e) {
      AppLogger.error(
        'GraphQL Service Error (submitAccessibilityFeedback): $e',
      );
      if (e is DioException) {
        AppLogger.error(
          'DioException details: Status=${e.response?.statusCode}, '
          'Data=${e.response?.data}',
        );
      }
      rethrow;
    }
  }
}

final graphqlServiceProvider = Provider<GraphQLService>((ref) {
  final userDio = ref.watch(graphqlUserDioProvider);
  final notificationDio = ref.watch(graphqlNotificationDioProvider);
  final financeDio = ref.watch(graphqlFinanceDioProvider);
  final tokenStorage = ref.watch(secureTokenStorageServiceProvider);
  return GraphQLService(userDio, notificationDio, financeDio, tokenStorage);
});
