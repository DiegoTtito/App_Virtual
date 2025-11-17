import 'package:app_vcr/features/dashboard/domain/entities/achievement_entity.dart';
import 'package:app_vcr/features/dashboard/infrastructure/repositories/preference_repository_impl.dart';
import 'package:app_vcr/features/shared/infrastructure/errors/custom_error.dart';
import 'package:app_vcr/features/shared/infrastructure/services/key_value_storage_service.dart';
import 'package:app_vcr/features/shared/infrastructure/services/key_value_storage_service_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AchievementState {
  final bool isLoadingAchievements;
  final String errorMessage;
  final List<AchievementEntity> achievements;

  AchievementState({
    this.isLoadingAchievements = false,
    this.errorMessage = '',
    this.achievements = const [],
  });

  AchievementState copyWith({
    bool? isLoadingAchievements,
    String? errorMessage,
    List<AchievementEntity>? achievements,
  }) {
    return AchievementState(
      isLoadingAchievements:
          isLoadingAchievements ?? this.isLoadingAchievements,
      errorMessage: errorMessage ?? this.errorMessage,
      achievements: achievements ?? this.achievements,
    );
  }
}

class AchievementNotifier extends StateNotifier<AchievementState> {
  final KeyValueStorageService keyValueStorageService;
  final PreferenceRepositoryImpl preferenceRepository;

  AchievementNotifier({
    required this.keyValueStorageService,
    required this.preferenceRepository,
  }) : super(AchievementState());

  Future<void> getAchievements() async {
    try {
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoadingAchievements: true);
      final achievements = await preferenceRepository.getAchievements(token);

      state = state.copyWith(
        achievements: achievements,
        isLoadingAchievements: false,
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
      state = AchievementState(
        isLoadingAchievements: false,
        errorMessage: errorMessage ?? "",
        achievements: [],
      );
    } catch (e) {
      throw Exception();
    }
  }
}

final achievementProvider =
    StateNotifierProvider<AchievementNotifier, AchievementState>((ref) {
  final keyValueStorageService = KeyValueStorageServiceImpl();
  final preferenceRepository = PreferenceRepositoryImpl();

  return AchievementNotifier(
    keyValueStorageService: keyValueStorageService,
    preferenceRepository: preferenceRepository,
  );
});
