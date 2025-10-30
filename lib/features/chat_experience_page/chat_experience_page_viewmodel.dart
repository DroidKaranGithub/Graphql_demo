import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/features/chat_experience_page/chat_experience_page_state.dart';
import 'package:flutter_avatar_connex/features/dashboard/graphql/queries/login_user_data.graphql.dart';
import 'package:flutter_avatar_connex/features/provider/user_provider.dart';
import 'package:flutter_avatar_connex/services/graphql_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChatExperienceViewModel extends StateNotifier<ChatExperienceState> {
  ChatExperienceViewModel(
    this._ref,
    this._graphQLService,
  ) : super(const ChatExperienceState());

  final GraphQLService _graphQLService;
  final Ref _ref;
  Query$Me$me? loginUserData;
  Future<void> init() async {
    loginUserData = await _ref.watch(userProvider);
    if (loginUserData != null &&
        loginUserData!.chatExperience != null &&
        loginUserData!.chatExperience!.isNotEmpty) {
      setChatExperienceFromText(loginUserData!.chatExperience!);
    }
  }

  void changeIndex(int index) {
    state = state.copyWith(selectedIndex: index);
    setChatExperienceFromIndex(index);
  }

  void setChatExperienceFromIndex(int index) {
    switch (index) {
      case 0:
        debugPrint('TEXT selected');
        setChatExperienceText('TEXT');
      case 1:
        debugPrint('AUDIO selected');
        setChatExperienceText('AUDIO');
      case 2:
        debugPrint('VIDEO selected');
        setChatExperienceText('VIDEO');
      case 3:
        debugPrint('MIX selected');
        setChatExperienceText('MIX');
      default:
        debugPrint('Unknown index Defaul TEXT');
        setChatExperienceText('TEXT');
    }
  }

  void setChatExperienceFromText(String chatExpText) {
    switch (chatExpText) {
      case 'TEXT':
        debugPrint('TEXT selected');
        setChatExperienceIndex(0);
      case 'AUDIO':
        debugPrint('AUDIO selected');
        setChatExperienceIndex(1);
      case 'VIDEO':
        debugPrint('VIDEO selected');
        setChatExperienceIndex(2);
      case 'MIX':
        debugPrint('MIX selected');
        setChatExperienceIndex(3);
      default:
        debugPrint('Unknown index Defaul TEXT');
        setChatExperienceIndex(0);
    }
  }

  void setChatExperienceText(String chatExp) {
    state = state.copyWith(chatExperience: chatExp);
    getUpdateChatExperience(chatExp);
  }

  void setChatExperienceIndex(int chatExpIndex) {
    state = state.copyWith(selectedIndex: chatExpIndex);
  }

  Future<void> getUpdateChatExperience(
    String chatExperience,
  ) async {
    state = state.copyWith(
      isLoading: true,
    );
    try {
      final response =
          await _graphQLService.getUpdateChatExperience(chatExperience);
      AppLogger.info('Response data getUpdateChatExperience $response');
      await _ref.read(userProvider.notifier).updateUserChatExp(chatExperience);
    } catch (e) {
      AppLogger.error('Error fetching getUpdateChatExperience: $e');
    } finally {
      state = state.copyWith(
        isLoading: false,
      );
    }
  }
}

final chatExperienceViewModelProvider =
    StateNotifierProvider<ChatExperienceViewModel, ChatExperienceState>((ref) {
  final graphQLService = ref.read(graphqlServiceProvider);
  return ChatExperienceViewModel(ref, graphQLService)..init();
});

// TEXT
// AUDIO
// VIDEO
// MIX
