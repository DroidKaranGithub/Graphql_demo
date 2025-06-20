import 'dart:convert';

class ChatMessage {

  /// Factory to create from JSON string
  factory ChatMessage.fromJson(String source) =>
      ChatMessage.fromMap(json.decode(source) as Map<String, dynamic>);

  /// Factory to create from a map
  factory ChatMessage.fromMap(Map<String, dynamic> map) {
    return ChatMessage(
      message: map['message'] as String,
      isSender: map['isSender'] as bool,
    );
  }
  ChatMessage({
    required this.message,
    required this.isSender,
  });

  final String message;
  final bool isSender;

  /// Copy method
  ChatMessage copyWith({
    String? message,
    bool? isSender,
  }) {
    return ChatMessage(
      message: message ?? this.message,
      isSender: isSender ?? this.isSender,
    );
  }

  /// Convert to Map
  Map<String, dynamic> toMap() {
    return {
      'message': message,
      'isSender': isSender,
    };
  }

  /// Convert to JSON string
  String toJson() => json.encode(toMap());

  @override
  String toString() => 'ChatMessage(message: $message, isSender: $isSender)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is ChatMessage &&
        other.message == message &&
        other.isSender == isSender;
  }

  @override
  int get hashCode => message.hashCode ^ isSender.hashCode;
}
