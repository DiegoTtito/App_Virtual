import 'package:app_vcr/features/courses/domain/entities/resource_entity.dart';

abstract class CourseClassResourceRepository {
  Future<List<ResourceEntity>> getCourseClassResources(String token, String className);
}