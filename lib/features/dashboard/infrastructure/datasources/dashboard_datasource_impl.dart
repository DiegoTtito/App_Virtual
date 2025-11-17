import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/dashboard/domain/domain.dart';
import 'package:app_vcr/features/dashboard/infrastructure/models/dashboard_attributes_model.dart';
import 'package:app_vcr/features/shared/infrastructure/models/models.dart';
import 'package:dio/dio.dart';

class DashboardDatasourceImpl extends DashboardDatasource {
  final dio = Dio(BaseOptions(baseUrl: Environment.apiRest));

  @override
  Future<DashboardAttributesModel> getAttributes(String token) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      final response = await dio.get("/dashboard/getattributes");
      final responseAttributes = responseOkFromJson(response.data);
      final attributes =
          DashboardAttributesModel.fromJson(responseAttributes.data);
      return attributes;
    } catch (e) {
      throw handleError(e);
    }
  }
}
