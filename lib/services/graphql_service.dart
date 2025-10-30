import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/core/network/graphql_client.dart';
import 'package:flutter_avatar_connex/core/network/graphql_dio_provider.dart';
import 'package:flutter_avatar_connex/features/account_edit_page/graphql/queries/update_profile_image.graphql.dart';
import 'package:flutter_avatar_connex/features/account_role_page/graphql/queries/update_user_type.graphql.dart';
import 'package:flutter_avatar_connex/features/account_role_page/graphql_schema/schema.graphql.dart';
import 'package:flutter_avatar_connex/features/chat_experience_page/graphql/queries/update_chat_experience.graphql.dart';
import 'package:flutter_avatar_connex/features/chat_experience_page/graphql_schema/schema.graphql.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/graphql/queries/get_influencer_by_userId.graphql.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/graphql/queries/update_influencer_profile.graphql.dart';
import 'package:flutter_avatar_connex/features/creators_dashboard/graphql_schema/schema.graphql.dart';
import 'package:flutter_avatar_connex/features/dashboard/graphql/queries/login_user_data.graphql.dart';
import 'package:flutter_avatar_connex/features/explore_page/graphql/queries/fan_favourite_influencers.graphql.dart';
import 'package:flutter_avatar_connex/features/explore_page/graphql/queries/get_categories_list.graphql.dart';
import 'package:flutter_avatar_connex/features/explore_page/graphql/queries/get_dashboard_list.graphql.dart';
import 'package:flutter_avatar_connex/features/explore_page/graphql/queries/get_influencers_list.graphql.dart';
import 'package:flutter_avatar_connex/features/explore_page/graphql_schema/schema.graphql.dart';
import 'package:flutter_avatar_connex/features/favorites_page/graphql/queries/fan_favourite_influencer.graphql.dart';
import 'package:flutter_avatar_connex/features/favorites_page/graphql/queries/fan_un_favourite_influencer.graphql.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/graphql/queries/get_onboarding_progress.graphql.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/graphql/queries/get_onboarding_step_data.graphql.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/graphql/queries/step_four_upload_introductory_interview.graphql.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/graphql/queries/step_one_upload_consent_video.graphql.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/graphql/queries/step_one_upload_photo_id.graphql.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/graphql/queries/step_three_upload_personality_questionnaire.graphql.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/graphql/queries/step_two_update_influencer_profile.graphql.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/graphql/queries/step_two_upload_avatar_videos.graphql.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/graphql_schema/schema.graphql.dart';
import 'package:flutter_avatar_connex/features/provider/user_provider.dart';
import 'package:flutter_avatar_connex/features/search_page/graphql/queries/popular_influencers_list.graphql.dart';
import 'package:flutter_avatar_connex/features/signup/graphql/queries/register_user_device.graphql.dart';
import 'package:flutter_avatar_connex/features/signup/graphql_schema/schema.graphql.dart'
    hide Enum$UserType;
