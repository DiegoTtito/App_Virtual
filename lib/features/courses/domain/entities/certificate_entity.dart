import 'dart:convert';

CertificateEntity certificateEntityFromJson(Map<String, dynamic> json) =>
    CertificateEntity.fromJson(json);

String certificateEntityToJson(CertificateEntity data) =>
    json.encode(data.toJson());

class CertificateEntity {
  final Certificate certificate;
  final bool isPaid;

  CertificateEntity({
    required this.certificate,
    required this.isPaid,
  });

  CertificateEntity copyWith({
    Certificate? certificate,
    bool? isPaid,
  }) =>
      CertificateEntity(
        certificate: certificate ?? this.certificate,
        isPaid: isPaid ?? this.isPaid,
      );

  factory CertificateEntity.fromJson(Map<String, dynamic> json) =>
      CertificateEntity(
        certificate: Certificate.fromJson(json["Certificate"]),
        isPaid: json["is_paid"],
      );

  Map<String, dynamic> toJson() => {
        "Certificate": certificate.toJson(),
        "is_paid": isPaid,
      };
}

class Certificate {
  final int id;
  final String classesStatus;
  final int userId;
  final int courseId;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String lastClassReprod;
  final int completedCourse;
  final dynamic completedDate;
  final String displayTime;
  final dynamic certificateUrl;
  final int certificateDelivered;
  final int certificateSeen;
  final String certificatePath;

  Certificate({
    required this.id,
    required this.classesStatus,
    required this.userId,
    required this.courseId,
    required this.createdAt,
    required this.updatedAt,
    required this.lastClassReprod,
    required this.completedCourse,
    required this.completedDate,
    required this.displayTime,
    required this.certificateUrl,
    required this.certificateDelivered,
    required this.certificateSeen,
    required this.certificatePath,
  });

  Certificate copyWith({
    int? id,
    String? classesStatus,
    int? userId,
    int? courseId,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? lastClassReprod,
    int? completedCourse,
    dynamic completedDate,
    String? displayTime,
    dynamic certificateUrl,
    int? certificateDelivered,
    int? certificateSeen,
    String? certificatePath,
  }) =>
      Certificate(
        id: id ?? this.id,
        classesStatus: classesStatus ?? this.classesStatus,
        userId: userId ?? this.userId,
        courseId: courseId ?? this.courseId,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        lastClassReprod: lastClassReprod ?? this.lastClassReprod,
        completedCourse: completedCourse ?? this.completedCourse,
        completedDate: completedDate ?? this.completedDate,
        displayTime: displayTime ?? this.displayTime,
        certificateUrl: certificateUrl ?? this.certificateUrl,
        certificateDelivered: certificateDelivered ?? this.certificateDelivered,
        certificateSeen: certificateSeen ?? this.certificateSeen,
        certificatePath: certificatePath ?? this.certificatePath,
      );

  factory Certificate.fromJson(Map<String, dynamic> json) => Certificate(
        id: json["id"],
        classesStatus: json["classes_status"],
        userId: json["user_id"],
        courseId: json["course_id"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        lastClassReprod: json["last_class_reprod"],
        completedCourse: json["completed_course"],
        completedDate: json["completed_date"],
        displayTime: json["display_time"],
        certificateUrl: json["certificate_url"],
        certificateDelivered: json["certificate_delivered"],
        certificateSeen: json["certificate_seen"],
        certificatePath: json["certificate_path"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "classes_status": classesStatus,
        "user_id": userId,
        "course_id": courseId,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "last_class_reprod": lastClassReprod,
        "completed_course": completedCourse,
        "completed_date": completedDate,
        "display_time": displayTime,
        "certificate_url": certificateUrl,
        "certificate_delivered": certificateDelivered,
        "certificate_seen": certificateSeen,
        "certificate_path": certificatePath,
      };
}
