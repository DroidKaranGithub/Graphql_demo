import 'package:flutter_avatar_connex/features/influencer_onboarding/welcome_dashboard/model/chat_message.dart';

class ChatPageState {
  const ChatPageState({
    this.chatMessages = const [],
    this.isSubmitted = false,
    this.chatFieldFocus = false,
    this.isSuggestionClick = false,
    this.isLongPressStart = false,
    this.isRecording = false,
    this.isAudioMessagePlaying = false,
    this.recordingSeconds = 0,
    this.hasError = false,
    this.errorMessage,
  });

  final List<ChatMessage> chatMessages;
  final bool isSubmitted;
  final bool chatFieldFocus;
  final bool isSuggestionClick;
  final bool isLongPressStart;
  final bool isRecording;
  final bool isAudioMessagePlaying;
  final int recordingSeconds;
  final bool hasError;
  final String? errorMessage;

  ChatPageState copyWith({
    List<ChatMessage>? chatMessages,
    bool? isSubmitted,
    bool? chatFieldFocus,
    bool? isSuggestionClick,
    bool? isLongPressStart,
    bool? isRecording,
    bool? isAudioMessagePlaying,
    int? recordingSeconds,
    bool? hasError,
    String? errorMessage,
  }) {
    return ChatPageState(
      chatMessages: chatMessages ?? this.chatMessages,
      isSubmitted: isSubmitted ?? this.isSubmitted,
      chatFieldFocus: chatFieldFocus ?? this.chatFieldFocus,
      isSuggestionClick: isSuggestionClick ?? this.isSuggestionClick,
      isLongPressStart: isLongPressStart ?? this.isLongPressStart,
      isRecording: isRecording ?? this.isRecording,
      isAudioMessagePlaying:
          isAudioMessagePlaying ?? this.isAudioMessagePlaying,
      recordingSeconds: recordingSeconds ?? this.recordingSeconds,
      hasError: hasError ?? this.hasError,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
