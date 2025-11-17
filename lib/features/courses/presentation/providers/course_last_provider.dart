import 'package:app_vcr/features/courses/domain/domain.dart';
import 'package:app_vcr/features/courses/infrastructure/infrastructure.dart';
import 'package:app_vcr/features/shared/infrastructure/errors/custom_error.dart';
import 'package:app_vcr/features/shared/infrastructure/services/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final courseLastProvider =
    StateNotifierProvider<CourseLastNotifier, CourseLastState>((ref) {
  final coursesRepository = CoursesRepositoryImpl();
  final keyValueStorageService = KeyValueStorageServiceImpl();

  return CourseLastNotifier(
    coursesRepository: coursesRepository,
    keyValueStorageService: keyValueStorageService,
  );
});

class CourseLastNotifier extends StateNotifier<CourseLastState> {
  final CoursesRepository coursesRepository;
  final KeyValueStorageService keyValueStorageService;

  CourseLastNotifier({
    required this.coursesRepository,
    required this.keyValueStorageService,
  }) : super(CourseLastState());

  Future<void> getLastCoursesRep() async {
    try {
      // Obtiene el token del almacenamiento
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoadingLastCourses: true);
      final lastCourses = await coursesRepository.getLastCoursesRep(token);
      state = state.copyWith(
        courses: lastCourses,
        isLoadingLastCourses: false,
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
      state = CourseLastState(
        courses: null,
        isLoadingLastCourses: false,
        errorMessage: errorMessage ?? "",
      );
    } catch (e) {
      throw Exception();
    }
  }
}

class CourseLastState {
  final List<LastCoursesEntity>? courses;
  final bool isLoadingLastCourses;
  final String errorMessage;

  CourseLastState({
    this.courses,
    this.isLoadingLastCourses = false,
    this.errorMessage = "",
  });

  CourseLastState copyWith({
    List<LastCoursesEntity>? courses,
    bool? isLoadingLastCourses,
    String? errorMessage,
  }) =>
      CourseLastState(
        courses: courses ?? this.courses,
        isLoadingLastCourses: isLoadingLastCourses ?? this.isLoadingLastCourses,
        errorMessage: errorMessage ?? this.errorMessage,
      );
}
