import 'package:app_vcr/features/courses/domain/domain.dart';
import 'package:app_vcr/features/courses/infrastructure/infrastructure.dart';
import 'package:app_vcr/features/shared/infrastructure/errors/custom_error.dart';
import 'package:app_vcr/features/shared/infrastructure/services/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final commingFromProvider = StateProvider<String>((ref) => "");

final courseExamsProvider =
    StateNotifierProvider<CourseExamsNotifier, CourseExamsState>((ref) {
  final coursesExamRepository = CoursesExamRepositoryImpl();
  final keyValueStorageService = KeyValueStorageServiceImpl();

  return CourseExamsNotifier(
    coursesExamRepository: coursesExamRepository,
    keyValueStorageService: keyValueStorageService,
  );
});

class CourseExamsNotifier extends StateNotifier<CourseExamsState> {
  final CoursesExamRepository coursesExamRepository;
  final KeyValueStorageService keyValueStorageService;

  CourseExamsNotifier({
    required this.coursesExamRepository,
    required this.keyValueStorageService,
  }) : super(CourseExamsState());

  Future<void> getExamListCourse(String idCourse) async {
    try {
      // Obtiene el token del almacenamiento
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoadingCourseExams: true);
      final courseExamResponse =
          await coursesExamRepository.getExamListCourse(token, idCourse);

      print("Exámenes de clase: ${courseExamResponse.examsClass}");
      print("Exámenes de módulo: ${courseExamResponse.examsModule}");
      print("Examen del curso: ${courseExamResponse.examCourse}");

      state = state.copyWith(
        exams: courseExamResponse,
        isLoadingCourseExams: false,
        errorMessage: "",
      );
    } on CustomError catch (e) {
      logout(e.message);
    } catch (e) {
      logout("Error no controlado");
    }
  }

  Future<void> getExamDaily() async {
    try {
      // Obtiene el token del almacenamiento
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoadingCourseExams: true);
      final courseExamResponse =
          await coursesExamRepository.getExamDaily(token);

      state = state.copyWith(
        responseExamDaily: courseExamResponse,
        isLoadingCourseExams: false,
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
      state = CourseExamsState(
        exams: null,
        responseExamDaily: "",
        isLoadingCourseExams: false,
        errorMessage: errorMessage ?? "",
      );
    } catch (e) {
      throw Exception();
    }
  }

  void setIsLoading(bool isLoading) {
    state = state.copyWith(isLoadingCourseExams: isLoading);
  }
}

class CourseExamsState {
  final CourseExamEntity? exams;
  final String responseExamDaily;
  final bool isLoadingCourseExams;
  final String errorMessage;

  CourseExamsState({
    this.exams,
    this.responseExamDaily = "",
    this.isLoadingCourseExams = false,
    this.errorMessage = "",
  });

  CourseExamsState copyWith({
    CourseExamEntity? exams,
    String? responseExamDaily,
    bool? isLoadingCourseExams,
    String? errorMessage,
  }) =>
      CourseExamsState(
        exams: exams ?? this.exams,
        responseExamDaily: responseExamDaily ?? this.responseExamDaily,
        isLoadingCourseExams: isLoadingCourseExams ?? this.isLoadingCourseExams,
        errorMessage: errorMessage ?? this.errorMessage,
      );
}
