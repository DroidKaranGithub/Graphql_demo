// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_response_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CategoryResponseListImpl _$$CategoryResponseListImplFromJson(
        Map<String, dynamic> json,) =>
    _$CategoryResponseListImpl(
      getCategories: (json['getCategories'] as List<dynamic>?)
          ?.map((e) => Category.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$CategoryResponseListImplToJson(
        _$CategoryResponseListImpl instance,) =>
    <String, dynamic>{
      'getCategories': instance.getCategories,
    };

_$CategoryImpl _$$CategoryImplFromJson(Map<String, dynamic> json) =>
    _$CategoryImpl(
      updatedAt: json['updatedAt'] as String?,
      name: json['name'] as String?,
      id: json['id'] as String?,
      icon: json['icon'] as String?,
      displayName: json['displayName'] as String?,
      description: json['description'] as String?,
      createdAt: json['createdAt'] as String?,
      cms_category_id: json['cms_category_id'] as String?,
      base64Icon: json['base64Icon'] as String?,
      active: json['active'] as bool?,
    );

Map<String, dynamic> _$$CategoryImplToJson(_$CategoryImpl instance) =>
    <String, dynamic>{
      'updatedAt': instance.updatedAt,
      'name': instance.name,
      'id': instance.id,
      'icon': instance.icon,
      'displayName': instance.displayName,
      'description': instance.description,
      'createdAt': instance.createdAt,
      'cms_category_id': instance.cms_category_id,
      'base64Icon': instance.base64Icon,
      'active': instance.active,
    };
