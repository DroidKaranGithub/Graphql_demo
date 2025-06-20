import 'package:flutter_avatar_connex/features/creators_onboarding/welcome_dashboard/model/chat_message.dart';

class ChatPageState {
  const ChatPageState({
    this.chatMessages = const [],
    this.isSubmitted = false,
    this.chatFieldFocus = false,
    this.isSuggestionClick = false,
  });

  final List<ChatMessage> chatMessages;
  final bool isSubmitted;
  final bool chatFieldFocus;
  final bool isSuggestionClick;

  ChatPageState copyWith({
    List<ChatMessage>? chatMessages,
    bool? isSubmitted,
    bool? chatFieldFocus,
    bool? isSuggestionClick,
  }) {
    return ChatPageState(
      chatMessages: chatMessages ?? this.chatMessages,
      isSubmitted: isSubmitted ?? this.isSubmitted,
      chatFieldFocus: chatFieldFocus ?? this.chatFieldFocus,
      isSuggestionClick: isSuggestionClick ?? this.isSuggestionClick,
    );
  }
}
