import 'dart:convert';

List<MessageEntity> messageEntityFromJson(dynamic json) {
  if (json is List) {
    return json.map((x) => MessageEntity.fromJson(x)).toList();
  } else {
    return [];
  }
}

String messageEntityToJson(List<MessageEntity> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class MessageEntity {
  final int id;
  final int transmitterId;
  final int receiverId;
  final String message;
  final DateTime createdAt;

  MessageEntity({
    required this.id,
    required this.transmitterId,
    required this.receiverId,
    required this.message,
    required this.createdAt,
  });

  MessageEntity copyWith({
    int? id,
    int? transmitterId,
    int? receiverId,
    String? message,
    DateTime? createdAt,
  }) =>
      MessageEntity(
        id: id ?? this.id,
        transmitterId: transmitterId ?? this.transmitterId,
        receiverId: receiverId ?? this.receiverId,
        message: message ?? this.message,
        createdAt: createdAt ?? this.createdAt,
      );

  factory MessageEntity.fromJson(Map<String, dynamic> json) => MessageEntity(
        id: json["id"],
        transmitterId: json["transmitter_id"],
        receiverId: json["receiver_id"],
        message: json["message"],
        createdAt: DateTime.parse(json["created_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "transmitter_id": transmitterId,
        "receiver_id": receiverId,
        "message": message,
        "created_at": createdAt.toIso8601String(),
      };
}
