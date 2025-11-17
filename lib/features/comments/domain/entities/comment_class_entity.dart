import 'dart:convert';

List<CommentClassEntity> commentClassEntityFromJson(dynamic json) {
  if (json is List) {
    return json.map((x) => CommentClassEntity.fromJson(x)).toList();
  } else {
    return [];
  }
}

String commentClassEntityToJson(List<CommentClassEntity> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class CommentClassEntity {
  final String comments;
  final String username;
  final String fecha;
  final String userPhoto;
  final DateTime createdAt;

  CommentClassEntity({
    required this.comments,
    required this.username,
    required this.fecha,
    required this.userPhoto,
    required this.createdAt,
  });

  CommentClassEntity copyWith({
    String? comments,
    String? username,
    String? fecha,
    String? userPhoto,
    DateTime? createdAt,
  }) =>
      CommentClassEntity(
        comments: comments ?? this.comments,
        username: username ?? this.username,
        fecha: fecha ?? this.fecha,
        userPhoto: userPhoto ?? this.userPhoto,
        createdAt: createdAt ?? this.createdAt,
      );

  factory CommentClassEntity.fromJson(Map<String, dynamic> json) =>
      CommentClassEntity(
        comments: json["comments"],
        username: json["username"],
        fecha: json["fecha"],
        userPhoto: json["user_photo"],
        createdAt: DateTime.parse(json["created_at"]),
      );

  Map<String, dynamic> toJson() => {
        "comments": comments,
        "username": username,
        "fecha": fecha,
        "user_photo": userPhoto,
        "created_at": createdAt.toIso8601String(),
      };
}
