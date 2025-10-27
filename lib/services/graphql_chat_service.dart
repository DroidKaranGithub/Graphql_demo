import 'package:dio/dio.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/core/network/graphql_client.dart';
import 'package:flutter_avatar_connex/core/network/graphql_dio_provider.dart';
import 'package:flutter_avatar_connex/features/chat_list_page/graphql/queries/get_chat_room_list.graphql.dart';
import 'package:flutter_avatar_connex/features/chat_list_page/graphql_schema/schema.graphql.dart';
import 'package:flutter_avatar_connex/gql/gql_chat_queries.dart';
import 'package:flutter_avatar_connex/models/create_chatroom/create_chatroom.dart';
import 'package:flutter_avatar_connex/models/get_chatroom_messages_response/get_chatroom_messages_response.dart';
import 'package:flutter_avatar_connex/models/send_message_response/send_message_response.dart';
import 'package:flutter_avatar_connex/services/secure_token_storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class GraphQlChatService {
  GraphQlChatService(
    this._chatDio,
    this._tokenStorage,
    this._client,
  );
  final GraphQLClient _client;
  final Dio _chatDio;
  final SecureTokenStorageService _tokenStorage;

  Future<Map<String, dynamic>> getChatroomIdWithMembersApiCall({
    required String influencerid,
  }) async {
    try {
      final token = await _tokenStorage.getAccessToken();
      AppLogger.info(
        'getChatroomIdWithMembersApiCall:: Token available: ${token != null}',
      );
      if (token == null) {
        AppLogger.warning(
          'No token available for getChatroomIdWithMembersApiCall',
        );
      }
      final response = await _chatDio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': GraphQlChatQueries.getChatroomIdWithMembersFetch,
          'variables': {
            'members': [
              {
                'id': influencerid,
                'role': 'INFLUENCER',
              },
            ],
          },
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );
      AppLogger.info(
        'RESPONSE getChatroomId:$response \nStatusCode ${response.statusCode}',
      );
      if (response.data != null) {
        final listData = response.data!['data'];
        if (listData == null) {
          throw Exception('getChatroomIdWithMembers key not found');
        }

        return listData as Map<String, dynamic>;
      } else {
        throw Exception('No getChatroomIdWithMembers data received');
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

  Future<CreateChatroom> createChatRoom({
    required String influencerid,
  }) async {
    try {
      final token = await _tokenStorage.getAccessToken();
      AppLogger.info(
        'createChatRoom:: Token available: ${token != null}',
      );
      if (token == null) {
        AppLogger.warning(
          'No token available for createChatRoom',
        );
      }
      final response = await _chatDio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': GraphQlChatQueries.createChatroomFetch,
          'variables': {
            'createChatroomRequest': {
              'members': [
                {
                  'id': influencerid,
                  'role': 'INFLUENCER',
                },
              ],
            },
          },
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );
      AppLogger.info(
        'RESPONSE createChatRoom:$response \nStatusCode ${response.statusCode}',
      );

      final responseData = response.data;
      if (responseData == null) {
        throw Exception('No createChatRoom data received');
      }

      final parsedData = CreateChatroomResponse.fromJson(responseData);
      // Extract the actual CreateChatroom object
      final chatroom = parsedData.data?.createChatroom;

      if (chatroom == null) {
        throw Exception('createChatRoom data is null or invalid');
      }
      return chatroom;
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

  Future<Query$GetMyChatrooms?> getMyChatRoom({
    required String role,
  }) async {
    try {
      final variables = Variables$Query$GetMyChatrooms(
        roles: [
          if (role.toUpperCase() == 'FAN')
            Enum$ChatroomMemberRole.FAN
          else
            Enum$ChatroomMemberRole.INFLUENCER,
        ],
      );
      final result = await _client.query$GetMyChatrooms(
        Options$Query$GetMyChatrooms(
          variables: variables,
          fetchPolicy: FetchPolicy.networkOnly,
        ),
      );
      AppLogger.info('getMyChatRoom result: $result');
      AppLogger.info('getMyChatRoom data: ${result.data}');
      if (result.hasException) {
        throw Exception(result.exception.toString());
      }

      final data = result.data;
      if (data == null) return null;

      return Query$GetMyChatrooms.fromJson(data);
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

  // Future<List<GetMyChatrooms>> getMyChatRoom({
  //   required String role,
  // }) async {
  //   try {
  //     final token = await _tokenStorage.getAccessToken();
  //     AppLogger.info('getMyChatRoom:: Token available: ${token != null}');
  //     if (token == null) {
  //       AppLogger.warning('No token available for getMyChatRoom');
  //     }
  //     final response = await _chatDio.post<Map<String, dynamic>>(
  //       '',
  //       data: {
  //         'query': GraphQlChatQueries.getMyChatroomsFetch,
  //         'variables': {
  //           'roles': role,
  //         },
  //       },
  //       options: Options(
  //         headers: {
  //           'Content-Type': 'application/json',
  //           if (token != null) 'Authorization': 'Bearer $token',
  //         },
  //       ),
  //     );
  //     AppLogger.info('RESPONSE MyChatRoomList: $response');
  //     AppLogger.info('RESPONSE MyChatRoomList: ${response.statusCode}');
  //     AppLogger.info(
  //       'RESPONSE getMyChatRoom MyChatRoomList: ${response.data}',
  //     );

  //     if (response.data != null) {
  //       final listData =
  //           response.data?['data']?['getMyChatrooms'] as List<dynamic>?;

  //       if (listData == null) {
  //         throw Exception('getMyChatrooms key not found');
  //       }

  //       return listData
  //           .map((e) => GetMyChatrooms.fromJson(e as Map<String, dynamic>))
  //           .toList();
  //     } else {
  //       throw Exception('No getMyChatRoom data received');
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

  Future<GetChatroomMessagesResponse> getMyChatRoomMessages({
    required String chatroomId,
  }) async {
    try {
      final token = await _tokenStorage.getAccessToken();
      AppLogger.info(
        'getMyChatRoomMessages:: Token available: ${token != null}',
      );
      if (token == null) {
        AppLogger.warning('No token available for getMyChatRoomMessages');
      }
      final now = DateTime.now().toUtc();

      final isoDate = now.toIso8601String();

      AppLogger.info(
        'getMyChatRoomMessages:: isoDate: $isoDate --  $chatroomId',
      );
      final response = await _chatDio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': GraphQlChatQueries.getChatroomMessagesFetch,
          'variables': {
            'chatroomId': chatroomId,
            'limit': 100,
            'contentTypes': ['TEXT'],
            'includeDeleted': false,
            'before': isoDate,
          },
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );
      AppLogger.info('RESPONSE getMyChatRoomMessages: $response');
      AppLogger.info('RESPONSE getMyChatRoomMessages: ${response.statusCode}');
      AppLogger.info(
        'RESPONSE getMyChatRoomMessages: ${response.data}',
      );

      // handle errors from GraphQL
      if (response.data?['errors'] != null) {
        final msg = response.data?['errors'][0]['message'] ?? 'Unknown error';
        throw Exception('GraphQL Error: $msg');
      }

      final data = response.data?['data']?['getChatroomMessages'];
      if (data == null) throw Exception('No getChatroomMessages data found');

      return GetChatroomMessagesResponse.fromJson(
        {'getChatroomMessages': data},
      );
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

  Future<SendMessageResponse> sendMessageApiCall({
    required String chatroomId,
    required String message,
    required String responseType,
  }) async {
    try {
      final token = await _tokenStorage.getAccessToken();
      final response = await _chatDio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': GraphQlChatQueries.sendMessageFetch,
          'variables': {
            'request': {
              'chatroomId': chatroomId,
              'message': message,
              'responseType': responseType,
            },
          },
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );
      AppLogger.info('RESPONSE sendMessageApiCall: $response');
      AppLogger.info('RESPONSE sendMessageApiCall: ${response.statusCode}');
      AppLogger.info(
        'RESPONSE  sendMessageApiCall: ${response.data}',
      );

      if (response.data != null) {
        final data = response.data!['data'] as Map<String, dynamic>?;
        if (data == null || data['sendMessage'] == null) {
          throw Exception('sendMessage key not found');
        }

        final sendMessageData = data['sendMessage'] as Map<String, dynamic>;
        AppLogger.info(
          'RESPONSE  sendMessageData: $sendMessageData',
        );
        return SendMessageResponse.fromJson(sendMessageData);
      } else {
        throw Exception('No data received');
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
  final chatDio = ref.read(graphqlChatDioProvider);
  final tokenStorage = ref.read(secureTokenStorageServiceProvider);
  final client = ref.read(graphqlChatClientProvider);
  return GraphQlChatService(chatDio, tokenStorage, client);
});
