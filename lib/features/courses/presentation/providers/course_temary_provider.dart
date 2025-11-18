import 'package:app_vcr/features/courses/domain/domain.dart';
import 'package:app_vcr/features/courses/infrastructure/infrastructure.dart';
import 'package:app_vcr/features/shared/infrastructure/errors/custom_error.dart';
import 'package:app_vcr/features/shared/infrastructure/services/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final courseTemaryProvider =
    StateNotifierProvider<CourseTemaryNotifier, CourseTemaryState>((ref) {
      final coursesRepository = CoursesRepositoryImpl();
      final keyValueStorageService = KeyValueStorageServiceImpl();

      return CourseTemaryNotifier(
        coursesRepository: coursesRepository,
        keyValueStorageService: keyValueStorageService,
      );
    });

class CourseTemaryNotifier extends StateNotifier<CourseTemaryState> {
  final CoursesRepository coursesRepository;
  final KeyValueStorageService keyValueStorageService;

  CourseTemaryNotifier({
    required this.coursesRepository,
    required this.keyValueStorageService,
  }) : super(CourseTemaryState());

  Future<void> cleanStateTemary() async {
    try {
      state = CourseTemaryState(
        temary: null,
        isLoadingTemary: false,
        errorMessage: "",
      );
    } catch (e) {
      throw Exception();
    }
  }

  Future<void> getTemary(String idCourse) async {
    try {
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoadingTemary: true);
      final temary = await coursesRepository.getTemary(token, idCourse);

      state = state.copyWith(
        isLoadingTemary: false,
        errorMessage: "",
        temary: temary,
      );
    } on CustomError catch (e) {
      logout(e.message);
    }
  }

  Future<void> logout([String? errorMessage]) async {
    try {
      state = CourseTemaryState(
        temary: null,
        isLoadingTemary: false,
        errorMessage: errorMessage ?? "",
      );
    } catch (e) {
      throw Exception();
    }
  }

  void setLoading(bool isLoading) {
    state = state.copyWith(isLoadingTemary: isLoading);
  }
}

class CourseTemaryState {
  final TemaryEntity? temary;
  final bool isLoadingTemary;
  final String errorMessage;

  CourseTemaryState({
    this.temary,
    this.isLoadingTemary = false,
    this.errorMessage = "",
  });

  CourseTemaryState copyWith({
    TemaryEntity? temary,
    bool? isLoadingTemary,
    String? errorMessage,
  }) => CourseTemaryState(
    temary: temary ?? this.temary,
    isLoadingTemary: isLoadingTemary ?? this.isLoadingTemary,
    errorMessage: errorMessage ?? this.errorMessage,
  );
}
