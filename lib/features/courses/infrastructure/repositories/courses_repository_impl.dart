import 'package:app_vcr/features/courses/domain/domain.dart';
import 'package:app_vcr/features/courses/infrastructure/infrastructure.dart';
import 'package:flutter/material.dart';

class CoursesRepositoryImpl extends CoursesRepository {
  final CoursesDatasource datasource;

  CoursesRepositoryImpl({CoursesDatasource? datasource})
    : datasource = datasource ?? CoursesDatasourceImpl();

  @override
  Future<List<CoursePurchasedEntity>> getPurchasedCourses(String token) {
    return datasource.getPurchasedCourses(token);
  }

  @override
  Future<CourseEntity> getDetailsCourse(String token, String idCourse) {
    return datasource.getDetailsCourse(token, idCourse);
  }

  @override
  Future<TemaryEntity> getTemary(String token, String idCourse) {
    return datasource.getTemary(token, idCourse);
  }

  @override
  Future<CertificateEntity> getCertificate(String token, String idCourse) {
    return datasource.getCertificate(token, idCourse);
  }

  @override
  Future<double> getCertificateDiscount(String token) {
    return datasource.getCertificateDiscount(token);
  }

  @override
  Future<CourseDateEntity> getExpirationDateCourse(
    String token,
    String idCourse,
  ) {
    return datasource.getExpirationDateCourse(token, idCourse);
  }

  @override
  Future<List<CourseSearchEntity>> getSearchCourse(String token, String query) {
    return datasource.getSearchCourse(token, query);
  }

  @override
  Future<List<LastCoursesEntity>> getLastCoursesRep(String token) {
    return datasource.getLastCoursesRep(token);
  }

  @override
  Future<List<CourseReleasedEntity>> getReleasedCourses(String token) {
    return datasource.getReleasedCourses(token);
  }

  @override
  Future<List<CourseRelatedEntity>> getRelatedCourses(String token) {
    return datasource.getRelatedCourses(token);
  }

  @override
  Future<void> payCourseOpenpay(
    String token,
    String courseId,
    BuildContext context,
  ) {
    return datasource.payCourseOpenpay(token, courseId, context);
  }

  @override
  Future<bool> purchaseCourse(String token, String courseId, String userId) {
    return datasource.purchaseCourse(token, courseId, userId);
  }

  @override
  Future<void> enrollFreeCourse(String token, String courseId, String userId) {
    return datasource.enrollFreeCourse(token, courseId, userId);
  }
}
