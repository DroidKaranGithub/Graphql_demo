import 'package:flutter_avatar_connex/config/app_config.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/services/secure_token_storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

final graphqlUserClientProvider = Provider<GraphQLClient>((ref) {
  final tokenStorage = ref.read(secureTokenStorageServiceProvider);

  final httpLink = HttpLink('${AppConfig.instance.apiBaseUrl}/user/graphql');

  final authLink = AuthLink(
    getToken: () async {
      final token = await tokenStorage.getAccessToken();
       AppLogger.debug('TOKEN -> Bearer $token');
      return token != null ? 'Bearer $token' : null;
    },
  );

  final link = authLink.concat(httpLink);

  return GraphQLClient(
    link: link,
    cache: GraphQLCache(store: InMemoryStore()),
  );
});

final graphqlChatClientProvider = Provider<GraphQLClient>((ref) {
  final tokenStorage = ref.read(secureTokenStorageServiceProvider);

  final httpLink = HttpLink('${AppConfig.instance.apiBaseUrl}/chat/graphql');

  final authLink = AuthLink(
    getToken: () async {
      final token = await tokenStorage.getAccessToken();
      return token != null ? 'Bearer $token' : null;
    },
  );

  final link = authLink.concat(httpLink);

  return GraphQLClient(
    link: link,
    cache: GraphQLCache(store: InMemoryStore()),
  );
});

final graphqlSubscriptionClientProvider = Provider<GraphQLClient>((ref) {
  final tokenStorage = ref.read(secureTokenStorageServiceProvider);

  final httpLink = HttpLink('${AppConfig.instance.apiBaseUrl}/chat/graphql');

// 🔐 Auth link for HTTP
  final authLink = AuthLink(
    getToken: () async {
      final token = await tokenStorage.getAccessToken();
      return token != null ? 'Bearer $token' : null;
    },
  );

  final authHttpLink = authLink.concat(httpLink);

final wsUrl = AppConfig.instance.apiBaseUrl
    .replaceFirst('https', 'wss')
    .replaceFirst('http', 'ws');
  // 🌐 WebSocket link for Subscriptions
  final wsLink = WebSocketLink(

    // use `wss://` for secure WebSocket
    '$wsUrl/chat/graphql',
    subProtocol: GraphQLProtocol.graphqlTransportWs,
    config: SocketClientConfig(
      inactivityTimeout: const Duration(minutes: 5),
      // 👇 add auth header same as HTTP
      initialPayload: () async {
        final token = await tokenStorage.getAccessToken();
        if (token != null) {
          return {
            'Authorization': 'Bearer $token',
          };
        }
      },

      // 👇 enable new transport if your backend uses it
      // protocols: ['graphql-transport-ws'],
    ),
  );

// ⚡ Combine both links
  final link = Link.split(
    (request) => request.isSubscription, // route subscriptions to wsLink
    wsLink,
    authHttpLink,
  );

  return GraphQLClient(
    link: link,
    cache: GraphQLCache(store: InMemoryStore()),
  );
});

final graphqlNotificationClientProvider = Provider<GraphQLClient>((ref) {
  final tokenStorage = ref.read(secureTokenStorageServiceProvider);

  final httpLink =
      HttpLink('${AppConfig.instance.apiBaseUrl}/notification/graphql');

  final authLink = AuthLink(
    getToken: () async {
      final token = await tokenStorage.getAccessToken();
      return token != null ? 'Bearer $token' : null;
    },
  );

  final link = authLink.concat(httpLink);

  return GraphQLClient(
    link: link,
    cache: GraphQLCache(store: InMemoryStore()),
  );
});

final graphqlFinanceClientProvider = Provider<GraphQLClient>((ref) {
  final tokenStorage = ref.read(secureTokenStorageServiceProvider);

  final httpLink = HttpLink('${AppConfig.instance.apiBaseUrl}/finance/graphql');
   
  final authLink = AuthLink(
    getToken: () async {
      final token = await tokenStorage.getAccessToken();
      return token != null ? 'Bearer $token' : null;
    },
  );

  final link = authLink.concat(httpLink);

  return GraphQLClient(
    link: link,
    cache: GraphQLCache(store: InMemoryStore()),
  );
});

final graphqlAvatarClientProvider = Provider<GraphQLClient>((ref) {
  final tokenStorage = ref.read(secureTokenStorageServiceProvider);

  final httpLink = HttpLink('${AppConfig.instance.apiBaseUrl}/avatar/graphql');

  final authLink = AuthLink(
    getToken: () async {
      final token = await tokenStorage.getAccessToken();
      return token != null ? 'Bearer $token' : null;
    },
  );

  final link = authLink.concat(httpLink);

  return GraphQLClient(
    link: link,
    cache: GraphQLCache(store: InMemoryStore()),
  );
});
