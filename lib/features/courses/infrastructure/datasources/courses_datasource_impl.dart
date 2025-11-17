import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/courses/domain/domain.dart';
import 'package:app_vcr/features/shared/infrastructure/models/response_ok.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CoursesDatasourceImpl extends CoursesDatasource {
  final dio = Dio(BaseOptions(baseUrl: Environment.apiRest));

  @override
  Future<List<CoursePurchasedEntity>> getPurchasedCourses(String token) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      final response = await dio.get("/course/purchased-courses");
      final purchasedCoursesResponse = responseOkFromJson(response.data);
      List<CoursePurchasedEntity> courses =
          (purchasedCoursesResponse.data as List<dynamic>)
              .map((courseData) => CoursePurchasedEntity.fromJson(courseData))
              .toList();
      return courses;
    } catch (e) {
      throw handleError(e);
    }
  }

  @override
  Future<CourseEntity> getDetailsCourse(String token, String idCourse) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";
      final response = await dio.get("/course/details/$idCourse");
      final detailsCoursesResponse = responseOkFromJson(response.data);
      CourseEntity course = CourseEntity.fromJson(detailsCoursesResponse.data);

      return course;
    } catch (e) {
      throw handleError(e);
    }
  }

  @override
  Future<TemaryEntity> getTemary(String token, String idCourse) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      final response = await dio.get("/course/temary/get-all-class/$idCourse");

      final temaryResponse = responseOkFromJson(response.data);
      TemaryEntity temary = TemaryEntity.fromJson(temaryResponse.data);

      return temary;
    } catch (e) {
      throw handleError(e);
    }
  }

  @override
  Future<CertificateEntity> getCertificate(
    String token,
    String idCourse,
  ) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      final response = await dio.get("/course/certificate/$idCourse");
      CertificateEntity certificate = CertificateEntity.fromJson(response.data);
      return certificate;
    } catch (e) {
      throw handleError(e);
    }
  }

  @override
  Future<double> getCertificateDiscount(String token) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      final response = await dio.get("/course/certificate-discount");
      double discount = double.parse(response.data);
      return discount;
    } catch (e) {
      throw handleError(e);
    }
  }

  @override
  Future<CourseDateEntity> getExpirationDateCourse(
    String token,
    String idCourse,
  ) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      final response = await dio.get(
        "/course/expiration-date?course_id=$idCourse",
      );
      CourseDateEntity courseDate = CourseDateEntity.fromJson(response.data);
      return courseDate;
    } catch (e) {
      throw handleError(e);
    }
  }

  @override
  Future<List<CourseSearchEntity>> getSearchCourse(
    String token,
    String query,
  ) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      final response = await dio.get("/course/search-courses/$query");
      List<CourseSearchEntity> courseSearch = courseSearchEntityFromJson(
        response.data,
      );
      return courseSearch;
    } catch (e) {
      throw handleError(e);
    }
  }

  @override
  Future<List<LastCoursesEntity>> getLastCoursesRep(String token) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      final response = await dio.get("/course/last-courses-rep");

      final rspOk = responseOkFromJson(response.data);

      if (rspOk.data is List) {
        // Convertir los datos de courses a la lista de entidades
        List<LastCoursesEntity> courses =
            (response.data as List<dynamic>)
                .map((coursesData) => LastCoursesEntity.fromJson(coursesData))
                .toList();

        return courses;
      } else {
        return [];
      }
    } catch (e) {
      throw handleError(e);
    }
  }

  @override
  Future<List<CourseReleasedEntity>> getReleasedCourses(String token) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";
      final response = await dio.get("/course/released-courses");
      final rspOk = responseOkFromJson(response.data);

      if (rspOk.data is List) {
        // Convertir los datos de courses a la lista de entidades
        List<CourseReleasedEntity> courses = courseReleasedEntityFromJson(
          rspOk.data,
        );

        return courses;
      } else {
        return [];
      }
    } catch (e) {
      throw handleError(e);
    }
  }

  @override
  Future<List<CourseRelatedEntity>> getRelatedCourses(String token) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      final response = await dio.get("/course/related-courses");

      final rspOk = responseOkFromJson(response.data);

      if (rspOk.data is List) {
        List<CourseRelatedEntity> courses = courseRelatedEntityFromJson(
          rspOk.data,
        );

        return courses;
      } else {
        return [];
      }
    } catch (e) {
      throw handleError(e);
    }
  }

  @override
  Future<void> payCourseOpenpay(
    String token,
    String courseId,
    BuildContext context,
  ) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      var form = {'course_id': courseId};

      final response = await dio.post("/pay/course-openpay", data: form);
      if (response.statusCode == 200) {
        String redirection = response.data['payment_url'];
        context.push("/marketplace/payment-webview", extra: redirection);
      }
    } catch (e) {
      throw handleError(e);
    }
  }

  @override
  Future<bool> purchaseCourse(
    String token,
    String courseId,
    String userId,
  ) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      final form = {
        'id_course': courseId,
        'user_id': userId,
        'type_purchase': 2,
      };

      final response = await dio.post(
        "/course/buy-purchased-course",
        data: form,
      );

      if (response.statusCode == 200) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      throw handleError(e);
    }
  }

  @override
  Future<void> enrollFreeCourse(
    String token,
    String courseId,
    String userId,
  ) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      final form = {
        'id_course': courseId,
        'user_id': userId,
        'type_purchase':
            1, // Usaremos '1' para indicar inscripción gratuita/free
      };

      final response = await dio.post(
        "/course/buy-purchased-course",
        data: form,
      );

      if (response.statusCode != 200) {
        // Si el backend responde con error, lanzamos una excepción manejable
        final responseError = responseOkFromJson(response.data);
        throw responseError.message ??
            'Error al registrar la inscripción gratuita.';
      }

      // No necesitamos retornar nada (Future<void>) si fue exitoso
    } catch (e) {
      throw handleError(e);
    }
  }
}
