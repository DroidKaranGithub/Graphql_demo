import 'package:dio/dio.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/core/network/graphql_client.dart';
import 'package:flutter_avatar_connex/features/chat_list_page/graphql/queries/get_chat_room_list.graphql.dart';
import 'package:flutter_avatar_connex/features/chat_list_page/graphql_schema/schema.graphql.dart';
import 'package:flutter_avatar_connex/features/chat_page/graphql/queries/get_chatroom_messages_list.graphql.dart';
import 'package:flutter_avatar_connex/features/chat_page/graphql/queries/on_chatroom_message.graphql.dart';
import 'package:flutter_avatar_connex/features/chat_page/graphql/queries/send_message.graphql.dart';
import 'package:flutter_avatar_connex/features/chat_page/graphql_schema/schema.graphql.dart';
import 'package:flutter_avatar_connex/features/subscribe_chat/graphql/queries/create_chatroom.graphql.dart';
import 'package:flutter_avatar_connex/features/subscribe_chat/graphql/queries/get_chatroomId_with_members.graphql.dart';
import 'package:flutter_avatar_connex/features/subscribe_chat/graphql_schema/schema.graphql.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class GraphQlChatService {
  GraphQlChatService(
    this._client,
    this._subscriptionClient,
  );
  final GraphQLClient _client;
  final GraphQLClient _subscriptionClient;

  Future<Query$Query?> getChatroomIdWithMembersApiCall({
    required String influencerid,
  }) async {
    try {
      final result = await _client.query$Query(
        Options$Query$Query(
          variables: Variables$Query$Query(
            members: [
              Input$ChatroomMemberInput(
                id: influencerid,
                role: 'INFLUENCER',
              ),
            ],
          ),
        ),
      );
      AppLogger.info('getChatroomIdWithMembersApiCall: result $result');
      if (result.hasException) {
        throw Exception(result.exception.toString());
      }
      final data = result.data;
      if (data == null) return null;
      AppLogger.info('getChatroomIdWithMembersApiCall: data $data');
      return Query$Query.fromJson(data);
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

  Future<Mutation$CreateChatroom?> createChatRoom({
    required String influencerid,
  }) async {
    try {
      final result = await _client.mutate$CreateChatroom(
        Options$Mutation$CreateChatroom(
          variables: Variables$Mutation$CreateChatroom(
            createChatroomRequest: Input$CreateChatroomRequest(
              members: [
                Input$ChatroomMemberInput(
                  id: influencerid,
                  role: 'INFLUENCER',
                ),
              ],
            ),
          ),
        ),
      );
      AppLogger.info('createChatRoom: result $result');
      if (result.hasException) {
        throw Exception(result.exception.toString());
      }
      final data = result.data;
      if (data == null) return null;
      AppLogger.info('createChatRoom: data $data');
      return Mutation$CreateChatroom.fromJson(data);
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

  Future<Query$GetChatroomMessages?> getMyChatRoomMessages({
    required String chatroomId,
  }) async {
    try {
      final now = DateTime.now().toUtc();
      final isoDate = now.toIso8601String();

      final result = await _client.query$GetChatroomMessages(
        Options$Query$GetChatroomMessages(
          fetchPolicy: FetchPolicy.networkOnly,
          variables: Variables$Query$GetChatroomMessages(
            includeDeleted: false,
            limit: 200,
            chatroomId: chatroomId,
            before: isoDate,
            contentTypes: [
              Enum$ContentType.TEXT,
              Enum$ContentType.AUDIO,
              Enum$ContentType.VIDEO,
            ],
            kinds: [
              Enum$ChatroomMessageKind.USER,
              Enum$ChatroomMessageKind.AGENT,
              Enum$ChatroomMessageKind.PROGRESS,
              Enum$ChatroomMessageKind.SYSTEM,
            ],
          ),
        ),
      );
      AppLogger.info('getMyChatRoom result: $result');
      if (result.hasException) {
        throw Exception(result.exception.toString());
      }
      final data = result.data;
      if (data == null) return null;

      AppLogger.info('getMyChatRoom data: $data');
      return Query$GetChatroomMessages.fromJson(data);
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

  Future<Mutation$SendMessage?> sendMessageApiCall({
    required String chatroomId,
    required String message,
    required Enum$ResponseType responseType,
  }) async {
    try {
      final result = await _client.mutate$SendMessage(
        Options$Mutation$SendMessage(
          variables: Variables$Mutation$SendMessage(
            request: Input$SendChatMessageRequestDto(
              chatroomId: chatroomId,
              message: message,
              responseType: responseType,
            ),
          ),
        ),
      );
      AppLogger.info('sendMessageApiCall: result $result');
      if (result.hasException) {
        throw Exception(result.exception.toString());
      }
      final data = result.data;
      if (data == null) return null;
      AppLogger.info('sendMessageApiCall: data $data');
      return Mutation$SendMessage.fromJson(data);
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

  Stream<Subscription$OnChatroomMessage$onChatroomMessage?>
      subscribeToChatMessages({
    required String chatroomId,
  }) {
    try {
      final subscription = _subscriptionClient.subscribe$OnChatroomMessage(
        Options$Subscription$OnChatroomMessage(
          variables: Variables$Subscription$OnChatroomMessage(
            chatroomId: chatroomId,
          ),
          fetchPolicy: FetchPolicy.networkOnly,
        ),
      );

      AppLogger.info('subscribeToChatMessages: stream initialized');

      // Map the stream data into your model
      return subscription.map((result) {
        if (result.hasException) {
          AppLogger.error(
            'subscribeToChatMessages Subscription Error: ${result.exception}',
          );
          throw Exception(result.exception.toString());
        }
        AppLogger.info('subscribeToChatMessages: result $result');
        final data = result.data;
        AppLogger.info('subscribeToChatMessages: data $data');

        // If you want to return the parsed message object
        return data != null
            ? Subscription$OnChatroomMessage$onChatroomMessage?.fromJson(
                data['onChatroomMessage'] as Map<String, dynamic>,
              )
            : null;
      });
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
  final client = ref.read(graphqlChatClientProvider);
  final subscriptionClient = ref.read(graphqlSubscriptionClientProvider);
  return GraphQlChatService(client, subscriptionClient);
});
