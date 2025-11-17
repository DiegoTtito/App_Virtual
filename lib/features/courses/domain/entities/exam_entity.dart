class ExamEntity {
  final int id;
  final int producerId;
  final int? courseId;
  final int? moduleId;
  final int? lessonId;
  final String title;
  final int time;
  final int status;
  final String createdAt;
  final String updatedAt;
  final int maxScore;
  final int minPassingScore;
  final List<Question> questions;

  ExamEntity({
    required this.id,
    required this.producerId,
    this.courseId,
    this.moduleId,
    this.lessonId,
    required this.title,
    required this.time,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.maxScore,
    required this.minPassingScore,
    required this.questions,
  });

  factory ExamEntity.fromJson(Map<String, dynamic> json) {
    return ExamEntity(
      id: json['data']['exam']['id'],
      producerId: json['data']['exam']['productor_id'],
      courseId: json['data']['exam']['course_id'],
      moduleId: json['data']['exam']['module_id'],
      lessonId: json['data']['exam']['lesson_id'],
      title: json['data']['exam']['title'],
      time: json['data']['exam']['time'],
      status: json['data']['exam']['status'],
      createdAt: json['data']['exam']['created_at'],
      updatedAt: json['data']['exam']['updated_at'],
      maxScore: json['data']['exam']['max_score'],
      minPassingScore: json['data']['exam']['min_passing_score'],
      questions: List<Question>.from(
        json['data']['questions'].map((x) => Question.fromJson(x)),
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "productor_id": producerId,
      "course_id": courseId,
      "module_id": moduleId,
      "lesson_id": lessonId,
      "title": title,
      "time": time,
      "status": status,
      "created_at": createdAt,
      "updated_at": updatedAt,
      "max_score": maxScore,
      "min_passing_score": minPassingScore,
      "questions": List<dynamic>.from(questions.map((x) => x.toJson())),
    };
  }
}

class Question {
  final int id;
  final int examId;
  final String title;
  final int points;
  final String type;
  final String createdAt;
  final String updatedAt;
  final List<String> options;
  final String correct;
  final int questionTypeId;

  Question({
    required this.id,
    required this.examId,
    required this.title,
    required this.points,
    required this.type,
    required this.createdAt,
    required this.updatedAt,
    required this.options,
    required this.correct,
    required this.questionTypeId,
  });

  factory Question.fromJson(Map<String, dynamic> json) => Question(
        id: json["id"],
        examId: json["exam_id"],
        title: json["title"],
        points: json["points"],
        type: json["type"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        options: List<String>.from(json["options"].map((x) => x)),
        correct: json["correct"],
        questionTypeId: json["question_type_id"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "exam_id": examId,
        "title": title,
        "points": points,
        "type": type,
        "created_at": createdAt,
        "updated_at": updatedAt,
        "options": List<dynamic>.from(options.map((x) => x)),
        "correct": correct,
        "question_type_id": questionTypeId,
      };
}
