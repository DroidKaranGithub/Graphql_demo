import 'package:flutter_avatar_connex/features/chat_page/graphql/queries/get_chatroom_messages_list.graphql.dart';
import 'package:flutter_avatar_connex/features/chat_page/graphql_schema/schema.graphql.dart';
import 'package:flutter_avatar_connex/features/influencer_onboarding/welcome_dashboard/model/chat_message.dart';

class ChatPageState {
  const ChatPageState({
    this.isSubmitted = false,
    this.chatFieldFocus = false,
    this.isSuggestionClick = false,
    this.isLongPressStart = false,
    this.isRecording = false,
    this.isLoading = false,
    this.isAudioMessagePlaying = false,
    this.recordingSeconds = 0,
    this.hasError = false,
    this.errorMessage,
    this.chatroomId = '',
    this.message = '',
    this.responseType,
    this.getChatroomMessagesResponse,
    this.messagesList =  const [],
  });

  final bool isSubmitted;
  final bool chatFieldFocus;
  final bool isSuggestionClick;
  final bool isLongPressStart;
  final bool isRecording;
  final bool isLoading;
  final bool isAudioMessagePlaying;
  final int recordingSeconds;
  final bool hasError;
  final String? errorMessage;
  final String? chatroomId;
  final String? message;
  final Enum$ResponseType? responseType;
  final Query$GetChatroomMessages? getChatroomMessagesResponse;
  final List<Query$GetChatroomMessages$getChatroomMessages>? messagesList;

  ChatPageState copyWith({
    List<ChatMessage>? chatMessages,
    bool? isSubmitted,
    bool? chatFieldFocus,
    bool? isSuggestionClick,
    bool? isLongPressStart,
    bool? isRecording,
    bool? isLoading,
    bool? isAudioMessagePlaying,
    int? recordingSeconds,
    bool? hasError,
    String? errorMessage,
    String? chatroomId,
    String? message,
    Enum$ResponseType? responseType,
    Query$GetChatroomMessages? getChatroomMessagesResponse,
    List<Query$GetChatroomMessages$getChatroomMessages>? messagesList,
  }) {
    return ChatPageState(
      isSubmitted: isSubmitted ?? this.isSubmitted,
      chatFieldFocus: chatFieldFocus ?? this.chatFieldFocus,
      isSuggestionClick: isSuggestionClick ?? this.isSuggestionClick,
      isLongPressStart: isLongPressStart ?? this.isLongPressStart,
      isRecording: isRecording ?? this.isRecording,
      isLoading: isLoading ?? this.isLoading,
      isAudioMessagePlaying:
          isAudioMessagePlaying ?? this.isAudioMessagePlaying,
      recordingSeconds: recordingSeconds ?? this.recordingSeconds,
      hasError: hasError ?? this.hasError,
      errorMessage: errorMessage ?? this.errorMessage,
      chatroomId: chatroomId ?? this.chatroomId,
      message: message ?? this.message,
      responseType: responseType ?? this.responseType,
      getChatroomMessagesResponse:
          getChatroomMessagesResponse ?? this.getChatroomMessagesResponse,
      messagesList: messagesList ?? this.messagesList,
    );
  }
}
