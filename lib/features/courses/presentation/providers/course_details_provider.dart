import 'package:app_vcr/features/courses/domain/domain.dart';
import 'package:app_vcr/features/courses/infrastructure/infrastructure.dart';
import 'package:app_vcr/features/shared/infrastructure/errors/custom_error.dart';
import 'package:app_vcr/features/shared/infrastructure/services/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final purchasedCourseIdProvider = StateProvider<String>((ref) {
  return "";
});

final courseDetailsProvider =
    StateNotifierProvider<CourseDetailsNotifier, CourseDetailsState>((ref) {
  final coursesRepository = CoursesRepositoryImpl();
  final keyValueStorageService = KeyValueStorageServiceImpl();

  return CourseDetailsNotifier(
    coursesRepository: coursesRepository,
    keyValueStorageService: keyValueStorageService,
  );
});

class CourseDetailsNotifier extends StateNotifier<CourseDetailsState> {
  final CoursesRepository coursesRepository;
  final KeyValueStorageService keyValueStorageService;

  CourseDetailsNotifier({
    required this.coursesRepository,
    required this.keyValueStorageService,
  }) : super(CourseDetailsState());

  Future<void> getDetailsCourses(String idCourse) async {
    try {
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoadingCoursesDetails: true);
      final coursesResponse =
          await coursesRepository.getDetailsCourse(token, idCourse);

      state = state.copyWith(
        course: coursesResponse,
        isLoadingCoursesDetails: false,
        errorMessage: "",
      );
    } on CustomError catch (e) {
      logout(e.message);
    } catch (e) {
      logout("Error no controlado");
    }
  }

  //clean the state

  Future<void> cleanState() async {
    try {
      state = CourseDetailsState(
        course: null,
        isLoadingCoursesDetails: false,
        errorMessage: "",
      );
    } catch (e) {
      throw Exception();
    }
  }

  Future<void> logout([String? errorMessage]) async {
    try {
      state = CourseDetailsState(
        course: null,
        isLoadingCoursesDetails: false,
        errorMessage: errorMessage ?? "",
      );
    } catch (e) {
      throw Exception();
    }
  }

  void setLoading(bool isLoading) {
    state = state.copyWith(isLoadingCoursesDetails: isLoading);
  }
}

class CourseDetailsState {
  final CourseEntity? course;
  final bool isLoadingCoursesDetails;
  final String errorMessage;

  CourseDetailsState({
    this.course,
    this.isLoadingCoursesDetails = false,
    this.errorMessage = "",
  });

  CourseDetailsState copyWith({
    CourseEntity? course,
    bool? isLoadingCoursesDetails,
    String? errorMessage,
  }) =>
      CourseDetailsState(
        course: course ?? this.course,
        isLoadingCoursesDetails:
            isLoadingCoursesDetails ?? this.isLoadingCoursesDetails,
        errorMessage: errorMessage ?? this.errorMessage,
      );
}
