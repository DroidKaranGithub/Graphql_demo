import 'dart:convert';

class ChatDataList {
  ChatDataList({
    this.name,
    this.id,
    this.lastMessage,
    this.time,
    this.image,
  });

  factory ChatDataList.fromJson(String source) =>
      ChatDataList.fromMap(json.decode(source) as Map<String, dynamic>);

  factory ChatDataList.fromMap(Map<String, dynamic> map) {
    return ChatDataList(
      name: map['name'] as String?,
      id: map['id'] as String?,
      lastMessage: map['lastMessage'] as String?,
      time: map['time'] as String?,
      image: map['image'] as String?,
    );
  }

  String? name;
  String? id;
  String? lastMessage;
  String? time;
  String? image;

  ChatDataList copyWith({
    String? name,
    String? id,
    String? lastMessage,
    String? time,
    String? image,
  }) {
    return ChatDataList(
      name: name ?? this.name,
      id: id ?? this.id,
      lastMessage: lastMessage ?? this.lastMessage,
      time: time ?? this.time,
      image: image ?? this.image,
    );
  }

  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};
    if (name != null) result.addAll({'name': name});
    if (id != null) result.addAll({'id': id});
    if (lastMessage != null) result.addAll({'lastMessage': lastMessage});
    if (time != null) result.addAll({'time': time});
    if (image != null) result.addAll({'image': image});
    return result;
  }

  String toJson() => json.encode(toMap());

  @override
  String toString() =>
      '''
ChatDataList(name: $name, id: $id, lastMessage: $lastMessage, time: $time, image: $image)''';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is ChatDataList &&
        other.name == name &&
        other.id == id &&
        other.lastMessage == lastMessage &&
        other.time == time &&
        other.image == image;
  }

  @override
  int get hashCode =>
      name.hashCode ^
      id.hashCode ^
      lastMessage.hashCode ^
      time.hashCode ^
      image.hashCode;
}
