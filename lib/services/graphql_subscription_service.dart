import 'package:flutter_avatar_connex/config/app_config.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/gql/gql_chat_queries.dart';
import 'package:flutter_avatar_connex/services/secure_token_storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class GraphQlSubscriptionService {
  GraphQlSubscriptionService(this._tokenStorage);

  final SecureTokenStorageService _tokenStorage;
  GraphQLClient? _client;

  Future<GraphQLClient> _getClient() async {
    if (_client != null) return _client!;

    final token = await _tokenStorage.getAccessToken();

    final link = WebSocketLink(
      '${AppConfig.instance.apiBaseUrl.replaceFirst("https", "wss")}/chat/graphql',
      config: SocketClientConfig(
        inactivityTimeout: const Duration(minutes: 5),
        initialPayload: {
          'Authorization': 'Bearer $token',
        },
      ),
    );

    _client = GraphQLClient(
      cache: GraphQLCache(),
      link: link,
    );

    return _client!;
  }

  Stream<Map<String, dynamic>?> subscribeMessages(String chatroomId) async* {
    final client = await _getClient();

    final subscription = gql(GraphQlChatQueries.subscribeMessagesFetch);

    final stream = client.subscribe(
      SubscriptionOptions(
        document: subscription,
        variables: {'chatroomId': chatroomId},
      ),
    );

    yield* stream.map((result) {
      if (result.hasException) {
        AppLogger.error('Subscription error: ${result.exception}');
        return null;
      }
      return result.data?['onChatroomMessage'] as Map<String, dynamic>?;
    }).where((event) => event != null);
  }
}

final graphqlSubscriptionServiceProvider =
    Provider<GraphQlSubscriptionService>((ref) {
  final tokenStorage = ref.read(secureTokenStorageServiceProvider);
  return GraphQlSubscriptionService(tokenStorage);
});
