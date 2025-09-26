import 'package:dio/dio.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/core/network/graphql_dio_provider.dart';
import 'package:flutter_avatar_connex/gql/gql_avatar_queries.dart';
import 'package:flutter_avatar_connex/gql/gql_queries.dart';
import 'package:flutter_avatar_connex/models/create_consent/create_consent.dart';
import 'package:flutter_avatar_connex/services/secure_token_storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class GraphQlAvatarService {
  GraphQlAvatarService(
    this._avatarDio,
    this._tokenStorage,
  );

  final Dio _avatarDio;
  final SecureTokenStorageService _tokenStorage;

  Future<CreateConsent> createConsent() async {
    try {
      final token = await _tokenStorage.getAccessToken();
      final res = await _avatarDio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': GraphQlAvatarQueries.createConsentFetch,
          'variables': {
            'input': {'language': 'english'},
          },
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );

      final root = res.data ?? (throw Exception('Empty GraphQL response'));
      if (root['errors'] != null) {
        throw Exception('GraphQL errors: ${root['errors']}');
      }
      final data = (root['data'] as Map<String, dynamic>?)?['createConsent']
          as Map<String, dynamic>?;

      if (data == null) throw Exception('Missing "createConsent" in response');

      return CreateConsent.fromJson({'createConsent': data});
    } on DioException catch (e) {
      AppLogger.error('createConsent DioException: ${e.response?.data}');
      rethrow;
    }
  }
}

final graphqlAvatarServiceProvider = Provider<GraphQlAvatarService>((ref) {
  final avatarDio = ref.watch(graphqlAvatarDioProvider);
  final tokenStorage = ref.watch(secureTokenStorageServiceProvider);
  return GraphQlAvatarService(
    avatarDio,
    tokenStorage,
  );
});
