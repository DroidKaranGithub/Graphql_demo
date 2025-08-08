import 'package:freezed_annotation/freezed_annotation.dart';

part 'category_response_list.freezed.dart';
part 'category_response_list.g.dart';

@freezed
class CategoryResponseList with _$CategoryResponseList {
  const factory CategoryResponseList({
     List<Category>? getCategories,
  }) = _CategoryResponseList;

  factory CategoryResponseList.fromJson(Map<String, dynamic> json) =>
      _$CategoryResponseListFromJson(json);
}

@freezed
class Category with _$Category {
  const factory Category({
     String? updatedAt,
     String? name,
     String? id,
    String? icon,
     String? displayName,
     String? description,
     String? createdAt,
     String? cms_category_id,
    String? base64Icon,
     bool? active,
  }) = _Category;

  factory Category.fromJson(Map<String, dynamic> json) =>
      _$CategoryFromJson(json);
}
