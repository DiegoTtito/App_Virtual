import 'package:app_vcr/features/courses/domain/domain.dart';
import 'package:app_vcr/features/courses/infrastructure/infrastructure.dart';
import 'package:app_vcr/features/shared/infrastructure/errors/custom_error.dart';
import 'package:app_vcr/features/shared/infrastructure/services/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final courseSearchProvider =
    StateNotifierProvider<CourseSearchNotifier, CourseSearchState>((ref) {
  final coursesRepository = CoursesRepositoryImpl();
  final keyValueStorageService = KeyValueStorageServiceImpl();

  return CourseSearchNotifier(
    coursesRepository: coursesRepository,
    keyValueStorageService: keyValueStorageService,
  );
});

class CourseSearchNotifier extends StateNotifier<CourseSearchState> {
  final CoursesRepository coursesRepository;
  final KeyValueStorageService keyValueStorageService;

  CourseSearchNotifier({
    required this.coursesRepository,
    required this.keyValueStorageService,
  }) : super(CourseSearchState());

  Future<void> getDetailsCourses(String query) async {
    try {
      // Obtiene el token del almacenamiento
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoadingCourseSearch: true);
      final courseResponse =
          await coursesRepository.getSearchCourse(token, query);

      state = state.copyWith(
        courses: courseResponse,
        isLoadingCourseSearch: false,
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
      state = CourseSearchState(
        courses: null,
        isLoadingCourseSearch: false,
        errorMessage: errorMessage ?? "",
      );
    } catch (e) {
      throw Exception();
    }
  }
}

class CourseSearchState {
  final List<CourseSearchEntity>? courses;
  final bool isLoadingCourseSearch;
  final String errorMessage;

  CourseSearchState({
    this.courses,
    this.isLoadingCourseSearch = false,
    this.errorMessage = "",
  });

  CourseSearchState copyWith({
    List<CourseSearchEntity>? courses,
    bool? isLoadingCourseSearch,
    String? errorMessage,
  }) =>
      CourseSearchState(
        courses: courses ?? this.courses,
        isLoadingCourseSearch:
            isLoadingCourseSearch ?? this.isLoadingCourseSearch,
        errorMessage: errorMessage ?? this.errorMessage,
      );
}
