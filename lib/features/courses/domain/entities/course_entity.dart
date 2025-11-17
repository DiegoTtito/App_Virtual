import 'dart:convert';

CourseEntity courseEntityFromJson(Map<String, dynamic> json) =>
    CourseEntity.fromJson(json);

String courseEntityToJson(CourseEntity data) => json.encode(data.toJson());

class CourseEntity {
  final int id;
  final int userId;
  final int idCategories;
  final String title;
  final String description;
  final int price;
  final DateTime createdAt;
  final String urlPortada;
  final String pathUrl;
  final String courseAbout;
  final String willLearn;
  final String prevKnowledge;
  final String courseFor;
  final int courseLevelId;
  final bool owner;
  final double priceWithDiscount;

  CourseEntity({
    required this.id,
    required this.userId,
    required this.idCategories,
    required this.title,
    required this.description,
    required this.price,
    required this.createdAt,
    required this.urlPortada,
    required this.pathUrl,
    required this.courseAbout,
    required this.willLearn,
    required this.prevKnowledge,
    required this.courseFor,
    required this.courseLevelId,
    required this.owner,
    required this.priceWithDiscount,
  });

  CourseEntity copyWith({
    int? id,
    int? userId,
    int? idCategories,
    String? title,
    String? description,
    int? price,
    DateTime? createdAt,
    String? urlPortada,
    String? pathUrl,
    String? courseAbout,
    String? willLearn,
    String? prevKnowledge,
    String? courseFor,
    int? courseLevelId,
    bool? owner,
    double? priceWithDiscount,
  }) =>
      CourseEntity(
        id: id ?? this.id,
        userId: userId ?? this.userId,
        idCategories: idCategories ?? this.idCategories,
        title: title ?? this.title,
        description: description ?? this.description,
        price: price ?? this.price,
        createdAt: createdAt ?? this.createdAt,
        urlPortada: urlPortada ?? this.urlPortada,
        pathUrl: pathUrl ?? this.pathUrl,
        courseAbout: courseAbout ?? this.courseAbout,
        willLearn: willLearn ?? this.willLearn,
        prevKnowledge: prevKnowledge ?? this.prevKnowledge,
        courseFor: courseFor ?? this.courseFor,
        courseLevelId: courseLevelId ?? this.courseLevelId,
        owner: owner ?? this.owner,
        priceWithDiscount: priceWithDiscount ?? this.priceWithDiscount,
      );

  factory CourseEntity.fromJson(Map<String, dynamic> json) => CourseEntity(
        id: json["id"],
        userId: json["user_id"],
        idCategories: json["id_categories"],
        title: json["title"],
        description: json["description"],
        price: json["price"],
        createdAt: DateTime.parse(json["created_at"]),
        urlPortada: json["url_portada"],
        pathUrl: json["path_url"],
        courseAbout: json["course_about"],
        willLearn: json["will_learn"],
        prevKnowledge: json["prev_knowledge"],
        courseFor: json["course_for"],
        courseLevelId: json["course_level_id"],
        owner: json["owner"],
        priceWithDiscount: (json["price_with_discount"] as num).toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "id_categories": idCategories,
        "title": title,
        "description": description,
        "price": price,
        "created_at": createdAt.toIso8601String(),
        "url_portada": urlPortada,
        "path_url": pathUrl,
        "course_about": courseAbout,
        "will_learn": willLearn,
        "prev_knowledge": prevKnowledge,
        "course_for": courseFor,
        "course_level_id": courseLevelId,
        "owner": owner,
        "price_with_discount": priceWithDiscount,
      };
}
