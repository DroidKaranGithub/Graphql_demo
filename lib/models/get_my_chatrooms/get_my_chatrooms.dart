// file: get_my_chatrooms.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_my_chatrooms.freezed.dart';
part 'get_my_chatrooms.g.dart';

@freezed
class GetMyChatrooms with _$GetMyChatrooms {
  const factory GetMyChatrooms({
    String? displayPictureBlobPath,
    String? displayPictureUrl,
    String? id,
    String? organizerId,
    String? subtitle,
    String? title,
  }) = _GetMyChatrooms;

  factory GetMyChatrooms.fromJson(Map<String, dynamic> json) =>
      _$GetMyChatroomsFromJson(json);
}
