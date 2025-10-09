import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/features/chat_list_page/chat_list_page_state.dart';
import 'package:flutter_avatar_connex/services/graphql_chat_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class ChatListViewModel extends StateNotifier<ChatListState> {
  ChatListViewModel(this._graphQLChatService) : super(const ChatListState());

  final GraphQlChatService _graphQLChatService;

  final FocusNode searchFocusNode = FocusNode();
  final TextEditingController searchChatController = TextEditingController();
  DateTimeRange? selectedDateRange;

  Future<void> init() async {
      await getMyChatRoomList();
  }


  Future<void> pickDateRange(BuildContext context) async {
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      initialDateRange: selectedDateRange,
    );

    if (picked != null && picked != selectedDateRange) {
      selectedDateRange = picked;
      final startDate =
          DateFormat('dd-MM-yyyy').format(selectedDateRange!.start);
      final endDate = DateFormat('dd-MM-yyyy').format(selectedDateRange!.end);
      searchChatController.text = '$startDate to $endDate';
      state = state.copyWith(
        searchText: searchChatController.text,
        isSubmitted: false,
        isDateSearch: true,
      );
    }
  }

  void onSearchTextChanged() {
    state = state.copyWith(
      searchText: searchChatController.text,
      isSubmitted: false,
    );
  }

  void submitSearch({required bool isSubmitted}) {
    state = state.copyWith(isSubmitted: isSubmitted);
    if (state.isSubmitted) {
      searchFocusNode.unfocus();
    } else {
      searchFocusNode.hasFocus;
    }
  }

  void clearSearchFocus() {
    searchChatController.clear();
    searchFocusNode.unfocus();
    state = state.copyWith(searchText: '', isDateSearch: false);
  }

  Future<void> getMyChatRoomList() async {
    state = state.copyWith(isLoading: true);
    try {
      final response = await _graphQLChatService.getMyChatRoom(
        role: 'FAN',
      );
      if(response.isNotEmpty){
        state = state.copyWith(getChatRoomList: response,
        isLoading: false,);
      }
      AppLogger.info('ViewModellll RESPONSE getMyChatRoomList: $response');
    } catch (e) {
      AppLogger.error('Error fetching MyChatRoomList: $e');
      // await showDialog<void>(
      //   context: navigatorKey.currentContext!,
      //   builder: (context) => ErrorAlertDialog(
      //     title: 'Notifications',
      //     message: e.toString(),
      //   ),
      // );
      state = state.copyWith(isLoading: false);
    } finally {
      state = state.copyWith(
        isLoading: false,
      );
    }
  }


  @override
  void dispose() {
    searchFocusNode.dispose();
    searchChatController
      ..removeListener(onSearchTextChanged)
      ..dispose();
    super.dispose();
  }
}

final chateViewModelProvider =
    StateNotifierProvider<ChatListViewModel, ChatListState>((ref) {
      final graphQLChatService = ref.read(graphqlChatServiceProvider);
  return ChatListViewModel(graphQLChatService)..init();
});
