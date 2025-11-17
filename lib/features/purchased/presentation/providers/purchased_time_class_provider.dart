import 'package:app_vcr/features/purchased/domain/domain.dart';
import 'package:app_vcr/features/purchased/infrastructure/infrastructure.dart';
import 'package:app_vcr/features/shared/infrastructure/errors/custom_error.dart';
import 'package:app_vcr/features/shared/infrastructure/services/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final purchasedTimeClassProvider =
    StateNotifierProvider<PurchasedTimeClassNotifier, PurchasedTimeClassState>(
        (ref) {
  final purchasedRepository = PurchasedRepositoryImpl();
  final keyValueStorageService = KeyValueStorageServiceImpl();

  return PurchasedTimeClassNotifier(
    purchasedRepository: purchasedRepository,
    keyValueStorageService: keyValueStorageService,
  );
});

class PurchasedTimeClassNotifier
    extends StateNotifier<PurchasedTimeClassState> {
  final PurchasedRepository purchasedRepository;
  final KeyValueStorageService keyValueStorageService;

  PurchasedTimeClassNotifier({
    required this.purchasedRepository,
    required this.keyValueStorageService,
  }) : super(PurchasedTimeClassState());

  Future<void> getTimeClassPurchased(
    String courseId,
    String classId,
  ) async {
    try {
      // Obtiene el token del almacenamiento
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoadingTimeClass: true);
      final timeClassResponse = await purchasedRepository.getTimeClassPurchased(
          token, courseId, classId);

      state = state.copyWith(
        timeClass: timeClassResponse,
        isLoadingTimeClass: false,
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
      state = PurchasedTimeClassState(
        timeClass: null,
        isLoadingTimeClass: false,
        errorMessage: errorMessage ?? "",
      );
    } catch (e) {
      throw Exception();
    }
  }
}

class PurchasedTimeClassState {
  final double? timeClass;
  final bool isLoadingTimeClass;
  final String errorMessage;

  PurchasedTimeClassState({
    this.timeClass,
    this.isLoadingTimeClass = false,
    this.errorMessage = "",
  });

  PurchasedTimeClassState copyWith({
    double? timeClass,
    bool? isLoadingTimeClass,
    String? errorMessage,
  }) =>
      PurchasedTimeClassState(
        timeClass: timeClass ?? this.timeClass,
        isLoadingTimeClass: isLoadingTimeClass ?? this.isLoadingTimeClass,
        errorMessage: errorMessage ?? this.errorMessage,
      );
}
