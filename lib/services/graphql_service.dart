import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/core/network/graphql_client.dart';
import 'package:flutter_avatar_connex/core/network/graphql_dio_provider.dart';
import 'package:flutter_avatar_connex/features/dashboard/graphql/queries/login_user_data.graphql.dart';
import 'package:flutter_avatar_connex/features/explore_page/graphql/queries/get_categories_list.graphql.dart';
import 'package:flutter_avatar_connex/features/provider/user_provider.dart';
import 'package:flutter_avatar_connex/gql/gql_queries.dart';
import 'package:flutter_avatar_connex/models/fan_favourite_influencer/fan_favourite_Influencers.dart';
import 'package:flutter_avatar_connex/models/get_onboarding_progress/get_onboarding_progress.dart';
import 'package:flutter_avatar_connex/models/influencer_profile_data/influencer_profile_data.dart';
import 'package:flutter_avatar_connex/models/popular_influencer/popular_influencer_response.dart';
import 'package:flutter_avatar_connex/models/step_three_personality_questionnaire/step_three_personality_questionnaire.dart';
import 'package:flutter_avatar_connex/models/step_two_update_influencer_profile/step_two_update_influencer_profile.dart';
import 'package:flutter_avatar_connex/models/update_profile_image/update_profile_image.dart';
import 'package:flutter_avatar_connex/models/update_user_interests/update_user_interests.dart';
import 'package:flutter_avatar_connex/services/secure_token_storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:graphql_flutter/graphql_flutter.dart' hide Response;
import 'package:http_parser/http_parser.dart';
import 'package:path/path.dart' as p; // basename

class GraphQLService {
  GraphQLService(
    this._dio,
    this._tokenStorage,
    this._ref,
    this._client,
  );

  final GraphQLClient _client;
  final Dio _dio;
  final SecureTokenStorageService _tokenStorage;
  final Ref _ref;

