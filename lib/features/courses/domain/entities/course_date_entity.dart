import 'dart:convert';

CourseDateEntity courseDateEntityFromJson(Map<String, dynamic> json) =>
    CourseDateEntity.fromJson(json);

String courseDateEntityToJson(CourseDateEntity data) =>
    json.encode(data.toJson());

class CourseDateEntity {
  final DateTime fechaInicio;
  final int daysUntil;
  final DateTime fechaVencimiento;

  CourseDateEntity({
    required this.fechaInicio,
    required this.daysUntil,
    required this.fechaVencimiento,
  });

  CourseDateEntity copyWith({
    DateTime? fechaInicio,
    int? daysUntil,
    DateTime? fechaVencimiento,
  }) =>
      CourseDateEntity(
        fechaInicio: fechaInicio ?? this.fechaInicio,
        daysUntil: daysUntil ?? this.daysUntil,
        fechaVencimiento: fechaVencimiento ?? this.fechaVencimiento,
      );

  factory CourseDateEntity.fromJson(Map<String, dynamic> json) =>
      CourseDateEntity(
        fechaInicio: DateTime.parse(json["fechaInicio"]),
        daysUntil: json["daysUntil"],
        fechaVencimiento: DateTime.parse(json["fechaVencimiento"]),
      );

  Map<String, dynamic> toJson() => {
        "fechaInicio":
            "${fechaInicio.year.toString().padLeft(4, '0')}-${fechaInicio.month.toString().padLeft(2, '0')}-${fechaInicio.day.toString().padLeft(2, '0')}",
        "daysUntil": daysUntil,
        "fechaVencimiento":
            "${fechaVencimiento.year.toString().padLeft(4, '0')}-${fechaVencimiento.month.toString().padLeft(2, '0')}-${fechaVencimiento.day.toString().padLeft(2, '0')}",
      };
}
