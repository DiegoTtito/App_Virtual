import 'package:app_vcr/features/courses/domain/domain.dart';
import 'package:app_vcr/features/courses/domain/entities/exam_entity.dart';
import 'package:app_vcr/features/courses/domain/entities/result_entity.dart';
import 'package:app_vcr/features/courses/infrastructure/infrastructure.dart';

class CoursesExamRepositoryImpl extends CoursesExamRepository {
  final CoursesExamDatasource datasource;

  CoursesExamRepositoryImpl({CoursesExamDatasource? datasource})
      : datasource = datasource ?? CoursesExamDatasourceImpl();

  @override
  Future<CourseExamEntity> getExamListCourse(String token, String idCourse) {
    return datasource.getExamListCourse(token, idCourse);
  }

  @override
  Future<String> getExamDaily(String token) {
    return datasource.getExamDaily(token);
  }

  @override
  Future<ExamEntity> postExamCourse(String token, String examId) {
    return datasource.postExamCourse(token, examId);
  }

  @override
  Future<ResultEntity> answers(String token, String idExam, String courseId,
      List answers, int secondsUsed) {
    return datasource.answers(token, idExam, courseId, answers, secondsUsed);
  }
}
