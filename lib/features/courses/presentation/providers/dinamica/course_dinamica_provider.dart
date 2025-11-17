import 'package:app_vcr/features/courses/domain/domain.dart';
import 'package:app_vcr/features/courses/domain/entities/dynamic_game_entity.dart';
import 'package:app_vcr/features/courses/infrastructure/infrastructure.dart';
import 'package:app_vcr/features/shared/infrastructure/errors/custom_error.dart';
import 'package:app_vcr/features/shared/infrastructure/services/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final courseDinamicaProvider =
    StateNotifierProvider<CourseDinamicaNotifier, CourseDinamicaState>((ref) {
  final coursesDinamicaRepository = CoursesDinamicaRepositoryImpl();
  final keyValueStorageService = KeyValueStorageServiceImpl();

  return CourseDinamicaNotifier(
    coursesDinamicaRepository: coursesDinamicaRepository,
    keyValueStorageService: keyValueStorageService,
  );
});

class CourseDinamicaNotifier extends StateNotifier<CourseDinamicaState> {
  final CoursesDinamicaRepository coursesDinamicaRepository;
  final KeyValueStorageService keyValueStorageService;

  CourseDinamicaNotifier({
    required this.coursesDinamicaRepository,
    required this.keyValueStorageService,
  }) : super(CourseDinamicaState());

  Future<void> getListDinamica(String idCourse) async {
    try {
      // Obtiene el token del almacenamiento
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoadingDinamicas: true);
      final courseDinamicaResponse =
          await coursesDinamicaRepository.getListDinamica(token, idCourse);

      state = state.copyWith(
        dinamicas: courseDinamicaResponse,
        isLoadingDinamicas: false,
        errorMessage: "",
      );
    } on CustomError catch (e) {
      logout(e.message);
    } catch (e) {
      logout("Error no controlado");
    }
  }

  Future<void> getDynamicGame(String gameId) async {
    try {
      // Obtiene el token del almacenamiento
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoadingDynamicGame: true);
      final dynamicGameResponse =
          await coursesDinamicaRepository.getDynamicGame(token, gameId);

      state = state.copyWith(
        dynamicGame: dynamicGameResponse,
        isLoadingDynamicGame: false,
        errorMessage: "",
      );
    } on CustomError catch (e) {
      logout(e.message);
    } catch (e) {
      logout("Error no controlado en getDynamicGame");
    }
  }

  Future<void> getActiveDynamics(String gameFor, String classId) async {
    try {
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoadingActiveDynamics: true);
      final activeDynamicsResponse = await coursesDinamicaRepository
          .getActiveDynamics(token, gameFor, classId);

      state = state.copyWith(
        activeDynamics: activeDynamicsResponse,
        isLoadingActiveDynamics: false,
        errorMessage: "",
      );
    } on CustomError catch (e) {
      logout(e.message);
    } catch (e) {
      logout("Error no controlado en getActiveDynamics");
    }
  }

  Future<dynamic> postDynamicGameScore(dynamic data) async {
    try {
      // Obtiene el token del almacenamiento
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoadingPostDynamicGameScore: true);
      final dynamicGameResponse =
          await coursesDinamicaRepository.postDynamicGameScore(token, data);

      state = state.copyWith(
        isLoadingPostDynamicGameScore: false,
        errorMessage: "",
      );

      return dynamicGameResponse;
    } on CustomError catch (e) {
      logout(e.message);
    } catch (e) {
      logout("Error no controlado en postDynamicGameScore");
    }
  }

  Future<void> logout([String? errorMessage]) async {
    try {
      state = CourseDinamicaState(
        dinamicas: null,
        isLoadingDinamicas: false,
        errorMessage: errorMessage ?? "",
      );
    } catch (e) {
      throw Exception();
    }
  }
}

class CourseDinamicaState {
  final List<DinamicaEntity>? dinamicas;
  final DynamicGameEntity? dynamicGame;
  final List<dynamic>? activeDynamics;

  final bool isLoadingDinamicas;
  final bool isLoadingDynamicGame;
  final bool isLoadingActiveDynamics;
  final bool isLoadingPostDynamicGameScore;

  final String errorMessage;

  CourseDinamicaState({
    this.dinamicas,
    this.dynamicGame,
    this.isLoadingDinamicas = false,
    this.isLoadingDynamicGame = false,
    this.isLoadingPostDynamicGameScore = false,
    this.activeDynamics,
    this.isLoadingActiveDynamics = false,
    this.errorMessage = "",
  });

  CourseDinamicaState copyWith({
    List<DinamicaEntity>? dinamicas,
    DynamicGameEntity? dynamicGame,
    bool? isLoadingDinamicas,
    bool? isLoadingDynamicGame,
    bool? isLoadingPostDynamicGameScore,
    bool? isLoadingActiveDynamics,
    List<dynamic>? activeDynamics,
    String? errorMessage,
  }) =>
      CourseDinamicaState(
        dinamicas: dinamicas ?? this.dinamicas,
        dynamicGame: dynamicGame ?? this.dynamicGame,
        isLoadingDinamicas: isLoadingDinamicas ?? this.isLoadingDinamicas,
        isLoadingDynamicGame: isLoadingDynamicGame ?? this.isLoadingDynamicGame,
        isLoadingPostDynamicGameScore:
            isLoadingPostDynamicGameScore ?? this.isLoadingPostDynamicGameScore,
        errorMessage: errorMessage ?? this.errorMessage,
        activeDynamics: activeDynamics ?? this.activeDynamics,
        isLoadingActiveDynamics:
            isLoadingActiveDynamics ?? this.isLoadingActiveDynamics,
      );
}
