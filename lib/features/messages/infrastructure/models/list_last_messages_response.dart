import 'dart:convert';

List<LastMessagesResponse> listLastMessagesResponseFromJson(
    dynamic json) {
  if (json is List) {
    return json.map((x) => LastMessagesResponse.fromJson(x)).toList();
  } else {
    return [];
  }
}

String listLastMessagesResponseToJson(
        List<LastMessagesResponse> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class LastMessagesResponse {
  final int transmitterId;
  final String  fullname;
  final String email;
  final String message;
  final DateTime createdAt;

  LastMessagesResponse({
    required this.transmitterId,
    required this.fullname,
    required this.email,
    required this.message,
    required this.createdAt,
  });

  LastMessagesResponse copyWith({
    int? transmitterId,
    String? fullname,
    String? email,
    String? message,
    DateTime? createdAt,
  }) =>
      LastMessagesResponse(
        transmitterId: transmitterId ?? this.transmitterId,
        fullname: fullname ?? this.fullname,
        email: email ?? this.email,
        message: message ?? this.message,
        createdAt: createdAt ?? this.createdAt,
      );

  factory LastMessagesResponse.fromJson(Map<String, dynamic> json) =>
      LastMessagesResponse(
        transmitterId: json["transmitter_id"],
        fullname: json["fullname"],
        email: json["email"],
        message: json["message"],
        createdAt: DateTime.parse(json["created_at"]),
      );

  Map<String, dynamic> toJson() => {
        "transmitter_id": transmitterId,
        "fullname": fullname,
        "email": email,
        "message": message,
        "created_at": createdAt,
      };
}
