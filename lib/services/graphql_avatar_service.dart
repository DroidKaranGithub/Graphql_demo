import 'package:dio/dio.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/core/network/graphql_client.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/graphql/queries/create_consent.graphql.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/graphql_schema/schema.graphql.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class GraphQlAvatarService {
  GraphQlAvatarService(
    this._client,
  );
  final GraphQLClient _client;

  Future<Mutation$CreateConsent?> createConsent() async {
    try {
      final result = await _client.mutate$CreateConsent(
        Options$Mutation$CreateConsent(
          variables: Variables$Mutation$CreateConsent(
            input: Input$CreateConsentInput(
              language: 'english',
            ),
          ),
        ),
      );
      AppLogger.info('createConsent: result $result');
      if (result.hasException) {
        throw Exception(result.hasException.toString());
      }
      final data = result.data;
      AppLogger.info('createConsent: data $data');
      return Mutation$CreateConsent.fromJson(data!);
    } on DioException catch (e) {
      AppLogger.error('createConsent DioException: ${e.response?.data}');
      rethrow;
    }
  }
}

final graphqlAvatarServiceProvider = Provider<GraphQlAvatarService>((ref) {
  final client = ref.read(graphqlAvatarClientProvider);
  return GraphQlAvatarService(client);
});
