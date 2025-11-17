import 'package:app_vcr/features/courses/domain/domain.dart';
import 'package:app_vcr/features/courses/domain/entities/exam_entity.dart';
import 'package:app_vcr/features/courses/domain/entities/result_entity.dart';

abstract class CoursesExamDatasource {
  Future<CourseExamEntity> getExamListCourse(String token, String idCourse);
  Future<String> getExamDaily(String token);
  Future<ExamEntity> postExamCourse(String token, String examId);
  Future<ResultEntity> answers(String token, String idExam, String courseId,
      List<dynamic> answers, int secondsUsed);
}
