import 'dart:convert';

class MockDataList {
  MockDataList({
    this.image,
    this.name,
    this.name1,
    this.isFavorite = false,
  });
  factory MockDataList.fromJson(String source) =>
      MockDataList.fromMap(json.decode(source) as Map<String, dynamic>);

  factory MockDataList.fromMap(Map<String, dynamic> map) {
    return MockDataList(
      image: map['image'] as String?,
      name: map['name'] as String?,
      name1: map['name1'] as String?,
    );
  }
  String? image;
  String? name;
  String? name1;
  bool isFavorite;

  MockDataList copyWith({
    String? image,
    String? name,
    String? name1,
    bool? isFavorite,
  }) {
    return MockDataList(
      image: image ?? this.image,
      name: name ?? this.name,
      name1: name1 ?? this.name1,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};

    if (image != null) {
      result.addAll({'image': image});
    }
    if (name != null) {
      result.addAll({'name': name});
    }
    if (name1 != null) {
      result.addAll({'name1': name1});
    }
    if (name1 != null) {
      result.addAll({'name1': name1});
    }

    return result;
  }

  String toJson() => json.encode(toMap());

  @override
  String toString() =>
      'MockDataList(image: $image, name: $name, name1: $name1)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is MockDataList &&
        other.image == image &&
        other.name == name &&
        other.name1 == name1;
  }

  @override
  int get hashCode => image.hashCode ^ name.hashCode ^ name1.hashCode;
}
