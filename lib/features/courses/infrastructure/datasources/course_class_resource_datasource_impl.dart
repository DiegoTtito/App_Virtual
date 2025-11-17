import 'package:app_vcr/config/constants/env.dart';
import 'package:app_vcr/features/courses/domain/datasources/course_class_resource_datasource.dart';
import 'package:app_vcr/features/courses/domain/entities/resource_entity.dart';
import 'package:dio/dio.dart';

class CourseClassResourceDatasourceImpl extends CourseClassResourceDatasource {
  final dio = Dio(BaseOptions(baseUrl: Environment.apiRest));
  @override
  Future<List<ResourceEntity>> getCourseClassResources(
      String token, String className) async {
    dio.options.headers["Authorization"] = "Bearer $token";

    final response = await dio
        .get('/class-resource/show-resources?name=$className');

    if (response.statusCode == 200) {
      List jsonResponse = response.data;
      return jsonResponse.map((data) => ResourceEntity.fromJson(data)).toList();
    } else {
      throw Exception('Failed to load resources');
    }
  }
}
