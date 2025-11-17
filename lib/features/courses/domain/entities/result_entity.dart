import 'dart:convert';

ResultEntity resultEntityFromJson(Map<String, dynamic> json) =>
    ResultEntity.fromJson(json);

String resultEntityToJson(ResultEntity data) => json.encode(data.toJson());

class ResultEntity {
  final int rate;
  final String message;
  final int points;
  final int rank;

  ResultEntity({
    required this.rate,
    required this.message,
    required this.points,
    required this.rank,
  });

  ResultEntity copyWith({
    int? rate,
    String? message,
    int? points,
    int? rank,
  }) =>
      ResultEntity(
        rate: rate ?? this.rate,
        message: message ?? this.message,
        points: points ?? this.points,
        rank: rank ?? this.rank,
      );

  factory ResultEntity.fromJson(Map<String, dynamic> json) => ResultEntity(
        rate: json["rate"],
        message: json["message"],
        points: json["points"],
        rank: json["rank"],
      );

  Map<String, dynamic> toJson() => {
        "rate": rate,
        "message": message,
        "points": points,
        "rank": rank,
      };
}