  Future<Query$GetCategories?> getCategoryList() async {
    try {
      final result = await _client.query$GetCategories(
        Options$Query$GetCategories(
          fetchPolicy: FetchPolicy.networkOnly,
        ),
      );
      AppLogger.info('getCategoryList:->result $result');
      if (result.hasException) {
        throw Exception(result.exception.toString());
      }
      AppLogger.info('getCategoryList:-> raw data ${result.data}');
      final data = result.data;
      if (data == null) return null;
      AppLogger.info('getCategoryList:-> data $data');
      return Query$GetCategories.fromJson(data);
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

  // Future<CategoryResponseList> getCategoryList() async {
  //   try {
  //     final token = await _tokenStorage.getAccessToken();
  //     AppLogger.info('getCategoryList:: Token available: ${token != null}');

  //     if (token == null) {
  //       AppLogger.warning('No token available for getCategoryList');
  //     }
  //     final response = await _dio.post<Map<String, dynamic>>(
  //       '',
  //       data: {
  //         'query': GraphQlQueries.categoriesFetch,
  //       },
  //       options: Options(
  //         headers: {
  //           'Content-Type': 'application/json',
  //           if (token != null) 'Authorization': 'Bearer $token',
  //         },
  //       ),
  //     );
  //     AppLogger.info('RESPONSE: $response');
  //     AppLogger.info('RESPONSE: ${response.statusCode}');

  //     if (response.data != null && response.data!['data'] != null) {
  //       return CategoryResponseList.fromJson(
  //         response.data!['data'] as Map<String, dynamic>,
  //       );
  //     } else {
  //       throw Exception('No category data received');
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

  Future<Map<String, dynamic>> getAllInfluencersList(
    int pageNo,
    String? categories,
  ) async {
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
          'query': categories == null || categories == 'ALL'
              ? GraphQlQueries.allInfluencersListFetch
              : GraphQlQueries.influencersListWithCategoryFetch,
          'variables': categories == null || categories == 'ALL'
              ? {
                  'pagination': {
                    'limit': 20,
                    'page': pageNo,
                  },
                }
              : {
                  'pagination': {
                    'page': pageNo,
                    'limit': 20,
                  },
                  'categories': categories,
                },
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
        AppLogger.info('RESPONSE DATA: $response');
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
        final subData = response.data!['data'] as Map<String, dynamic>;
        return subData['submitAccessibilityFeedback'] as Map<String, dynamic>;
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

  Future<Map<String, dynamic>> uploadConsentVideo(
    String influencerId,
    String videoFilePath,
  ) async {
    try {
      final token = await _tokenStorage.getAccessToken();
      final formData = FormData.fromMap({
        'operations': jsonEncode({
          'query': GraphQlQueries.stepOneUploadConsentVideoFetch,
          'variables': {
            'file': null,
          },
        }),
        'map': jsonEncode({
          '0': ['variables.file'],
        }),
        '0': await MultipartFile.fromFile(
          videoFilePath,
          filename: videoFilePath.split('/').last,
        ),
      });

      final response = await _dio.post<Map<String, dynamic>>(
        '',
        data: formData,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'multipart/form-data',
          },
        ),
      );

      if (response.data != null && response.data!['data'] != null) {
        debugPrint('VIDEO UPLOAD -> ${response.data}');
        return response.data!['data'] as Map<String, dynamic>;
      } else {
        throw Exception('No Credits List Plans data received');
      }
    } catch (e) {
      // Error handling as before
      rethrow;
    }
  }

  Future<Map<String, dynamic>> uploadPhotoIds(
    String influencerId,
    String govtIdPath,
    String selfieWithGovtIdPath,
  ) async {
    try {
      final token = await _tokenStorage.getAccessToken();
      final formData = FormData.fromMap({
        'operations': jsonEncode({
          'query': GraphQlQueries.stepOneUploadPhotoIdsFetch,
          'variables': {
            'govtId': null,
            'selfieWithGovtId': null,
          },
        }),
        'map': jsonEncode({
          '0': ['variables.govtId'],
          '1': ['variables.selfieWithGovtId'],
        }),
        '0': await MultipartFile.fromFile(
          govtIdPath,
          filename: govtIdPath.split('/').last,
        ),
        '1': await MultipartFile.fromFile(
          selfieWithGovtIdPath,
          filename: selfieWithGovtIdPath.split('/').last,
        ),
      });

      final response = await _dio.post<Map<String, dynamic>>(
        '', // Your endpoint here
        data: formData,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'multipart/form-data',
          },
        ),
      );

      if (response.data != null && response.data!['data'] != null) {
        return response.data!['data'] as Map<String, dynamic>;
      } else {
        throw Exception('No data received');
      }
    } catch (e) {
      throw Exception('Exception caught: $e');
    }
  }

  Future<StepThreePersonalityQuestionnaire> uploadPersonalityQuestionnaire({
    required List<String> answers,
  }) async {
    try {
      final token = await _tokenStorage.getAccessToken();

      final payload = <String, dynamic>{
        'query': GraphQlQueries.stepThreeUploadPersonalityQuestionnaireFetch,
        'variables': <String, dynamic>{
          'input': <String, dynamic>{
            'answers': answers,
          },
        },
      };

      final response = await _dio.post<Map<String, dynamic>>(
        '',
        data: payload,
        options: Options(
          headers: <String, String>{
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );

      AppLogger.info('Step3 RESPONSE status: ${response.statusCode}');
      AppLogger.info('Step3 RESPONSE data: ${response.data}');

      final root = response.data;

      if (root?['errors'] != null) {
        throw Exception('GraphQL errors: ${root?['errors']}');
      }

      if (root != null && root['data'] != null) {
        return StepThreePersonalityQuestionnaire.fromJson(root);
      }

      throw Exception(
        'Empty GraphQL response for stepThreeUploadPersonalityQuestionnaire',
      );
    } on DioException catch (e) {
      AppLogger.error(
        '''
DioException: status=${e.response?.statusCode}, data=${e.response?.data}''',
      );
      rethrow;
    } catch (e) {
      AppLogger.error('uploadPersonalityQuestionnaire error: $e');
      rethrow;
    }
  }

  Future<StepTwoUpdateInfluencerProfile> stepTwoUpdateInfluencerProfile({
    required Map<String, dynamic> input,
    File? displayImage,
  }) async {
    try {
      final token = await _tokenStorage.getAccessToken();

      if (displayImage == null) {
        final payload = <String, dynamic>{
          'query': GraphQlQueries.stepTwoUpdateInfluencerProfileFetch,
          'variables': <String, dynamic>{
            'displayImage': null,
            'input': input,
          },
        };

        final response = await _dio.post<Map<String, dynamic>>(
          '',
          data: payload,
          options: Options(
            headers: {
              'Content-Type': 'application/json',
              if (token != null) 'Authorization': 'Bearer $token',
            },
          ),
        );

        final root = response.data;
        if (root?['errors'] != null) {
          throw Exception('GraphQL errors: ${root?['errors']}');
        }
        if (root != null && root['data'] != null) {
          return StepTwoUpdateInfluencerProfile.fromGraphql(root);
        }
        throw Exception(
          'Empty GraphQL response for stepTwoUpdateInfluencerProfile',
        );
      }

      final fileName = displayImage.path.split(Platform.pathSeparator).last;

      final operations = {
        'query': GraphQlQueries.stepTwoUpdateInfluencerProfileFetch,
        'variables': {
          'displayImage': null,
          'input': input,
        },
      };

      final fileMap = {
        '0': ['variables.displayImage'],
      };

      final form = FormData.fromMap({
        'operations': jsonEncode(operations),
        'map': jsonEncode(fileMap),
        '0': await MultipartFile.fromFile(
          displayImage.path,
          filename: fileName,
        ),
      });

      final response = await _dio.post<Map<String, dynamic>>(
        '',
        data: form,
        options: Options(
          headers: {
            'Content-Type': 'multipart/form-data',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );

      final root = response.data;
      if (root?['errors'] != null) {
        throw Exception('GraphQL errors: ${root?['errors']}');
      }
      if (root != null && root['data'] != null) {
        return StepTwoUpdateInfluencerProfile.fromGraphql(root);
      }
      throw Exception(
        'Empty GraphQL response for stepTwoUpdateInfluencerProfile',
      );
    } on DioException {
      rethrow;
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>> stepTwoUploadAvatarVideos({
    required List<File> files,
  }) async {
    try {
      if (files.isEmpty) {
        return {
          'fileUrl': <String>[],
          'message': 'No files provided',
          'success': false,
        };
      }

      for (final f in files) {
        final bytes = await f.length();
        if (bytes >= 100000000) {
          throw Exception(
            'File "${p.basename(f.path)}" exceeds 100000000 bytes ($bytes).',
          );
        }
      }

      final token = await _tokenStorage.getAccessToken();

      final operations = {
        'query': GraphQlQueries.stepTwoUploadAvatarVideosFetch,
        'variables': {
          'files': List.filled(files.length, null),
        },
      };

      final fileMap = <String, List<String>>{};
      for (var i = 0; i < files.length; i++) {
        fileMap['$i'] = ['variables.files.$i'];
      }

      final formFields = <String, dynamic>{
        'operations': jsonEncode(operations),
        'map': jsonEncode(fileMap),
      };

      for (var i = 0; i < files.length; i++) {
        final f = files[i];
        formFields['$i'] = await MultipartFile.fromFile(
          f.path,
          filename: p.basename(f.path),
          contentType: MediaType('video', _inferSubtype(f.path)),
        );
      }

      final form = FormData.fromMap(formFields);

      final response = await _dio.post<Map<String, dynamic>>(
        '',
        data: form,
        options: Options(
          headers: {
            'Content-Type': 'multipart/form-data',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );

      final root = response.data;
      if (root?['errors'] != null) {
        throw Exception('GraphQL errors: ${root?['errors']}');
      }

      final data = root?['data'] as Map<String, dynamic>?;
      if (data == null) {
        throw Exception('Empty GraphQL response for stepTwoUploadAvatarVideos');
      }

      return data['stepTwoUploadAvatarVideos'] as Map<String, dynamic>;
    } on DioException catch (e) {
      AppLogger.error(
        '''
DioException: status=${e.response?.statusCode}, data=${e.response?.data}''',
      );
      rethrow;
    } catch (e) {
      AppLogger.error('stepTwoUploadAvatarVideos error: $e');
      rethrow;
    }
  }

  // In GraphQLService

  Future<GetOnboardingProgressResponse> getOnboardingProgress({
    required String userId,
  }) async {
    try {
      final token = await _tokenStorage.getAccessToken();

      final res = await _dio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': GraphQlQueries.getOnboardingProgressFetch,
          'variables': {'userId': userId},
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );

      AppLogger.info('getOnboardingProgress status=${res.statusCode}');

      final root = res.data ?? (throw Exception('Empty GraphQL response'));
      if (root['errors'] != null) {
        throw Exception('GraphQL errors: ${root['errors']}');
      }

      final payload = (root['data'] as Map<String, dynamic>? ??
                  const {})[GraphQlQueries.getOnboardingProgressField]
              as Map<String, dynamic>? ??
          (
            throw Exception(
              'Missing"${GraphQlQueries.getOnboardingProgressField}"in res',
            ),
          );

      return GetOnboardingProgressResponse.fromJson(
        payload as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      AppLogger.error(
        'DioException (getOnboardingProgress): '
        'status=${e.response?.statusCode}, data=${e.response?.data}',
      );
      rethrow;
    } catch (e) {
      AppLogger.error('getOnboardingProgress error: $e');
      rethrow;
    }
  }

  Future<Map<String, dynamic>> stepFourUploadIntroductoryInterview({
    required String chatId,
  }) async {
    try {
      final token = await _tokenStorage.getAccessToken();

      final payload = <String, dynamic>{
        'query': GraphQlQueries.stepFourUploadIntroductoryInterviewFetch,
        'variables': <String, dynamic>{
          'input': <String, dynamic>{'chatId': chatId},
        },
      };

      final response = await _dio.post<Map<String, dynamic>>(
        '',
        data: payload,
        options: Options(
          headers: <String, String>{
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );

      AppLogger.info('Step4 RESPONSE status: ${response.statusCode}');
      AppLogger.info('Step4 RESPONSE data: ${response.data}');

      final root = response.data;

      if (root?['errors'] != null) {
        throw Exception('GraphQL errors: ${root?['errors']}');
      }

      final data = root?['data'] as Map<String, dynamic>?;
      if (data == null) {
        throw Exception(
          'Empty GraphQL response for stepFourUploadIntroductoryInterview',
        );
      }

      const field = GraphQlQueries.stepFourUploadIntroductoryInterviewField;
      final result = data[field] as Map<String, dynamic>?;

      if (result == null) {
        throw Exception('Missing "$field" in GraphQL response');
      }

      return result;
    } on DioException catch (e) {
      AppLogger.error(
        'DioException (stepFourUploadIntroductoryInterview): '
        'status=${e.response?.statusCode}, data=${e.response?.data}',
      );
      rethrow;
    } catch (e) {
      AppLogger.error('stepFourUploadIntroductoryInterview error: $e');
      rethrow;
    }
  }

  Future<Query$Me?> fetchLoginUserData() async {
    try {
      final result = await _client.query$Me(
        Options$Query$Me(
          fetchPolicy: FetchPolicy.networkOnly,
        ),
      );
      AppLogger.info('fetchLoginUserData:->data ${result.data}');
      AppLogger.info('fetchLoginUserData:->result $result');
      if (result.hasException) {
        throw Exception(result.exception.toString());
      }
      final data = result.data;
      if (data == null) return null;
      AppLogger.info('fetchLoginUserData:->data $data');
      final userGraphQLData = Query$Me.fromJson(data);
      await _tokenStorage.storeUserData(
        userGraphQLData.me!,
      );
      _ref.read(userProvider.notifier).storeUser = userGraphQLData.me!;

      return userGraphQLData;
    } on DioException catch (e) {
      AppLogger.error(
        'DioException (fetchLoginUserData): '
        'status=${e.response?.statusCode}, data=${e.response?.data}',
      );
      rethrow;
    } catch (e) {
      AppLogger.error('fetchLoginUserData error: $e');
      rethrow;
    }
  }

  // Future<LoginUserData> fetchLoginUserData() async {
  //   try {
  //     final token = await _tokenStorage.getAccessToken();

  //     final payload = <String, dynamic>{
  //       'query': GraphQlQueries.loginUserDetailFetch,
  //     };

  //     final response = await _dio.post<Map<String, dynamic>>(
  //       '',
  //       data: payload,
  //       options: Options(
  //         headers: <String, String>{
  //           'Content-Type': 'application/json',
  //           if (token != null) 'Authorization': 'Bearer $token',
  //         },
  //       ),
  //     );
  //     AppLogger.info('Login user loaded data: ${response.data}');

  //     final root = response.data;

  //     final graphQLErrors = root?['errors'];
  //     if (graphQLErrors != null) {
  //       throw Exception('GraphQL errors: $graphQLErrors');
  //     }

  //     final data = root?['data'] as Map<String, dynamic>?;
  //     if (data == null) {
  //       throw Exception('Empty GraphQL response for fetchLoginUserData');
  //     }

  //     const fieldName = GraphQlQueries.loginUserDetailField;
  //     final meJson = data[fieldName] as Map<String, dynamic>?;
  //     if (meJson == null) {
  //       throw Exception('Missing "$fieldName" in GraphQL response');
  //     }

  //     final user = LoginUserData.fromJson(
  //       response.data!['data']['me'] as Map<String, dynamic>,
  //     );

  //     AppLogger.info('Login user loaded LoginUserData: $user');
  //     await _tokenStorage.storeUserData(
  //       user,
  //     );
  //     _ref.read(userProvider.notifier).storeUser = user;
  //     return user;
  //   } on DioException catch (e) {
  //     AppLogger.error(
  //       'DioException (fetchLoginUserData): '
  //       'status=${e.response?.statusCode}, data=${e.response?.data}',
  //     );
  //     rethrow;
  //   } catch (e) {
  //     AppLogger.error('fetchLoginUserData error: $e');
  //     rethrow;
  //   }
  // }

  Future<PopularInfluencerResponse> fetchPopularInfluencers({
    int page = 1,
    int limit = 20,
    String? categories,
  }) async {
    try {
      final token = await _tokenStorage.getAccessToken();

      final res = await _dio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': GraphQlQueries.popularInfluencersFetch,
          'variables': {
            'page': page,
            'limit': limit,
            'categories': categories,
          },
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );
      debugPrint('DATTAA');

      AppLogger.info('fetchPopularInfluencers status=${res.statusCode}');
      final root = res.data ?? (throw Exception('Empty GraphQL response'));

      if (root['errors'] != null) {
        throw Exception('GraphQL errors: ${root['errors']}');
      }

      final data = root['data'] as Map<String, dynamic>? ??
          (throw Exception('Missing "data" in GraphQL response'));

      return PopularInfluencerResponse.fromJson({'data': data});
    } on DioException catch (e) {
      AppLogger.error(
        'DioException (fetchPopularInfluencers): '
        'status=${e.response?.statusCode}, data=${e.response?.data}',
      );
      rethrow;
    } catch (e) {
      AppLogger.error('fetchPopularInfluencers error: $e');
      rethrow;
    }
  }

  String _inferSubtype(String path) {
    final lower = path.toLowerCase();
    if (lower.endsWith('.mp4')) return 'mp4';
    if (lower.endsWith('.mov')) return 'quicktime';
    if (lower.endsWith('.webm')) return 'webm';
    if (lower.endsWith('.mkv')) return 'x-matroska';
    return 'mp4';
  }

  Future<Map<String, dynamic>> fanLikeUnLikeApiCall(
    String influencerId, {
    required bool isLiked,
  }) async {
    try {
      final token = await _tokenStorage.getAccessToken();
      final response = await _dio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': isLiked == true
              ? GraphQlQueries.fanUnFavouriteInfluencerFetch
              : GraphQlQueries.fanFavouriteInfluencerFetch,
          'variables': {
            'influencerId': influencerId,
          },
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
        throw Exception('No fanLikeUnLikeApiCall data received');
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

  Future<Map<String, dynamic>> registerUserDeviceApiCall({
    required String deviceId,
  }) async {
    try {
      final token = await _tokenStorage.getAccessToken();
      final response = await _dio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': GraphQlQueries.registerUserDeviceFetch,
          'variables': {
            'deviceId': deviceId,
            'deviceType': 'MOBILE',
          },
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
        throw Exception('No registerUserDeviceApiCall data received');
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

  Future<Map<String, dynamic>> getDashBoardInfluencersList() async {
    try {
      final token = await _tokenStorage.getAccessToken();
      AppLogger.info(
        'getDashBoardInfluencersList:: Token available: ${token != null}',
      );

      if (token == null) {
        AppLogger.warning('No token available for getDashBoardInfluencersList');
      }
      final response = await _dio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': GraphQlQueries.getDashboardFetch,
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
        AppLogger.info('RESPONSE DATA: $response');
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

  Future<FanFavouriteInfluencersResponse> getFanFavouriteInfluencers() async {
    try {
      final token = await _tokenStorage.getAccessToken();
      AppLogger.info(
        'getFanFavouriteInfluencers:: Token available: ${token != null}',
      );

      if (token == null) {
        AppLogger.warning('No token available for getFanFavouriteInfluencers');
      }
      final response = await _dio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': GraphQlQueries.fanFavouriteInfluencersListFetch,
          'variables': {
            'pagination': {
              'limit': 20,
              'page': 1,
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
      AppLogger.info('RESPONSE: $response');
      AppLogger.info('RESPONSE: ${response.statusCode}');
      if (response.data != null && response.data!['data'] != null) {
        AppLogger.info('RESPONSE DATA: $response');
        // final responseData =
        return FanFavouriteInfluencersResponse.fromJson(response.data!);
        // return response.data ?? {};
      } else {
        throw Exception('No all geFanFavouriteInfluencers data received');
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

  Future<Map<String, dynamic>> getUpdateUserType(String userType) async {
    try {
      final token = await _tokenStorage.getAccessToken();
      AppLogger.info(
        'getUpdateUserType:: Token available: ${token != null}',
      );

      if (token == null) {
        AppLogger.warning('No token available for getUpdateUserType');
      }
      final response = await _dio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': GraphQlQueries.updateUserTypeFetch,
          'variables': {
            'userType': userType,
          },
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
        AppLogger.info('RESPONSE DATA: $response');
        return response.data!;
      } else {
        throw Exception('No all getUpdateUserType data received');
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

  Future<Map<String, dynamic>> stepFiveAddSocialMediaLinksApiCall(
    String platform,
    String linkOrHandler,
  ) async {
    try {
      final token = await _tokenStorage.getAccessToken();
      AppLogger.info(
        'stepFiveAddSocialMediaLinksApiCall::Token available: ${token != null}',
      );

      if (token == null) {
        AppLogger.warning(
          'No token available for stepFiveAddSocialMediaLinksApiCall',
        );
      }
      final response = await _dio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': GraphQlQueries.stepFiveAddSocialMediaLinksFetch,
          'variables': {
            'input': {
              'socialMediaLinks': [
                {'platform': platform, 'linkOrHandler': linkOrHandler},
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
      AppLogger.info('RESPONSE: $response');
      AppLogger.info('RESPONSE: ${response.statusCode}');
      if (response.data != null && response.data!['data'] != null) {
        AppLogger.info('RESPONSE DATA: $response');
        return response.data!;
      } else {
        throw Exception(
          'No all stepFiveAddSocialMediaLinksApiCall data received',
        );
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

  Future<UpdateUserInterests> getUpdateUserInterests(
    List<Map<String, dynamic>>? cmsCategoryId,
  ) async {
    try {
      final token = await _tokenStorage.getAccessToken();
      AppLogger.info(
        'getUpdateUserInterests:: Token available: ${token != null}',
      );
      if (token == null) {
        AppLogger.warning('No token available for getUpdateUserInterests');
      }
      final response = await _dio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': GraphQlQueries.updateUserInterestsFetch,
          'variables': {
            'input': {
              'interests': cmsCategoryId,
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
      AppLogger.info('RESPONSE: $response');
      AppLogger.info('RESPONSE: ${response.statusCode}');
      if (response.data != null && response.data!['data'] != null) {
        AppLogger.info(
          'RESPONSE DATA updateUserInterests: ${response.data!['data']}',
        );
        final updateUserInterest = UpdateUserInterests.fromJson(
          response.data!['data'] as Map<String, dynamic>,
        );
        AppLogger.info(
          'RESPONSE DATA getUpdateUserInterests1: $updateUserInterest',
        );
        return updateUserInterest;
      } else {
        throw Exception('No all getUpdateUserInterests data received');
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

  Future<Map<String, dynamic>> getUpdateChatExperience(
    String chatExperience,
  ) async {
    try {
      final token = await _tokenStorage.getAccessToken();
      AppLogger.info(
        'getUpdateChatExperience:: Token available: ${token != null}',
      );
      if (token == null) {
        AppLogger.warning('No token available for getUpdateChatExperience');
      }
      final response = await _dio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': GraphQlQueries.updateChatExperienceFetch,
          'variables': {
            'input': {
              'chatExperience': chatExperience,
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
      AppLogger.info('RESPONSE: $response');
      AppLogger.info('RESPONSE: ${response.statusCode}');
      if (response.data != null && response.data!['data'] != null) {
        AppLogger.info(
          'RESPONSE DATA getUpdateChatExperience: ${response.data!['data']}',
        );
        return response.data!;
      } else {
        throw Exception('No all getUpdateUserInterests data received');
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

  Future<UpdateProfileImageGqlResponse> updateFanProfileImage({
    required String profileImagePath,
  }) async {
    final token = await _tokenStorage.getAccessToken();
    final variables = {
      'profileImage': profileImagePath, // placeholder for Upload
    };

    try {
      Response<Map<String, dynamic>> response;

      final operations = {
        'query': GraphQlQueries.updateProfileImageFetch,
        'variables': variables,
      };

      final map = {
        '0': ['variables.profileImage'],
      };
      final file = await MultipartFile.fromFile(
        profileImagePath,
        filename: profileImagePath.split('/').last,
      );
      final formData = FormData.fromMap({
        'operations': jsonEncode(operations),
        'map': jsonEncode(map),
        '0': file,
      });

      response = await _dio.post<Map<String, dynamic>>(
        '',
        data: formData,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'multipart/form-data',
          },
        ),
      );

      final data = response.data;
      AppLogger.info('RESPONSE DATA $response');
      AppLogger.info('RESPONSE DATA $data');
      if (data == null && data?['data'] == null) {
        AppLogger.error(
          'Update Profile Image service error',
          'Update Profile',
        );
      }
      final updateUser = UpdateProfileImageGqlResponse.fromJson(data!);
      AppLogger.info('RESPONSE DATA INSIDE1 $response');
      return updateUser;
    } catch (e) {
      AppLogger.error(
        'Update Profile Image service error',
        'Update Profile',
        e,
      );
      rethrow;
    }
  }

  Future<InfluencerProfileData> getInfluencerByUserIdApiCall(
    String userId,
  ) async {
    try {
      final token = await _tokenStorage.getAccessToken();
      AppLogger.info(
        'getInfluencerByUserId:: Token available: ${token != null}',
      );
      if (token == null) {
        AppLogger.warning('No token available for getInfluencerByUserId');
      }
      final response = await _dio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': GraphQlQueries.getInfluencerByUserIdFetch,
          'variables': {
            'userId': userId,
          },
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );
      AppLogger.info('get InfluencerByUserID loaded data: ${response.data}');
      final root = response.data;
      final graphQLErrors = root?['errors'];
      if (graphQLErrors != null) {
        throw Exception('GraphQL errors: $graphQLErrors');
      }
      final data = root?['data'] as Map<String, dynamic>?;
      if (data == null) {
        throw Exception('Empty GraphQL response for getInfluencerByUserId');
      }
      final responseData = InfluencerProfileData.fromJson(data);
      return responseData;
    } on DioException catch (e) {
      AppLogger.error(
        'DioException (getInfluencerByUserId): '
        'status=${e.response?.statusCode}, data=${e.response?.data}',
      );
      rethrow;
    } catch (e) {
      AppLogger.error('getInfluencerByUserId error: $e');
      rethrow;
    }
  }

  Future<Map<String, dynamic>> updateInfluencerProfileApiCall({
    required String displayName,
    required String bio,
    required String firstName,
    required String lastName,
  }) async {
    try {
      final token = await _tokenStorage.getAccessToken();
      AppLogger.info(
        'updateInfluencerProfile:: Token available: ${token != null}',
      );
      if (token == null) {
        AppLogger.warning('No token available for updateInfluencerProfile');
      }
      final response = await _dio.post<Map<String, dynamic>>(
        '',
        data: {
          'query': GraphQlQueries.updateInfluencerProfileFetch,
          'variables': {
            'input': {
              'displayName': displayName,
              'bio': bio,
              'firstName': firstName,
              'lastName': lastName,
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
      // AppLogger.info('updateInfluencerProfile loaded data:${response.data}');
      final root = response.data;
      final graphQLErrors = root?['errors'];
      if (graphQLErrors != null) {
        throw Exception('GraphQL errors: $graphQLErrors');
      }
      final data = root?['data'] as Map<String, dynamic>?;
      if (data == null) {
        throw Exception('Empty GraphQL response for updateInfluencerProfile');
      }
      final responseData =
          data['updateInfluencerProfile'] as Map<String, dynamic>?;
      AppLogger.info(
        'updateInfluencerProfile loaded data return: $responseData',
      );
      return responseData!;
    } on DioException catch (e) {
      AppLogger.error(
        'DioException (updateInfluencerProfile): '
        'status=${e.response?.statusCode}, data=${e.response?.data}',
      );
      rethrow;
    } catch (e) {
      AppLogger.error('updateInfluencerProfile error: $e');
      rethrow;
    }
  }
}

final graphqlServiceProvider = Provider<GraphQLService>((ref) {
  final userDio = ref.read(graphqlUserDioProvider);
  final tokenStorage = ref.read(secureTokenStorageServiceProvider);
  final client = ref.read(graphqlUserClientProvider);
  return GraphQLService(
    userDio,
    tokenStorage,
    ref,
    client,
  );
});
