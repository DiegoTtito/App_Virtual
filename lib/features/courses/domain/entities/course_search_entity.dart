import 'dart:convert';

List<CourseSearchEntity> courseSearchEntityFromJson(dynamic json) {
  if (json is List) {
    return json.map((x) => CourseSearchEntity.fromJson(x)).toList();
  } else {
    return [];
  }
}

String courseSearchEntityToJson(List<CourseSearchEntity> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class CourseSearchEntity {
  final int id;
  final String title;
  final String categoryName;
  final int price;
  final int courseLevelId;
  final String urlPortada;
  final String portada;
  final bool owner;
  final int priceWithDiscount;
  final int du;

  CourseSearchEntity({
    required this.id,
    required this.title,
    required this.categoryName,
    required this.price,
    required this.courseLevelId,
    required this.urlPortada,
    required this.portada,
    required this.owner,
    required this.priceWithDiscount,
    required this.du,
  });

  CourseSearchEntity copyWith({
    int? id,
    String? title,
    String? categoryName,
    int? price,
    int? courseLevelId,
    String? urlPortada,
    String? portada,
    bool? owner,
    int? priceWithDiscount,
    int? du,
  }) =>
      CourseSearchEntity(
        id: id ?? this.id,
        title: title ?? this.title,
        categoryName: categoryName ?? this.categoryName,
        price: price ?? this.price,
        courseLevelId: courseLevelId ?? this.courseLevelId,
        urlPortada: urlPortada ?? this.urlPortada,
        portada: portada ?? this.portada,
        owner: owner ?? this.owner,
        priceWithDiscount: priceWithDiscount ?? this.priceWithDiscount,
        du: du ?? this.du,
      );

  factory CourseSearchEntity.fromJson(Map<String, dynamic> json) =>
      CourseSearchEntity(
        id: json["id"],
        title: json["title"],
        categoryName: json["category_name"],
        price: json["price"],
        courseLevelId: json["course_level_id"],
        urlPortada: json["url_portada"],
        portada: json["portada"],
        owner: json["owner"],
        priceWithDiscount: json["price_with_discount"],
        du: json["du"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "category_name": categoryName,
        "price": price,
        "course_level_id": courseLevelId,
        "url_portada": urlPortada,
        "portada": portada,
        "owner": owner,
        "price_with_discount": priceWithDiscount,
        "du": du,
      };
}
