import 'dart:convert';

DashboardAttributesModel dashboardAttributesModelFromJson(
        Map<String, dynamic> json) =>
    DashboardAttributesModel.fromJson(json);

String dashboardAttributesModelToJson(DashboardAttributesModel data) =>
    json.encode(data.toJson());

class DashboardAttributesModel {
  final double totalPayments;
  final int totalCourses;
  final String accountType;
  final int totalClients;
  final String role;

  DashboardAttributesModel({
    required this.totalPayments,
    required this.totalCourses,
    required this.accountType,
    required this.totalClients,
    required this.role,
  });

  DashboardAttributesModel copyWith({
    double? totalPayments,
    int? totalCourses,
    String? accountType,
    int? totalClients,
    String? role,
  }) =>
      DashboardAttributesModel(
        totalPayments: totalPayments ?? this.totalPayments,
        totalCourses: totalCourses ?? this.totalCourses,
        accountType: accountType ?? this.accountType,
        totalClients: totalClients ?? this.totalClients,
        role: role ?? this.role,
      );

  factory DashboardAttributesModel.fromJson(Map<String, dynamic> json) =>
      DashboardAttributesModel(
        totalPayments: json["totalPayments"]?.toDouble(),
        totalCourses: json["totalCourses"],
        accountType: json["accountType"],
        totalClients: json["totalClients"],
        role: json["role"],
      );

  Map<String, dynamic> toJson() => {
        "totalPayments": totalPayments,
        "totalCourses": totalCourses,
        "accountType": accountType,
        "totalClients": totalClients,
        "role": role,
      };
}
