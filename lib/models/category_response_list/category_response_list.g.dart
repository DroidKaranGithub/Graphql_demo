// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_response_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CategoryResponseListImpl _$$CategoryResponseListImplFromJson(
        Map<String, dynamic> json,) =>
    _$CategoryResponseListImpl(
      getCategories: (json['getCategories'] as List<dynamic>)
          .map((e) => Category.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$CategoryResponseListImplToJson(
        _$CategoryResponseListImpl instance,) =>
    <String, dynamic>{
      'getCategories': instance.getCategories,
    };

_$CategoryImpl _$$CategoryImplFromJson(Map<String, dynamic> json) =>
    _$CategoryImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
    );

Map<String, dynamic> _$$CategoryImplToJson(_$CategoryImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
    };
