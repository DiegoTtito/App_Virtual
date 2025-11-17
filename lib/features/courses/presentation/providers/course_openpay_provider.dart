import 'package:app_vcr/features/courses/domain/domain.dart';
import 'package:app_vcr/features/courses/domain/entities/course_openpay_entity.dart';
import 'package:app_vcr/features/courses/infrastructure/infrastructure.dart';
import 'package:app_vcr/features/shared/infrastructure/errors/custom_error.dart';
import 'package:app_vcr/features/shared/infrastructure/services/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final courseOpenPayProvider =
    StateNotifierProvider<CourseOpenPayNotifier, CourseOpenPayState>((ref) {
      final coursesExamRepository = CoursesRepositoryImpl();
      final keyValueStorageService = KeyValueStorageServiceImpl();

      return CourseOpenPayNotifier(
        coursesExamRepository: coursesExamRepository,
        keyValueStorageService: keyValueStorageService,
      );
    });

class CourseOpenPayNotifier extends StateNotifier<CourseOpenPayState> {
  final CoursesRepository coursesExamRepository;
  final KeyValueStorageService keyValueStorageService;

  CourseOpenPayNotifier({
    required this.coursesExamRepository,
    required this.keyValueStorageService,
  }) : super(CourseOpenPayState());

  Future<void> payCourse(String courseId, BuildContext mainContext) async {
    try {
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) {
        return logout("Token no encontrado.");
      }

      state = state.copyWith(isLoadingUrl: true);
      coursesExamRepository.payCourseOpenpay(token, courseId, mainContext);

      state = state.copyWith(isLoadingUrl: false);
    } on CustomError catch (e) {
      logout(e.message);
    } catch (e) {
      logout("Error no controlado");
    }
  }

  Future<void> logout([String? errorMessage]) async {
    try {
      state = CourseOpenPayState(
        response: null,
        isLoading: false,
        errorMessage: errorMessage ?? "",
      );
    } catch (e) {
      throw Exception();
    }
  }

  Future<void> enrollFreeCourse({
    required String courseId,
    required String userId,
  }) async {
    try {
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) {
        return logout("Token no encontrado.");
      }

      state = state.copyWith(
        isLoading: true,
      ); // Indica que la operación está en curso

      // ------------------------------------------------------------------
      // LLAMADA AL REPOSITORIO para registrar la inscripción gratuita
      // ------------------------------------------------------------------
      // **IMPORTANTE:** Debes implementar 'enrollFreeCourse' en CoursesRepositoryImpl
      await coursesExamRepository.enrollFreeCourse(token, courseId, userId);

      state = state.copyWith(
        isLoading: false,
        errorMessage: "",
      ); // Operación exitosa
    } on CustomError catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.message);
      // Aquí podrías llamar a 'logout' o manejar el error de otra manera
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: "Error al inscribirse: $e",
      );
      // Aquí podrías llamar a 'logout' o manejar el error de otra manera
    }
  }
}

class CourseOpenPayState {
  final CourseOpenpayEntity? response;
  final bool isLoading;
  final String errorMessage;
  final String urlPayment;
  final bool isLoadingUrl;

  CourseOpenPayState({
    this.response,
    this.isLoading = false,
    this.errorMessage = "",
    this.urlPayment = "",
    this.isLoadingUrl = false,
  });

  CourseOpenPayState copyWith({
    CourseOpenpayEntity? response,
    bool? isLoading,
    String? errorMessage,
    String? urlPayment,
    bool? isLoadingUrl,
  }) => CourseOpenPayState(
    response: response ?? this.response,
    isLoading: isLoading ?? this.isLoading,
    errorMessage: errorMessage ?? this.errorMessage,
    urlPayment: urlPayment ?? this.urlPayment,
    isLoadingUrl: isLoadingUrl ?? this.isLoadingUrl,
  );
}
