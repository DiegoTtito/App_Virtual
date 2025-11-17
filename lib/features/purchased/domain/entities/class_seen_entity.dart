import 'dart:convert';

ClassSeenEntity classSeenEntityFromJson(Map<String, dynamic> json) =>
    ClassSeenEntity.fromJson(json);

String classSeenEntityToJson(ClassSeenEntity data) =>
    json.encode(data.toJson());

class ClassSeenEntity {
  final int id;
  final Map<String, ClassesStatus> classesStatus;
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

  ClassSeenEntity({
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
  });

  ClassSeenEntity copyWith({
    int? id,
    Map<String, ClassesStatus>? classesStatus,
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
  }) =>
      ClassSeenEntity(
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
      );

  factory ClassSeenEntity.fromJson(Map<String, dynamic> json) =>
      ClassSeenEntity(
        id: json["id"],
        classesStatus: Map.from(json["classes_status"]).map((k, v) =>
            MapEntry<String, ClassesStatus>(k, ClassesStatus.fromJson(v))),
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
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "classes_status": Map.from(classesStatus)
            .map((k, v) => MapEntry<String, dynamic>(k, v.toJson())),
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
      };
}

class ClassesStatus {
  final String? time;

  ClassesStatus({
    required this.time,
  });

  ClassesStatus copyWith({
    String? time,
  }) =>
      ClassesStatus(
        time: time ?? this.time,
      );

  factory ClassesStatus.fromJson(Map<String, dynamic> json) => ClassesStatus(
        time: json["time"],
      );

  Map<String, dynamic> toJson() => {
        "time": time,
      };
}
