import 'package:dio/dio.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/core/network/graphql_dio_provider.dart';
import 'package:flutter_avatar_connex/gql/gql_chat_queries.dart';
import 'package:flutter_avatar_connex/models/get_my_chatrooms/get_my_chatrooms.dart';
import 'package:flutter_avatar_connex/services/secure_token_storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class GraphQlChatService {
  GraphQlChatService(
    this._chatDio,
    this._tokenStorage,
  );
  final Dio _chatDio;
  final SecureTokenStorageService _tokenStorage;

  Future<List<GetMyChatrooms>> getMyChatRoom({
    required String role,
  }) async {
    try {
      final token = await _tokenStorage.getAccessToken();
      final response = await _chatDio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': GraphQlChatQueries.getMyChatroomsFetch,
          'variables': {
            'roles': role,
          },
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );
      AppLogger.info('RESPONSE MyChatRoomList: $response');
      AppLogger.info('RESPONSE MyChatRoomList: ${response.statusCode}');
      AppLogger.info(
        'RESPONSE getMyChatRoom MyChatRoomList: ${response.data}',
      );
    
      if (response.data != null) {
      final listData = response.data?['data']?['getMyChatrooms'] as List<dynamic>?;

      if (listData == null) {
        throw Exception('getMyChatrooms key not found');
      }

      return listData
          .map((e) => GetMyChatrooms.fromJson(e as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('No getMyChatRoom data received');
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

final graphqlChatServiceProvider = Provider<GraphQlChatService>((ref) {
  final chatDio = ref.watch(graphqlChatDioProvider);
  final tokenStorage = ref.watch(secureTokenStorageServiceProvider);
  return GraphQlChatService(
    chatDio,
    tokenStorage,
  );
});
