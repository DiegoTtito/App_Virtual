import 'package:app_vcr/features/courses/domain/datasources/course_class_resource_datasource.dart';
import 'package:app_vcr/features/courses/domain/entities/resource_entity.dart';
import 'package:app_vcr/features/courses/domain/repositories/course_class_resource_repository.dart';
import 'package:app_vcr/features/courses/infrastructure/datasources/course_class_resource_datasource_impl.dart';

class CourseClassResourceRepositoryImpl extends CourseClassResourceRepository {
  final CourseClassResourceDatasource datasource;

  CourseClassResourceRepositoryImpl({CourseClassResourceDatasource? datasource})
      : datasource = datasource ?? CourseClassResourceDatasourceImpl();

  @override
  Future<List<ResourceEntity>> getCourseClassResources(
      String token, String className) {
    return datasource.getCourseClassResources(token, className);
  }
}
