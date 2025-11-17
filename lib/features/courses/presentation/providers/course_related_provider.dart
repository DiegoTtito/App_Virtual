import 'package:app_vcr/features/courses/domain/domain.dart';
import 'package:app_vcr/features/courses/infrastructure/infrastructure.dart';
import 'package:app_vcr/features/shared/infrastructure/errors/custom_error.dart';
import 'package:app_vcr/features/shared/infrastructure/services/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final courseRelatedProvider =
    StateNotifierProvider<CourseRelatedNotifier, CourseRelatedState>((ref) {
  final coursesRepository = CoursesRepositoryImpl();
  final keyValueStorageService = KeyValueStorageServiceImpl();

  return CourseRelatedNotifier(
    coursesRepository: coursesRepository,
    keyValueStorageService: keyValueStorageService,
  );
});

class CourseRelatedNotifier extends StateNotifier<CourseRelatedState> {
  final CoursesRepository coursesRepository;
  final KeyValueStorageService keyValueStorageService;

  CourseRelatedNotifier({
    required this.coursesRepository,
    required this.keyValueStorageService,
  }) : super(CourseRelatedState());

  Future<void> getRelatedCourses() async {
    try {
      // Obtiene el token del almacenamiento
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoading: true);
      final coursesResponse = await coursesRepository.getRelatedCourses(token);
      print(coursesResponse[0].priceWithDiscount);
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
      state = CourseRelatedState(
        courses: null,
        isLoading: false,
        errorMessage: errorMessage ?? "",
      );
    } catch (e) {
      throw Exception();
    }
  }
}

class CourseRelatedState {
  final List<CourseRelatedEntity>? courses;
  final bool isLoading;
  final String errorMessage;

  CourseRelatedState({
    this.courses,
    this.isLoading = false,
    this.errorMessage = "",
  });

  CourseRelatedState copyWith({
    List<CourseRelatedEntity>? courses,
    bool? isLoading,
    String? errorMessage,
  }) =>
      CourseRelatedState(
        courses: courses ?? this.courses,
        isLoading: isLoading ?? this.isLoading,
        errorMessage: errorMessage ?? this.errorMessage,
      );
}
