import 'dart:convert';

NotificationEntity notificationEntityFromJson(Map<String, dynamic> json) =>
    NotificationEntity.fromJson(json);

List<NotificationEntity> notificationsEntityFromJson(dynamic json) {
  if (json is List) {
    return json.map((x) => NotificationEntity.fromJson(x)).toList();
  } else {
    return [];
  }
}

String notificationEntityToJson(NotificationEntity data) => json.encode(data.toJson());



class NotificationEntity {
  final int? id;
  final String photo;
  final String title;
  final String body;
  final int? type;
  final DateTime time;

  NotificationEntity({
    this.id,
    required this.photo,
    required this.title,
    required this.body,
    this.type,
    required this.time,
  });

  NotificationEntity copyWith({
    int? id,
    String? photo,
    String? title,
    String? body,
    int? type,
  }) =>
      NotificationEntity(
        id: id ?? this.id,
        photo: photo ?? this.photo,
        title: title ?? this.title,
        body: body ?? this.body,
        type: type ?? this.type,
        time: time ?? this.time,
      );

  factory NotificationEntity.fromJson(Map<String, dynamic> json) => NotificationEntity(
        id: json["id"],
        photo: json["photo"],
        title: json["title"],
        body: json["body"],
        type: json["type"],
        time: DateTime.parse(json["created_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "photo": photo,
        "title": title,
        "body": body,
        "type": type,
      };



}
