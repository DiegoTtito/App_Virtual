import 'dart:convert';

List<CourseReleasedEntity> courseReleasedEntityFromJson(dynamic json) {
  if (json is List) {
    return json.map((x) => CourseReleasedEntity.fromJson(x)).toList();
  } else {
    return [];
  }
}

String courseReleasedEntityToJson(List<CourseReleasedEntity> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class CourseReleasedEntity {
  final int id;
  final int userId;
  final int idCategories;
  final String title;
  final String slug;
  final dynamic area;
  final String description;
  final String currency;
  final double price;
  final dynamic rankingByUser;
  final int status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String portada;
  final String urlPortada;
  final String courseAbout;
  final String willLearn;
  final String prevKnowledge;
  final String courseFor;
  final int courseTime;
  final int courseLevelId;
  final int months;
  final String pathUrl;
  final double priceBase;
  final bool certificate;
  final String categoryName;
  final String name;
  final String lastName;
  final bool owner;
  final double priceWithDiscount;
  final int du;

  CourseReleasedEntity({
    required this.id,
    required this.userId,
    required this.idCategories,
    required this.title,
    required this.slug,
    required this.area,
    required this.description,
    required this.currency,
    required this.price,
    required this.rankingByUser,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.portada,
    required this.urlPortada,
    required this.courseAbout,
    required this.willLearn,
    required this.prevKnowledge,
    required this.courseFor,
    required this.courseTime,
    required this.courseLevelId,
    required this.months,
    required this.pathUrl,
    required this.priceBase,
    required this.certificate,
    required this.categoryName,
    required this.name,
    required this.lastName,
    required this.owner,
    required this.priceWithDiscount,
    required this.du,
  });

  CourseReleasedEntity copyWith({
    int? id,
    int? userId,
    int? idCategories,
    String? title,
    String? slug,
    dynamic area,
    String? description,
    String? currency,
    double? price,
    dynamic rankingByUser,
    int? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? portada,
    String? urlPortada,
    String? courseAbout,
    String? willLearn,
    String? prevKnowledge,
    String? courseFor,
    int? courseTime,
    int? courseLevelId,
    int? months,
    String? pathUrl,
    double? priceBase,
    bool? certificate,
    String? categoryName,
    String? name,
    String? lastName,
    bool? owner,
    double? priceWithDiscount,
    int? du,
  }) =>
      CourseReleasedEntity(
        id: id ?? this.id,
        userId: userId ?? this.userId,
        idCategories: idCategories ?? this.idCategories,
        title: title ?? this.title,
        slug: slug ?? this.slug,
        area: area ?? this.area,
        description: description ?? this.description,
        currency: currency ?? this.currency,
        price: price ?? this.price,
        rankingByUser: rankingByUser ?? this.rankingByUser,
        status: status ?? this.status,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        portada: portada ?? this.portada,
        urlPortada: urlPortada ?? this.urlPortada,
        courseAbout: courseAbout ?? this.courseAbout,
        willLearn: willLearn ?? this.willLearn,
        prevKnowledge: prevKnowledge ?? this.prevKnowledge,
        courseFor: courseFor ?? this.courseFor,
        courseTime: courseTime ?? this.courseTime,
        courseLevelId: courseLevelId ?? this.courseLevelId,
        months: months ?? this.months,
        pathUrl: pathUrl ?? this.pathUrl,
        priceBase: priceBase ?? this.priceBase,
        certificate: certificate ?? this.certificate,
        categoryName: categoryName ?? this.categoryName,
        name: name ?? this.name,
        lastName: lastName ?? this.lastName,
        owner: owner ?? this.owner,
        priceWithDiscount: priceWithDiscount ?? this.priceWithDiscount,
        du: du ?? this.du,
      );

  factory CourseReleasedEntity.fromJson(Map<String, dynamic> json) {
    return CourseReleasedEntity(
      id: json["id"],
      userId: json["user_id"],
      idCategories: json["id_categories"],
      title: json["title"],
      slug: json["slug"],
      area: json["area"] ?? "-",
      description: json["description"],
      currency: json["currency"],
      price: json["price"].toDouble(),
      rankingByUser: json["ranking_by_user"] ?? "-",
      status: json["status"],
      createdAt: DateTime.parse(json["created_at"]),
      updatedAt: DateTime.parse(json["updated_at"]),
      portada: json["portada"],
      urlPortada: json["url_portada"],
      courseAbout: json["course_about"],
      willLearn: json["will_learn"],
      prevKnowledge: json["prev_knowledge"],
      courseFor: json["course_for"],
      courseTime: json["course_time"],
      courseLevelId: json["course_level_id"],
      months: int.parse(json["months"]),
      pathUrl: json["path_url"] ?? "a",
      //priceBase: json["price_base"].toDouble(),
      //priceBase: json["price_base"],      
      priceBase: double.parse(json["price_base"].toString()),
      certificate: json["certificate"],
      categoryName: json["category_name"],
      name: json["name"],
      lastName: json["last_name"],
      owner: json["owner"],
      priceWithDiscount: double.parse(json["price_with_discount"].toString()),
      du: json["du"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "id_categories": idCategories,
        "title": title,
        "slug": slug,
        "area": area,
        "description": description,
        "currency": currency,
        "price": price,
        "ranking_by_user": rankingByUser,
        "status": status,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "portada": portada,
        "url_portada": urlPortada,
        "course_about": courseAbout,
        "will_learn": willLearn,
        "prev_knowledge": prevKnowledge,
        "course_for": courseFor,
        "course_time": courseTime,
        "course_level_id": courseLevelId,
        "months": months,
        "path_url": pathUrl,
        "price_base": priceBase,
        "certificate": certificate,
        "category_name": categoryName,
        "name": name,
        "last_name": lastName,
        "owner": owner,
        "price_with_discount": priceWithDiscount,
        "du": du,
      };
}
