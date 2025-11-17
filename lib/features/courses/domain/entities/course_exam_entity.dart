import 'dart:convert';

CourseExamEntity courseExamEntityFromJson(Map<String, dynamic> json) =>
    CourseExamEntity.fromJson(json);

String courseExamEntityToJson(CourseExamEntity data) =>
    json.encode(data.toJson());

class CourseExamEntity {
  final List<Exams> examsClass;
  final List<Exams> examsModule;
  final ExamCourse examCourse;
  final int counterClass;
  final int counterModule;
  final int counterCourse;
  final int examProgress;

  CourseExamEntity({
    required this.examsClass,
    required this.examsModule,
    required this.examCourse,
    required this.counterClass,
    required this.counterModule,
    required this.counterCourse,
    required this.examProgress,
  });

  CourseExamEntity copyWith({
    List<Exams>? examsClass,
    List<Exams>? examsModule,
    ExamCourse? examCourse,
    int? counterClass,
    int? counterModule,
    int? counterCourse,
    int? examProgress,
  }) =>
      CourseExamEntity(
        examsClass: examsClass ?? this.examsClass,
        examsModule: examsModule ?? this.examsModule,
        examCourse: examCourse ?? this.examCourse,
        counterClass: counterClass ?? this.counterClass,
        counterModule: counterModule ?? this.counterModule,
        counterCourse: counterCourse ?? this.counterCourse,
        examProgress: examProgress ?? this.examProgress,
      );

  factory CourseExamEntity.fromJson(Map<String, dynamic> json) =>
      CourseExamEntity(
        examsClass:
            List<Exams>.from(json["exams_class"].map((x) => Exams.fromJson(x))),
        examsModule: List<Exams>.from(
            json["exams_module"].map((x) => Exams.fromJson(x))),
        examCourse: ExamCourse.fromJson(json["exam_course"]),
        counterClass: json["counter_class"],
        counterModule: json["counter_module"],
        counterCourse: json["counter_course"],
        examProgress: json["exam_progress"],
      );

  Map<String, dynamic> toJson() => {
        "exams_class": List<dynamic>.from(examsClass.map((x) => x.toJson())),
        "exams_module": List<dynamic>.from(examsModule.map((x) => x.toJson())),
        "exam_course": examCourse.toJson(),
        "counter_class": counterClass,
        "counter_module": counterModule,
        "counter_course": counterCourse,
        "exam_progress": examProgress,
      };
}

class ExamCourse {
  final int courseId;
  final String title;
  final String slug;
  final bool exist;
  final bool? approved;
  final int? examId;
  

  ExamCourse({
    this.examId,
    required this.courseId,
    required this.title,
    required this.slug,
    required this.exist,
    required this.approved,
  });

  ExamCourse copyWith({
    int? courseId,
    String? title,
    String? slug,
    bool? exist,
    bool? approved,
    int? examId,
  }) =>
      ExamCourse(
        courseId: courseId ?? this.courseId,
        title: title ?? this.title,
        slug: slug ?? this.slug,
        exist: exist ?? this.exist,
        approved: approved ?? this.approved,
        examId: examId ?? this.examId,
      );

  factory ExamCourse.fromJson(Map<String, dynamic> json) => ExamCourse(
        courseId: json["course_id"],
        title: json["title"],
        slug: json["slug"],
        exist: json["exist"],
        approved: json["approved"] == "Approved" ? true : false,
        examId: json["exam_id"] != null ? json["exam_id"] as int : null,
      );

  Map<String, dynamic> toJson() => {
        "course_id": courseId,
        "title": title,
        "slug": slug,
        "exist": exist,
        "approved": approved,
      };

  Exams toExamType() => Exams(
      slug: slug,
      exist: exist,
      approved: approved != null ? true : false,
      name: title,
      classId: null,
      examId: examId,
      moduleId: null
  );
}

class Exams {
  final int? classId;
  final String name;
  final String slug;
  final bool exist;
  final bool approved;
  final int? moduleId;
  final int? examId;

  Exams({
    this.classId,
    required this.name,
    required this.slug,
    required this.exist,
    required this.approved,
    this.moduleId,
    this.examId,
  });

  Exams copyWith({
    int? classId,
    String? name,
    String? slug,
    bool? exist,
    bool? approved,
    int? moduleId,
    int? examId,
  }) =>
      Exams(
        classId: classId ?? this.classId,
        name: name ?? this.name,
        slug: slug ?? this.slug,
        exist: exist ?? this.exist,
        approved: approved ?? this.approved,
        moduleId: moduleId ?? this.moduleId,
        examId: examId ?? this.examId,
      );

  factory Exams.fromJson(Map<String, dynamic> json) => Exams(
        classId: json["class_id"],
        name: json["name"],
        slug: json["slug"],
        exist: json["exist"],
        approved: json["approved"] == "Approved" ? true : false,
        moduleId: json["module_id"],
        examId: json["exam_id"] != null ? json["exam_id"] as int : null,
      );

  Map<String, dynamic> toJson() => {
        "class_id": classId,
        "name": name,
        "slug": slug,
        "exist": exist,
        "approved": approved,
        "module_id": moduleId,
        "exam_id": examId,
      };
}
