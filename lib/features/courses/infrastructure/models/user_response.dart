import 'dart:convert';

UserResponse userResponseFromJson(Map<String, dynamic> json) =>
    UserResponse.fromJson(json);

String userResponseToJson(UserResponse data) => json.encode(data.toJson());

class UserResponse {
  final int status;
  final String message;
  final dynamic data;

  UserResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  UserResponse copyWith({
    int? status,
    String? message,
    dynamic data,
  }) =>
      UserResponse(
        status: status ?? this.status,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory UserResponse.fromJson(Map<String, dynamic> json) => UserResponse(
        status: json["status"],
        message: json["message"],
        data: json["data"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "data": data,
      };
}
