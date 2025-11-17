import 'dart:convert';

CoursePurchasedEntity coursePurchasedEntityFromJson(
        Map<String, dynamic> json) =>
    CoursePurchasedEntity.fromJson(json);

String coursePurchasedEntityToJson(CoursePurchasedEntity data) =>
    json.encode(data.toJson());

class CoursePurchasedEntity {
  final int id;
  final String title;
  final String urlPortada;
  final String name;
  final String lastName;
  final String photo;
  final dynamic rankingByUser;

  CoursePurchasedEntity({
    required this.id,
    required this.title,
    required this.urlPortada,
    required this.name,
    required this.lastName,
    required this.photo,
    required this.rankingByUser,
  });

  CoursePurchasedEntity copyWith({
    int? id,
    String? title,
    String? urlPortada,
    String? name,
    String? lastName,
    String? photo,
    dynamic rankingByUser,
  }) =>
      CoursePurchasedEntity(
        id: id ?? this.id,
        title: title ?? this.title,
        urlPortada: urlPortada ?? this.urlPortada,
        name: name ?? this.name,
        lastName: lastName ?? this.lastName,
        photo: photo ?? this.photo,
        rankingByUser: rankingByUser ?? this.rankingByUser,
      );

  factory CoursePurchasedEntity.fromJson(Map<String, dynamic> json) =>
      CoursePurchasedEntity(
        id: json["id"],
        title: json["title"],
        urlPortada: json["url_portada"],
        name: json["name"],
        lastName: json["last_name"],
        photo: json["photo"],
        rankingByUser: json["ranking_by_user"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "url_portada": urlPortada,
        "name": name,
        "last_name": lastName,
        "photo": photo,
        "ranking_by_user": rankingByUser,
      };
}
