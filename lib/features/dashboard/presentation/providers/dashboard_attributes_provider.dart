import 'package:app_vcr/features/dashboard/domain/domain.dart';
import 'package:app_vcr/features/dashboard/infrastructure/infrasctructure.dart';
import 'package:app_vcr/features/shared/infrastructure/errors/custom_error.dart';
import 'package:app_vcr/features/shared/infrastructure/services/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final dashboardAttributesProvider = StateNotifierProvider<
    DashboardAttributesNotifier, DashboardAttributesState>((ref) {
  final dashboardRepository = DashboardRepositoryImpl();
  final keyValueStorageService = KeyValueStorageServiceImpl();

  return DashboardAttributesNotifier(
    dashboardRepository: dashboardRepository,
    keyValueStorageService: keyValueStorageService,
  );
});

class DashboardAttributesNotifier
    extends StateNotifier<DashboardAttributesState> {
  final DashboardRepository dashboardRepository;
  final KeyValueStorageService keyValueStorageService;

  DashboardAttributesNotifier({
    required this.dashboardRepository,
    required this.keyValueStorageService,
  }) : super(DashboardAttributesState());

  Future<void> getAttributes() async {
    try {
      // Obtiene el token del almacenamiento
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoading: true);
      final attributes = await dashboardRepository.getAttributes(token);

      state = state.copyWith(
        attributes: attributes,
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
      state = DashboardAttributesState(
        attributes: null,
        isLoading: false,
        errorMessage: errorMessage ?? "",
      );
    } catch (e) {
      throw Exception();
    }
  }
}

class DashboardAttributesState {
  final DashboardAttributesModel? attributes;
  final bool isLoading;
  final String errorMessage;

  DashboardAttributesState({
    this.attributes,
    this.isLoading = false,
    this.errorMessage = "",
  });

  DashboardAttributesState copyWith({
    DashboardAttributesModel? attributes,
    bool? isLoading,
    String? errorMessage,
  }) =>
      DashboardAttributesState(
        attributes: attributes ?? this.attributes,
        isLoading: isLoading ?? this.isLoading,
        errorMessage: errorMessage ?? this.errorMessage,
      );
}