import 'package:flutter_avatar_connex/features/topics_page/graphql/queries/update_user_interests.graphql.dart';
import 'package:flutter_avatar_connex/features/topics_page/graphql_schema/schema.graphql.dart';
import 'package:flutter_avatar_connex/services/secure_token_storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:graphql_flutter/graphql_flutter.dart' hide Response;
import 'package:http/http.dart' as http;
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

  Future<Query$GetInfluencers?> getInfluencersList(
    int pageNo,
    String? categories,
  ) async {
    try {
      final result = await _client.query$GetInfluencers(
        Options$Query$GetInfluencers(
          fetchPolicy: FetchPolicy.networkOnly,
          variables: Variables$Query$GetInfluencers(
            pagination: Input$PaginationInput(
              page: pageNo,
              limit: 20,
            ),
            categories: [categories],
          ),
        ),
      );

      AppLogger.info('getInfluencersList:->result $result');
      if (result.hasException) {
        throw Exception(result.exception.toString());
      }

      final data = result.data;
      if (data == null) return null;
      AppLogger.info('getInfluencersList:-> data $data');
      return Query$GetInfluencers.fromJson(data);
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

  Future<Mutation$StepOneUploadConsentVideo?> uploadConsentVideo(
    String influencerId,
    String videoFilePath,
  ) async {
    try {
      final upload = await http.MultipartFile.fromPath(
        'file',
        videoFilePath,
        filename: videoFilePath.split('/').last,
      );

      final result = await _client.mutate$StepOneUploadConsentVideo(
        Options$Mutation$StepOneUploadConsentVideo(
          fetchPolicy: FetchPolicy.networkOnly,
          variables: Variables$Mutation$StepOneUploadConsentVideo(
            file: upload,
          ),
        ),
      );
      AppLogger.info('uploadConsentVideo:--> result.$result');
      if (result.hasException) {
        throw Exception(result.exception.toString());
      }

      final data = result.data;

      if (data == null) return null;

      AppLogger.info('uploadConsentVideo:--> data.$data');
      return Mutation$StepOneUploadConsentVideo.fromJson(data);
    } catch (e) {
      throw Exception('Exception caught: $e');
    }
  }

  Future<Mutation$StepOneUploadPhotoIds?> uploadPhotoIds(
    String influencerId,
    String govtIdPath,
    String selfieWithGovtIdPath,
  ) async {
    try {
      final govtIdFile = await http.MultipartFile.fromPath(
        'govtId',
        govtIdPath,
        filename: govtIdPath.split('/').last,
      );
      final selfieFile = await http.MultipartFile.fromPath(
        'selfieWithGovtId',
        selfieWithGovtIdPath,
        filename: selfieWithGovtIdPath.split('/').last,
      );

      final result = await _client.mutate$StepOneUploadPhotoIds(
        Options$Mutation$StepOneUploadPhotoIds(
          fetchPolicy: FetchPolicy.networkOnly,
          variables: Variables$Mutation$StepOneUploadPhotoIds(
            govtId: govtIdFile,
            selfieWithGovtId: selfieFile,
          ),
        ),
      );

      AppLogger.info('uploadPhotoIds:-> result. $result');
      if (result.hasException) {
        throw Exception(result.exception.toString());
      }

      final data = result.data;
      if (data == null) return null;
      AppLogger.info('uploadPhotoIds:-> data. $data');
      return Mutation$StepOneUploadPhotoIds.fromJson(data);
    } catch (e) {
      throw Exception('Exception caught: $e');
    }
  }

  Future<Mutation$StepThreeUploadPersonalityQuestionnaire?>
      uploadPersonalityQuestionnaire({
    required List<String> answers,
  }) async {
    try {
      final result =
          await _client.mutate$StepThreeUploadPersonalityQuestionnaire(
        Options$Mutation$StepThreeUploadPersonalityQuestionnaire(
          variables: Variables$Mutation$StepThreeUploadPersonalityQuestionnaire(
            input: Input$StepThreeInput(answers: answers),
          ),
        ),
      );

      AppLogger.info('uploadPersonalityQuestionnaire:--> result.$result');
      if (result.hasException) {
        throw Exception(result.exception.toString());
      }
      final data = result.data;
      if (data == null) return null;
      AppLogger.info('uploadPersonalityQuestionnaire:--> data.$data');
    } catch (e) {
      throw Exception('Exception caught: $e');
    }
    return null;
  }

  Future<Mutation$StepTwoUpdateInfluencerProfile?>
      stepTwoUpdateInfluencerProfile(
    String displayName,
    String bio,
    String displayImage,
  ) async {
    try {
      final displayImageFile = await http.MultipartFile.fromPath(
        'displayImage',
        displayImage,
        filename: displayImage.split('/').last,
      );
      final result = await _client.mutate$StepTwoUpdateInfluencerProfile(
        Options$Mutation$StepTwoUpdateInfluencerProfile(
          fetchPolicy: FetchPolicy.networkOnly,
          variables: Variables$Mutation$StepTwoUpdateInfluencerProfile(
            input: Input$UpdateInfluencerInput(
              bio: bio,
              displayName: displayName,
            ),
            displayImage: displayImageFile,
          ),
        ),
      );
      AppLogger.info('updateStep2:-> result. $result');
      if (result.hasException) {
        throw Exception(result.exception.toString());
      }

      final data = result.data;
      if (data == null) return null;
      AppLogger.info('updateStep2:-> data. $data');
      return Mutation$StepTwoUpdateInfluencerProfile.fromJson(data);
    } catch (e) {
      rethrow;
    }
  }

  Future<Mutation$StepTwoUploadAvatarVideos?> stepTwoUploadAvatarVideos({
    required List<File> filePaths,
  }) async {
    try {
      final files = <http.MultipartFile>[];
      for (final path in filePaths) {
        files.add(
          await http.MultipartFile.fromPath(
            'files',
            path.toString(),
            filename: p.basename(path.toString()),
          ),
        );
      }

      final result = await _client.mutate$StepTwoUploadAvatarVideos(
        Options$Mutation$StepTwoUploadAvatarVideos(
          fetchPolicy: FetchPolicy.networkOnly,
          variables: Variables$Mutation$StepTwoUploadAvatarVideos(
            files: files,
          ),
        ),
      );

      AppLogger.info('stepTwoUploadAvatarVideos:-> result. $result');
      if (result.hasException) {
        throw Exception(result.exception.toString());
      }

      final data = result.data;
      if (data == null) return null;

      AppLogger.info('stepTwoUploadAvatarVideos:-> data. $data');
      return Mutation$StepTwoUploadAvatarVideos.fromJson(data);
    } catch (e) {
      throw Exception('Exception caught: $e');
    }
  }

  // In GraphQLService
  Future<Query$GetOnboardingProgress?> getOnboardingProgress({
    required String userId,
  }) async {
    try {
      final result = await _client.query$GetOnboardingProgress(
        Options$Query$GetOnboardingProgress(
          variables: Variables$Query$GetOnboardingProgress(userId: userId),
        ),
      );

      AppLogger.info('getOnboardingProgress result $result');
      if (result.hasException) {
        throw Exception(result.exception.toString());
      }
      final data = result.data;
      if (data == null) return null;
      AppLogger.info('getOnboardingProgress data $data');
      return Query$GetOnboardingProgress.fromJson(data);
    } catch (e) {
      throw Exception('Exception caught: $e');
    }
  }

  Future<Mutation$StepFourUploadIntroductoryInterview?>
      stepFourUploadIntroductoryInterview(
    String chatId,
  ) async {
    try {
      final result = await _client.mutate$StepFourUploadIntroductoryInterview(
        Options$Mutation$StepFourUploadIntroductoryInterview(
          fetchPolicy: FetchPolicy.networkOnly,
          variables: Variables$Mutation$StepFourUploadIntroductoryInterview(
            input: Input$StepFourInput(
              chatId: chatId,
            ),
          ),
        ),
      );

      AppLogger.info('Step4 RESPONSE status: $result');
      if (result.hasException) {
        throw Exception(result.exception);
      }
      final data = result.data;
      if (data == null) return null;
      AppLogger.info('Step4 Data: $data');
      return Mutation$StepFourUploadIntroductoryInterview.fromJson(data);
    } catch (e) {
      throw Exception('Exception caught: $e');
    }
  }

  Future<Query$Me?> fetchLoginUserData() async {
    try {
      final result = await _client.query$Me(
        Options$Query$Me(
          fetchPolicy: FetchPolicy.networkOnly,
        ),
      );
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

  Future<Query$PopularInfluencers?> fetchPopularInfluencers({
    int page = 1,
    int limit = 20,
    String? categories,
  }) async {
    try {
      final result = await _client.query$PopularInfluencers(
        Options$Query$PopularInfluencers(
          fetchPolicy: FetchPolicy.networkOnly,
          variables: Variables$Query$PopularInfluencers(
            page: page,
            limit: limit,
            categories: categories != null ? [categories] : null,
          ),
        ),
      );
      AppLogger.info('fetchPopularInfluencers:-> result $result');
      if (result.hasException) {
        throw Exception(result.exception.toString());
      }
      final data = result.data;
      if (data == null) return null;
      AppLogger.info('fetchPopularInfluencers:-> data $data');
      return Query$PopularInfluencers.fromJson(data);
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

  Future<bool> fanLikeUnLikeApiCall(
    String influencerId, {
    required bool isLiked,
  }) async {
    var isSuccess = false;
    try {
      // 👎 Unfavourite mutation
      if (isLiked) {
        final result = await _client.mutate$FanUnFavouriteInfluencer(
          Options$Mutation$FanUnFavouriteInfluencer(
            fetchPolicy: FetchPolicy.networkOnly,
            variables: Variables$Mutation$FanUnFavouriteInfluencer(
              influencerId: influencerId,
            ),
          ),
        );

        AppLogger.info('Unfavourited successfully:result $result');
        if (result.hasException) {
          throw Exception(result.exception.toString());
        }

        final data = result.data;
        if (data == null) return false;
        AppLogger.info('Unfavourited successfully:data $data');
        final response = Mutation$FanUnFavouriteInfluencer.fromJson(data);
        AppLogger.info('Unfavourited successfully:response $response');
        isSuccess = response.fanUnFavouriteInfluencer;
      } else {
        // 👍 Favourite mutation
        final result = await _client.mutate$FanFavouriteInfluencer(
          Options$Mutation$FanFavouriteInfluencer(
            fetchPolicy: FetchPolicy.networkOnly,
            variables: Variables$Mutation$FanFavouriteInfluencer(
              influencerId: influencerId,
            ),
          ),
        );

        AppLogger.info('Favourited successfully:result $result');
        if (result.hasException) {
          throw Exception(result.exception.toString());
        }

        final data = result.data;
        if (data == null) return false;
        AppLogger.info('Favourited successfully:data $data');
        final response = Mutation$FanFavouriteInfluencer.fromJson(data);
        AppLogger.info('Favourited successfully:response $response');
        isSuccess = response.fanFavouriteInfluencer;
      }
      return isSuccess;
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

  Future<Mutation$RegisterUserDevice?> registerUserDeviceApiCall({
    required String deviceId,
  }) async {
    try {
      final result = await _client.mutate$RegisterUserDevice(
        Options$Mutation$RegisterUserDevice(
          variables: Variables$Mutation$RegisterUserDevice(
            deviceId: deviceId,
            deviceType: Enum$DeviceType.MOBILE,
          ),
        ),
      );
      AppLogger.info('registerUserDeviceApiCall:->result $result');
      if (result.hasException) {
        throw Exception(result.exception.toString());
      }
      final data = result.data;
      if (data == null) return null;
      AppLogger.info('registerUserDeviceApiCall:->data $data');
      return Mutation$RegisterUserDevice.fromJson(data);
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

  Future<Query$GetDashboard?> getDashBoardInfluencersList() async {
    try {
      final result = await _client.query$GetDashboard(
        Options$Query$GetDashboard(
          fetchPolicy: FetchPolicy.networkOnly,
        ),
      );
      AppLogger.info('getDashBoardInfluencersList:->result $result');
      if (result.hasException) {
        throw Exception(result.exception.toString());
      }

      final data = result.data;
      if (data == null) return null;
      AppLogger.info('getDashBoardInfluencersList:-> data $data');
      return Query$GetDashboard.fromJson(data);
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

  Future<Query$FanFavouriteInfluencers?> getFanFavouriteInfluencers() async {
    try {
      final result = await _client.query$FanFavouriteInfluencers(
        Options$Query$FanFavouriteInfluencers(
          fetchPolicy: FetchPolicy.networkOnly,
        ),
      );
      AppLogger.info('getFanFavouriteInfluencers:->result $result');
      if (result.hasException) {
        throw Exception(result.exception.toString());
      }

      final data = result.data;
      if (data == null) return null;
      AppLogger.info('getFanFavouriteInfluencers:-> data $data');
      return Query$FanFavouriteInfluencers.fromJson(data);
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

  Future<Mutation$UpdateUserType?> getUpdateUserType(String userType) async {
    try {
      final result = await _client.mutate$UpdateUserType(
        Options$Mutation$UpdateUserType(
          variables: Variables$Mutation$UpdateUserType(
            userType: Enum$UserType.INFLUENCER,
          ),
        ),
      );
      AppLogger.info('getUpdateUserType:->result $result');
      if (result.hasException) {
        throw Exception(result.exception.toString());
      }
      final data = result.data;
      if (data == null) return null;
      AppLogger.info('getUpdateUserType:->data $data');
      return Mutation$UpdateUserType.fromJson(data);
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

  Future<Mutation$UpdateUserInterests?> getUpdateUserInterests(
    List<Input$InterestInput> cmsCategoryId,
  ) async {
    try {
      final variables = Variables$Mutation$UpdateUserInterests(
        input: Input$UpdateUserInterestsInput(
          interests: cmsCategoryId,
        ),
      );
      final result = await _client.mutate$UpdateUserInterests(
        Options$Mutation$UpdateUserInterests(variables: variables),
      );
      AppLogger.info('getUpdateUserInterests:->result $result');
      if (result.hasException) {
        throw Exception(result.exception.toString());
      }
      final data = result.data;
      if (data == null) {
        throw Exception('No data returned from updateProfileImage mutation');
      }
      AppLogger.info('getUpdateUserInterests:->data $data');
      return Mutation$UpdateUserInterests.fromJson(data);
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

  Enum$ChatExperience getChatExperienceEnum(String chatExperience) {
    switch (chatExperience.toUpperCase()) {
      case 'TEXT':
        return Enum$ChatExperience.TEXT;
      case 'AUDIO':
        return Enum$ChatExperience.AUDIO;
      case 'VIDEO':
        return Enum$ChatExperience.VIDEO;
      case 'MIX':
        return Enum$ChatExperience.MIX;
      default:
        throw ArgumentError('Invalid chatExperience value: $chatExperience');
    }
  }

  Future<Mutation$UpdateChatExperience?> getUpdateChatExperience(
    String chatExperience,
  ) async {
    try {
      final result = await _client.mutate$UpdateChatExperience(
        Options$Mutation$UpdateChatExperience(
          variables: Variables$Mutation$UpdateChatExperience(
            input: Input$UpdateChatExperienceInput(
              chatExperience: getChatExperienceEnum(
                chatExperience,
              ),
            ),
          ),
        ),
      );

      AppLogger.info('getUpdateChatExperience:->result $result');
      if (result.hasException) {
        throw Exception(result.exception.toString());
      }
      final data = result.data;
      if (data == null) return null;
      AppLogger.info('getUpdateChatExperience:->data $data');
      return Mutation$UpdateChatExperience.fromJson(data);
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

  Future<Mutation$UpdateProfileImage?> updateFanProfileImage({
    required String profileImagePath,
  }) async {
    final file = await http.MultipartFile.fromPath(
      'profileImage',
      profileImagePath,
      filename: profileImagePath.split('/').last,
    );
    try {
      final options = Options$Mutation$UpdateProfileImage(
        variables: Variables$Mutation$UpdateProfileImage(
          profileImage: file,
        ),
        fetchPolicy: FetchPolicy.networkOnly,
      );
      final result = await _client.mutate(options);
      AppLogger.info('updateFanProfileImage:->result $result');
      if (result.hasException) {
        throw Exception(result.exception.toString());
      }
      final data = result.data;
      if (data == null) {
        throw Exception('No data returned from updateProfileImage mutation');
      }
      AppLogger.info('updateFanProfileImage:->data $data');
      return Mutation$UpdateProfileImage.fromJson(data);
    } catch (e) {
      AppLogger.error(
        'Update Profile Image service error',
        'Update Profile',
        e,
      );
      rethrow;
    }
  }

  Future<Query$GetOnboardingStepData?> fetchOnboardingStepData() async {
    try {
      // Execute the query
      final result = await _client.query$GetOnboardingStepData(
        Options$Query$GetOnboardingStepData(),
      );

      AppLogger.info('fetchOnboardingStepData result: $result');

      // Handle GraphQL exceptions
      if (result.hasException) {
        AppLogger.error(
          'GraphQL Exception (fetchOnboardingStepData): ${result.exception}',
        );
        throw Exception(result.exception.toString());
      }

      // Extract data safely
      final data = result.data;
      if (data == null) {
        AppLogger.info('fetchOnboardingStepData returned null data');
        return null;
      }

      AppLogger.info('fetchOnboardingStepData data: $data');

      // Parse GraphQL response into generated model
      return Query$GetOnboardingStepData.fromJson(data);
    } catch (e) {
      AppLogger.error('fetchOnboardingStepData error: $e');
      throw Exception('Exception caught in fetchOnboardingStepData: $e');
    }
  }

  Future<Query$GetInfluencerByUserId?> getInfluencerByUserIdApiCall(
    String userId,
  ) async {
    try {
      final result = await _client.query$GetInfluencerByUserId(
        Options$Query$GetInfluencerByUserId(
          variables: Variables$Query$GetInfluencerByUserId(
            userId: userId,
          ),
        ),
      );
      AppLogger.info('getInfluencerByUserIdApiCall:->result $result');
      final data = result.data;
      if (data == null) return null;
      AppLogger.info('updateInfluencerProfileApiCall:->data $data');

      return Query$GetInfluencerByUserId.fromJson(data);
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

  Future<Mutation$UpdateInfluencerProfile?> updateInfluencerProfileApiCall({
    required String displayName,
    required String bio,
    required String firstName,
    required String lastName,
  }) async {
    try {
      final result = await _client.mutate$UpdateInfluencerProfile(
        Options$Mutation$UpdateInfluencerProfile(
          variables: Variables$Mutation$UpdateInfluencerProfile(
            input: Input$UpdateInfluencerProfileInput(
              bio: bio,
              displayName: displayName,
              firstName: firstName,
              lastName: lastName,
            ),
          ),
        ),
      );
      AppLogger.info('updateInfluencerProfileApiCall:->result $result');
      final data = result.data;
      if (data == null) return null;
      AppLogger.info('updateInfluencerProfileApiCall:->data $data');

      return Mutation$UpdateInfluencerProfile.fromJson(data);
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
