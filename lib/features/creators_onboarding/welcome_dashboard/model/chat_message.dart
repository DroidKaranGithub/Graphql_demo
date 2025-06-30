import 'dart:convert';

class ChatMessage {
  ChatMessage({
    required this.isSender,
    required this.isFlagged,
    this.message,
    this.messageType,
  });

  /// Factory to create from a map
  factory ChatMessage.fromMap(Map<String, dynamic> map) {
    return ChatMessage(
      message: map['message'] as String,
      isSender: map['isSender'] as bool,
      messageType: map['messageType'] as String? ?? 'text',
      isFlagged: map['isFlagged'] as bool? ?? false,
    );
  }

  /// Factory to create from JSON string
  factory ChatMessage.fromJson(String source) =>
      ChatMessage.fromMap(json.decode(source) as Map<String, dynamic>);

  final String? message;
  final bool isSender;
  final String? messageType;
  final bool isFlagged;

  /// Copy method
  ChatMessage copyWith({
    String? message,
    bool? isSender,
    String? messageType,
    bool? isFlagged,
  }) {
    return ChatMessage(
      message: message ?? this.message,
      isSender: isSender ?? this.isSender,
      messageType: messageType ?? this.messageType,
      isFlagged: isFlagged ?? this.isFlagged,
    );
  }

  /// Convert to Map
  Map<String, dynamic> toMap() {
    return {
      'message': message,
      'isSender': isSender,
      'messageType': messageType,
      'isFlagged': isFlagged,
    };
  }

  /// Convert to JSON string
  String toJson() => json.encode(toMap());

  @override
  String toString() =>
      'ChatMessage(message: $message, isSender: $isSender, messageType: $messageType, isFlagged: $isFlagged,)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is ChatMessage &&
        other.message == message &&
        other.isSender == isSender &&
        other.messageType == messageType &&
        other.isFlagged == isFlagged;
  }

  @override
  int get hashCode =>
      message.hashCode ^
      isSender.hashCode ^
      messageType.hashCode ^
      isFlagged.hashCode;
}
