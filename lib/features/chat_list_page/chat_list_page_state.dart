import 'package:flutter_avatar_connex/features/chat_list_page/graphql/queries/get_chat_room_list.graphql.dart';


class ChatListState {
  const ChatListState({
    this.searchText = '',
    this.isSubmitted = false,
    this.isDateSearch = false,
    this.isLoading = false,
    this.newGetChatRoomList = const[],
  });
  final String searchText;
  final bool isSubmitted;
  final bool isDateSearch;
  final bool isLoading;
  final List<Query$GetMyChatrooms$getMyChatrooms>? newGetChatRoomList;

  ChatListState copyWith({
    String? searchText,
    bool? isSubmitted,
    bool? isDateSearch,
    bool? isLoading,
    List<Query$GetMyChatrooms$getMyChatrooms>? newGetChatRoomList,
  }) {
    return ChatListState(
      searchText: searchText ?? this.searchText,
      isSubmitted: isSubmitted ?? this.isSubmitted,
      isDateSearch: isDateSearch ?? this.isDateSearch,
      isLoading: isLoading ?? this.isLoading,
      newGetChatRoomList: newGetChatRoomList ?? this.newGetChatRoomList,
    );
  }
}
