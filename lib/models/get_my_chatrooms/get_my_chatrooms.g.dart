// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_my_chatrooms.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GetMyChatroomsImpl _$$GetMyChatroomsImplFromJson(Map<String, dynamic> json) =>
    _$GetMyChatroomsImpl(
      displayPictureBlobPath: json['displayPictureBlobPath'] as String?,
      displayPictureUrl: json['displayPictureUrl'] as String?,
      id: json['id'] as String?,
      organizerId: json['organizerId'] as String?,
      subtitle: json['subtitle'] as String?,
      title: json['title'] as String?,
    );

Map<String, dynamic> _$$GetMyChatroomsImplToJson(
        _$GetMyChatroomsImpl instance,) =>
    <String, dynamic>{
      'displayPictureBlobPath': instance.displayPictureBlobPath,
      'displayPictureUrl': instance.displayPictureUrl,
      'id': instance.id,
      'organizerId': instance.organizerId,
      'subtitle': instance.subtitle,
      'title': instance.title,
    };
