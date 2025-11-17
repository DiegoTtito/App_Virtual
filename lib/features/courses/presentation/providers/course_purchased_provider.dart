import 'package:app_vcr/features/courses/domain/domain.dart';
import 'package:app_vcr/features/courses/infrastructure/infrastructure.dart';
import 'package:app_vcr/features/shared/infrastructure/errors/custom_error.dart';
import 'package:app_vcr/features/shared/infrastructure/services/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final coursePurchasedProvider =
    StateNotifierProvider<CoursePurchasedNotifier, CoursePurchasedState>((ref) {
  final coursesRepository = CoursesRepositoryImpl();
  final keyValueStorageService = KeyValueStorageServiceImpl();

  return CoursePurchasedNotifier(
    coursesRepository: coursesRepository,
    keyValueStorageService: keyValueStorageService,
  );
});

class CoursePurchasedNotifier extends StateNotifier<CoursePurchasedState> {
  final CoursesRepository coursesRepository;
  final KeyValueStorageService keyValueStorageService;

  CoursePurchasedNotifier({
    required this.coursesRepository,
    required this.keyValueStorageService,
  }) : super(CoursePurchasedState());

  Future<void> getPurchasedCourses() async {
    try {
      // Obtiene el token del almacenamiento
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoadingPurchasedCourses: true);
      final coursesResponse =
          await coursesRepository.getPurchasedCourses(token);

      state = state.copyWith(
        coursesPurchased: coursesResponse,
        isLoadingPurchasedCourses: false,
        errorMessage: "",
      );
    } on CustomError catch (e) {
      logout(e.message);
    } catch (e) {
      logout("Error no controlado");
    }
  }

  //purchaseCourse

  Future<void> purchaseCourse(String courseId, String userId) async {
    try {
      // Obtiene el token del almacenamiento
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoadingPurchasedCourse: true);
      final coursesResponse =
          await coursesRepository.purchaseCourse(token, courseId, userId);

      if (coursesResponse) {
        state = state.copyWith(
          purchasedCourse: true,
          isLoadingPurchasedCourse: false,
          errorMessage: "",
        );
      } else {
        state = state.copyWith(
          purchasedCourse: false,
          isLoadingPurchasedCourse: false,
          errorMessage: "Error al comprar el curso.",
        );
      }
    } on CustomError catch (e) {
      logout(e.message);
    } catch (e) {
      logout("Error no controlado");
    }
  }

  Future<void> logout([String? errorMessage]) async {
    try {
      state = CoursePurchasedState(
        coursesPurchased: null,
        isLoadingPurchasedCourses: false,
        errorMessage: errorMessage ?? "",
      );
    } catch (e) {
      throw Exception();
    }
  }
}

class CoursePurchasedState {
  final List<CoursePurchasedEntity>? coursesPurchased;
  final bool isLoadingPurchasedCourses;
  final bool isLoadingPurchasedCourse;
  final bool purchasedCourse;
  final String errorMessage;

  CoursePurchasedState({
    this.coursesPurchased,
    this.isLoadingPurchasedCourses = false,
    this.isLoadingPurchasedCourse = false,
    this.purchasedCourse = false,
    this.errorMessage = "",
  });

  CoursePurchasedState copyWith({
    List<CoursePurchasedEntity>? coursesPurchased,
    bool? isLoadingPurchasedCourses,
    bool? isLoadingPurchasedCourse,
    bool? purchasedCourse,
    String? errorMessage,
  }) =>
      CoursePurchasedState(
        coursesPurchased: coursesPurchased ?? this.coursesPurchased,
        isLoadingPurchasedCourses:
            isLoadingPurchasedCourses ?? this.isLoadingPurchasedCourses,
        errorMessage: errorMessage ?? this.errorMessage,
        isLoadingPurchasedCourse:
            isLoadingPurchasedCourse ?? this.isLoadingPurchasedCourse,
        purchasedCourse: purchasedCourse ?? this.purchasedCourse,
      );
}
