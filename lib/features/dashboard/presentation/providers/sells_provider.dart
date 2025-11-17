import 'package:app_vcr/features/shared/infrastructure/errors/custom_error.dart';
import 'package:app_vcr/features/shared/infrastructure/services/key_value_storage_service.dart';
import 'package:app_vcr/features/shared/infrastructure/services/key_value_storage_service_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_vcr/features/dashboard/infrastructure/infrasctructure.dart';
import 'package:app_vcr/features/dashboard/domain/domain.dart';

final sellsProvider =
    StateNotifierProvider<SellsNotifier, SellsState>(
  (ref) {
    final keyValueStorageService = KeyValueStorageServiceImpl();
    final sellRepository = SellRepositoryImpl();
    return SellsNotifier(
        keyValueStorageService: keyValueStorageService,
        sellRepository: sellRepository);
  },
);

class SellsNotifier extends StateNotifier<SellsState> {
  final KeyValueStorageService keyValueStorageService;
  final SellRepositoryImpl sellRepository;
  SellsNotifier({
    required this.keyValueStorageService,
    required this.sellRepository,
  }) : super(SellsState());

  Future<void> getSells() async {
    try {
      // Obtiene el token del almacenamiento
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoading: true);
      final sells = await sellRepository.getSells(token);

      state = state.copyWith(
        sells: sells,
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
      state = SellsState(
        sells: null,
        isLoading: false,
        errorMessage: errorMessage ?? "",
      );
    } catch (e) {
      throw Exception();
    }
  }
}

class SellsState {
  final List<SellEntity>? sells;
  final bool isLoading;
  final String errorMessage;

  SellsState({
    this.sells,
    this.isLoading = false,
    this.errorMessage = "",
  });

  SellsState copyWith({
    List<SellEntity>? sells,
    bool? isLoading,
    String? errorMessage,
  }) {
    return SellsState(
      sells: sells ?? this.sells,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
