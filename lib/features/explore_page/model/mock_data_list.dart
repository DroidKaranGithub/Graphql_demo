import 'dart:convert';

class MockDataList {
  MockDataList({
    this.image,
    this.name,
    this.name1,
    this.price,
    this.isFavorite = false,
  });

  factory MockDataList.fromJson(String source) =>
      MockDataList.fromMap(json.decode(source) as Map<String, dynamic>);

  factory MockDataList.fromMap(Map<String, dynamic> map) {
    return MockDataList(
      image: map['image'] as String?,
      name: map['name'] as String?,
      name1: map['name1'] as String?,
      price: map['price'] as String?,
    );
  }

  String? image;
  String? name;
  String? name1;
  String? price;
  bool isFavorite;

  MockDataList copyWith({
    String? image,
    String? name,
    String? name1,
    String? price,
    bool? isFavorite,
  }) {
    return MockDataList(
      image: image ?? this.image,
      name: name ?? this.name,
      name1: name1 ?? this.name1,
      price: price ?? this.price,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};
    if (image != null) result.addAll({'image': image});
    if (name != null) result.addAll({'name': name});
    if (name1 != null) result.addAll({'name1': name1});
    if (price != null) result.addAll({'price': price}); // ✅ Add price
    result.addAll({'isFavorite': isFavorite});
    return result;
  }

  String toJson() => json.encode(toMap());

  @override
  String toString() =>
      // ignore: lines_longer_than_80_chars
      'MockDataList(image: $image, name: $name, name1: $name1, price: $price, isFavorite: $isFavorite)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is MockDataList &&
        other.image == image &&
        other.name == name &&
        other.name1 == name1 &&
        other.price == price &&
        other.isFavorite == isFavorite;
  }

  @override
  int get hashCode =>
      image.hashCode ^
      name.hashCode ^
      name1.hashCode ^
      price.hashCode ^
      isFavorite.hashCode;
}
