import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/purchased/domain/domain.dart';
import 'package:app_vcr/features/shared/infrastructure/models/models.dart';
import 'package:dio/dio.dart';

class PurchasedDatasourceImpl extends PurchasedDatasource {
  final dio = Dio(BaseOptions(baseUrl: Environment.apiRest));

  @override
  Future<double> getTimeClassPurchased(
      String token, String courseId, String classId) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      final response = await dio
          .get("/purchased/get-time?courseId=$courseId&classId=$classId");
      String time = response.data["time"];
      double timeDouble = double.parse(time);
      return timeDouble;
    } catch (e) {
      throw handleError(e);
    }
  }

  @override
  Future<ClassSeenEntity> saveClassSeenPurchased(
    String token,
    String courseId,
    String classId,
    double displayTime,
  ) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      String time = displayTime.toString();

      final response = await dio.patch(
        "/purchased/save-class-seen?course_id=$courseId&display_time=$time&class_id=$classId",
      );
      final saveResponse = responseOkFromJson(response.data);
      ClassSeenEntity classSeen = ClassSeenEntity.fromJson(saveResponse.data);
      return classSeen;
    } catch (e) {
      throw handleError(e);
    }
  }
}
