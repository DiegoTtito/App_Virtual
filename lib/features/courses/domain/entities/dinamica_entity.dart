import 'dart:convert';

List<DinamicaEntity> dinamicaEntityFromJson(dynamic json) {
  if (json is List) {
    return json.map((x) => DinamicaEntity.fromJson(x)).toList();
  } else {
    return [];
  }
}

String dinamicaEntityToJson(List<DinamicaEntity> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class DinamicaEntity {
  final int id;
  final int gameTypeId;
  final int courseId;
  final dynamic moduleId;
  final dynamic lessonId;
  final String title;
  final int status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String type1;
  final int type2;

  DinamicaEntity({
    required this.id,
    required this.gameTypeId,
    required this.courseId,
    required this.moduleId,
    required this.lessonId,
    required this.title,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.type1,
    required this.type2,
  });

  DinamicaEntity copyWith({
    int? id,
    int? gameTypeId,
    int? courseId,
    dynamic moduleId,
    dynamic lessonId,
    String? title,
    int? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? type1,
    int? type2,
  }) =>
      DinamicaEntity(
        id: id ?? this.id,
        gameTypeId: gameTypeId ?? this.gameTypeId,
        courseId: courseId ?? this.courseId,
        moduleId: moduleId ?? this.moduleId,
        lessonId: lessonId ?? this.lessonId,
        title: title ?? this.title,
        status: status ?? this.status,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        type1: type1 ?? this.type1,
        type2: type2 ?? this.type2,
      );

  factory DinamicaEntity.fromJson(Map<String, dynamic> json) => DinamicaEntity(
        id: json["id"],
        gameTypeId: json["game_type_id"],
        courseId: json["course_id"],
        moduleId: json["module_id"],
        lessonId: json["lesson_id"],
        title: json["title"],
        status: json["status"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        type1: json["type1"],
        type2: json["type2"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "game_type_id": gameTypeId,
        "course_id": courseId,
        "module_id": moduleId,
        "lesson_id": lessonId,
        "title": title,
        "status": status,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "type1": type1,
        "type2": type2,
      };
}
