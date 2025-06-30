import 'package:flutter_avatar_connex/features/creators_onboarding/welcome_dashboard/model/chat_message.dart';

class ChatPageState {
  const ChatPageState({
    this.chatMessages = const [],
    this.isSubmitted = false,
    this.chatFieldFocus = false,
    this.isSuggestionClick = false,
    this.isLongPressStart = false,
    this.isRecording = false,
    this.recordingSeconds = 0,
  });

  final List<ChatMessage> chatMessages;
  final bool isSubmitted;
  final bool chatFieldFocus;
  final bool isSuggestionClick;
  final bool isLongPressStart;
  final bool isRecording;
  final int recordingSeconds;

  ChatPageState copyWith({
    List<ChatMessage>? chatMessages,
    bool? isSubmitted,
    bool? chatFieldFocus,
    bool? isSuggestionClick,
    bool? isLongPressStart,
    bool? isRecording,
    int? recordingSeconds,
  }) {
    return ChatPageState(
      chatMessages: chatMessages ?? this.chatMessages,
      isSubmitted: isSubmitted ?? this.isSubmitted,
      chatFieldFocus: chatFieldFocus ?? this.chatFieldFocus,
      isSuggestionClick: isSuggestionClick ?? this.isSuggestionClick,
      isLongPressStart: isLongPressStart ?? this.isLongPressStart,
      isRecording: isRecording ?? this.isRecording,
      recordingSeconds: recordingSeconds ?? this.recordingSeconds,
    );
  }
}
