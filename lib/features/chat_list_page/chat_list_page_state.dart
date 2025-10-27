import 'package:flutter_avatar_connex/features/chat_list_page/graphql/queries/get_chat_room_list.graphql.dart';
import 'package:flutter_avatar_connex/models/get_my_chatrooms/get_my_chatrooms.dart';

class ChatListState {
  const ChatListState({
    this.searchText = '',
    this.isSubmitted = false,
    this.isDateSearch = false,
    this.isLoading = false,
    this.getChatRoomList = const[],
    this.newGetChatRoomList = const[],
  });
  final String searchText;
  final bool isSubmitted;
  final bool isDateSearch;
  final bool isLoading;
  final List<GetMyChatrooms> getChatRoomList;
  final List<Query$GetMyChatrooms$getMyChatrooms>? newGetChatRoomList;

  ChatListState copyWith({
    String? searchText,
    bool? isSubmitted,
    bool? isDateSearch,
    bool? isLoading,
    List<GetMyChatrooms>? getChatRoomList,
    List<Query$GetMyChatrooms$getMyChatrooms>? newGetChatRoomList,
  }) {
    return ChatListState(
      searchText: searchText ?? this.searchText,
      isSubmitted: isSubmitted ?? this.isSubmitted,
      isDateSearch: isDateSearch ?? this.isDateSearch,
      isLoading: isLoading ?? this.isLoading,
      getChatRoomList: getChatRoomList ?? this.getChatRoomList,
      newGetChatRoomList: newGetChatRoomList ?? this.newGetChatRoomList,
    );
  }
}
