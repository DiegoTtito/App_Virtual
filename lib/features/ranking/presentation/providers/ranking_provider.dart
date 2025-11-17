import 'package:app_vcr/features/ranking/domain/entities/ranking_entity.dart';
import 'package:app_vcr/features/ranking/domain/repositories/ranking_repository.dart';
import 'package:app_vcr/features/ranking/infrastructure/repositories/ranking_repository_impl.dart';
import 'package:app_vcr/features/shared/infrastructure/errors/custom_error.dart';
import 'package:app_vcr/features/shared/infrastructure/services/key_value_storage_service.dart';
import 'package:app_vcr/features/shared/infrastructure/services/key_value_storage_service_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final rankingProvider = StateNotifierProvider<RankingNotifier, RankingState>(
  (ref) {
    final keyValueStorageService = KeyValueStorageServiceImpl();
    final rankingRepository = RankingRepositoryImpl();

    return RankingNotifier(
      keyValueStorageService: keyValueStorageService,
      rankingRepository: rankingRepository,
    );
  },
);

class RankingNotifier extends StateNotifier<RankingState> {
  final KeyValueStorageService keyValueStorageService;
  final RankingRepository rankingRepository;
  RankingNotifier({
    required this.keyValueStorageService,
    required this.rankingRepository,
  }) : super(RankingState());

  Future<void> getRanking(String courseId) async {
    try {
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoading: true);
      final ranking = await rankingRepository.getRanking(token, courseId);

      state = state.copyWith(
        ranking: ranking,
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
      state = RankingState(
        ranking: [],
        isLoading: false,
        errorMessage: errorMessage ?? "",
      );
    } catch (e) {
      throw Exception();
    }
  }
}

class RankingState {
  final bool isLoading;
  final String errorMessage;
  final List<RankingEntity> ranking;

  RankingState({
    this.isLoading = true,
    this.errorMessage = "",
    this.ranking = const <RankingEntity>[],
  });

  RankingState copyWith({
    bool? isLoading,
    String? errorMessage,
    List<RankingEntity>? ranking,
  }) {
    return RankingState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      ranking: ranking ?? this.ranking,
    );
  }
}
