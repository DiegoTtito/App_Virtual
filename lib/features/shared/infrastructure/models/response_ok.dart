import 'dart:convert';

ResponseOk responseOkFromJson(Map<String, dynamic> json) =>
    ResponseOk.fromJson(json);

String responseOkToJson(ResponseOk data) => json.encode(data.toJson());

class ResponseOk {
  final int status;
  final String? message;
  final dynamic data;

  ResponseOk({
    required this.status,
    this.message,
    required this.data,
  });

  ResponseOk copyWith({
    int? status,
    String? message,
    dynamic data,
  }) =>
      ResponseOk(
        status: status ?? this.status,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory ResponseOk.fromJson(Map<String, dynamic> json) => ResponseOk(
        status: json["status"],
        //message: json["message"],
        data: json["data"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "data": data,
      };
}
