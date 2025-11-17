import 'package:app_vcr/features/courses/domain/domain.dart';
import 'package:app_vcr/features/courses/domain/entities/course_openpay_entity.dart';
import 'package:flutter/material.dart';

abstract class CoursesDatasource {
  Future<List<CoursePurchasedEntity>> getPurchasedCourses(String token);
  Future<bool> purchaseCourse(String token, String courseId, String userId);
  Future<CourseEntity> getDetailsCourse(String token, String idCourse);
  Future<TemaryEntity> getTemary(String token, String idCourse);
  Future<CertificateEntity> getCertificate(String token, String idCourse);
  Future<double> getCertificateDiscount(String token);
  Future<CourseDateEntity> getExpirationDateCourse(
    String token,
    String idCourse,
  );
  Future<List<CourseSearchEntity>> getSearchCourse(String token, String query);
  Future<List<LastCoursesEntity>> getLastCoursesRep(String token);
  Future<List<CourseReleasedEntity>> getReleasedCourses(String token);
  Future<List<CourseRelatedEntity>> getRelatedCourses(String token);
  Future<void> payCourseOpenpay(
    String token,
    String courseId,
    BuildContext context,
  );
  Future<void> enrollFreeCourse(String token, String courseId, String userId);
}
