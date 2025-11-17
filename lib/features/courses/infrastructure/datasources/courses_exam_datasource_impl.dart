import 'dart:convert';

import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/courses/domain/domain.dart';
import 'package:app_vcr/features/courses/domain/entities/exam_entity.dart';
import 'package:app_vcr/features/courses/domain/entities/result_entity.dart';
import 'package:app_vcr/features/courses/presentation/providers/exams/exam_provider.dart';
import 'package:dio/dio.dart';

class CoursesExamDatasourceImpl extends CoursesExamDatasource {
  final dio = Dio(BaseOptions(baseUrl: Environment.apiRest));

  @override
  Future<CourseExamEntity> getExamListCourse(
      String token, String idCourse) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      final response = await dio.get("/course/exam/list?id=$idCourse");
      print(response);

      CourseExamEntity courseExam = CourseExamEntity.fromJson(response.data);

      print(courseExam.examsClass);

      return courseExam;
    } catch (e) {
      throw handleError(e);
    }
  }

  @override
  Future<String> getExamDaily(String token) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      final response = await dio.get("/course/exam/daily");
      String rsp = response.data["message"];
      return rsp;
    } catch (e) {
      throw handleError(e);
    }
  }

  @override
  Future<ExamEntity> postExamCourse(String token, String examId) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      final response =
          await dio.post("/course/exam", data: {"exam_id": examId});
          
      ExamEntity exam = ExamEntity.fromJson(response.data);

      return exam;
    } catch (e) {
      throw handleError(e);
    }
  }

  @override
  Future<ResultEntity> answers(String token, String idExam, String courseId,
      List answers, int secondsUsed) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      List<Map<String, dynamic>> formattedAnswers =
          formatAnswersForBackend(answers);

      Map<String, dynamic> data = {
        "id_exam": idExam,
        "course_id": courseId,
        "answers": formattedAnswers,
        "seconds_used": secondsUsed,
      };
      String jsonData = jsonEncode(data);

      final response = await dio.post("/course/exam/answers", data: jsonData);

      ResultEntity result = ResultEntity.fromJson(response.data);
      return result;
    } catch (e) {
      throw handleError(e);
    }
  }

  List<Map<String, dynamic>> formatAnswersForBackend(
      List<dynamic> answersList) {
    return answersList.map((answer) {
      if (answer is SingleSelectedOption) {
        return {"option": answer.selectedOptionIndex};
      } else if (answer is MultiSelectedOption) {
        return {"option": answer.selectedOptionIndexes};
      } else {
        return {"option": 0}; // Caso por defecto, ajusta según necesidad
      }
    }).toList();
  }
}
