import 'package:app_vcr/features/courses/domain/domain.dart';
import 'package:app_vcr/features/courses/infrastructure/infrastructure.dart';
import 'package:app_vcr/features/shared/infrastructure/errors/custom_error.dart';
import 'package:app_vcr/features/shared/infrastructure/services/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final courseReleasedProvider =
    StateNotifierProvider<CourseReleasedNotifier, CourseReleasedState>((ref) {
  final coursesRepository = CoursesRepositoryImpl();
  final keyValueStorageService = KeyValueStorageServiceImpl();

  return CourseReleasedNotifier(
    coursesRepository: coursesRepository,
    keyValueStorageService: keyValueStorageService,
  );
});

class CourseReleasedNotifier extends StateNotifier<CourseReleasedState> {
  final CoursesRepository coursesRepository;
  final KeyValueStorageService keyValueStorageService;

  CourseReleasedNotifier({
    required this.coursesRepository,
    required this.keyValueStorageService,
  }) : super(CourseReleasedState());

  Future<void> getReleasedCourses() async {
    try {
      // Obtiene el token del almacenamiento
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoading: true);
      final coursesResponse = await coursesRepository.getReleasedCourses(token);

      state = state.copyWith(
        courses: coursesResponse,
        isLoading: false,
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
      state = CourseReleasedState(
        courses: null,
        isLoading: false,
        errorMessage: errorMessage ?? "",
      );
    } catch (e) {
      throw Exception();
    }
  }
}

class CourseReleasedState {
  final List<CourseReleasedEntity>? courses;
  final bool isLoading;
  final String errorMessage;

  CourseReleasedState({
    this.courses,
    this.isLoading = false,
    this.errorMessage = "",
  });

  CourseReleasedState copyWith({
    List<CourseReleasedEntity>? courses,
    bool? isLoading,
    String? errorMessage,
  }) =>
      CourseReleasedState(
        courses: courses ?? this.courses,
        isLoading: isLoading ?? this.isLoading,
        errorMessage: errorMessage ?? this.errorMessage,
      );
}
