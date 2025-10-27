import 'package:flutter_avatar_connex/config/app_config.dart';
import 'package:flutter_avatar_connex/services/secure_token_storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:graphql_flutter/graphql_flutter.dart';


final graphqlUserClientProvider = Provider<GraphQLClient>((ref) {
  final tokenStorage = ref.read(secureTokenStorageServiceProvider);

  final httpLink = HttpLink('${AppConfig.instance.apiBaseUrl}/user/graphql');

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

final graphqlNotificationClientProvider = Provider<GraphQLClient>((ref) {
  final tokenStorage = ref.read(secureTokenStorageServiceProvider);

  final httpLink = HttpLink('${AppConfig.instance.apiBaseUrl}/notification/graphql');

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
