import 'package:app_vcr/features/courses/domain/domain.dart';
import 'package:app_vcr/features/courses/infrastructure/infrastructure.dart';
import 'package:app_vcr/features/shared/infrastructure/errors/custom_error.dart';
import 'package:app_vcr/features/shared/infrastructure/services/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final courseDateProvider =
    StateNotifierProvider<CourseDateNotifier, CourseDateState>((ref) {
  final coursesRepository = CoursesRepositoryImpl();
  final keyValueStorageService = KeyValueStorageServiceImpl();

  return CourseDateNotifier(
    coursesRepository: coursesRepository,
    keyValueStorageService: keyValueStorageService,
  );
});

class CourseDateNotifier extends StateNotifier<CourseDateState> {
  final CoursesRepository coursesRepository;
  final KeyValueStorageService keyValueStorageService;

  CourseDateNotifier({
    required this.coursesRepository,
    required this.keyValueStorageService,
  }) : super(CourseDateState());

  Future<void> getExpirationDateCourse(String idCourse) async {
    try {
      // Obtiene el token del almacenamiento
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoadingCourseDate: true);
      final courseExpResponse =
          await coursesRepository.getExpirationDateCourse(token, idCourse);

      state = state.copyWith(
        courseDate: courseExpResponse,
        isLoadingCourseDate: false,
        errorMessage: "",
      );
    } on CustomError catch (e) {
      logout(e.message);
    } catch (e) {
      logout("Error no controlado");
    }
  }

  Future<void> logout([String? errorMessage]) async {
    try {
      state = CourseDateState(
        courseDate: null,
        isLoadingCourseDate: false,
        errorMessage: errorMessage ?? "",
      );
    } catch (e) {
      throw Exception();
    }
  }
}

class CourseDateState {
  final CourseDateEntity? courseDate;
  final bool isLoadingCourseDate;
  final String errorMessage;

  CourseDateState({
    this.courseDate,
    this.isLoadingCourseDate = false,
    this.errorMessage = "",
  });

  CourseDateState copyWith({
    CourseDateEntity? courseDate,
    bool? isLoadingCourseDate,
    String? errorMessage,
  }) =>
      CourseDateState(
        courseDate: courseDate ?? this.courseDate,
        isLoadingCourseDate: isLoadingCourseDate ?? this.isLoadingCourseDate,
        errorMessage: errorMessage ?? this.errorMessage,
      );
}
