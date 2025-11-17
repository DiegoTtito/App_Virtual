import 'package:app_vcr/features/purchased/domain/domain.dart';
import 'package:app_vcr/features/purchased/infrastructure/infrastructure.dart';
import 'package:app_vcr/features/shared/infrastructure/errors/custom_error.dart';
import 'package:app_vcr/features/shared/infrastructure/services/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final purchasedClassSeenProvider =
    StateNotifierProvider<PurchasedClassSeenNotifier, PurchasedClassSeenState>(
        (ref) {
  final purchasedRepository = PurchasedRepositoryImpl();
  final keyValueStorageService = KeyValueStorageServiceImpl();

  return PurchasedClassSeenNotifier(
    purchasedRepository: purchasedRepository,
    keyValueStorageService: keyValueStorageService,
  );
});

class PurchasedClassSeenNotifier
    extends StateNotifier<PurchasedClassSeenState> {
  final PurchasedRepository purchasedRepository;
  final KeyValueStorageService keyValueStorageService;

  PurchasedClassSeenNotifier({
    required this.purchasedRepository,
    required this.keyValueStorageService,
  }) : super(PurchasedClassSeenState());

  Future<void> saveVideoClassPurchased(
    String courseId,
    String classId,
    double displayTime,
  ) async {
    try {
      // Obtiene el token del almacenamiento
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoadingSaveClass: true);
      final saveClassResponse = await purchasedRepository
          .saveClassSeenPurchased(token, courseId, classId, displayTime);

      state = state.copyWith(
        classSeen: saveClassResponse,
        isLoadingSaveClass: false,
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
      state = PurchasedClassSeenState(
        classSeen: null,
        isLoadingSaveClass: false,
        errorMessage: errorMessage ?? "",
      );
    } catch (e) {
      throw Exception();
    }
  }
}

class PurchasedClassSeenState {
  final ClassSeenEntity? classSeen;
  final bool isLoadingSaveClass;
  final String errorMessage;

  PurchasedClassSeenState({
    this.classSeen,
    this.isLoadingSaveClass = false,
    this.errorMessage = "",
  });

  PurchasedClassSeenState copyWith({
    ClassSeenEntity? classSeen,
    bool? isLoadingSaveClass,
    String? errorMessage,
  }) =>
      PurchasedClassSeenState(
        classSeen: classSeen ?? this.classSeen,
        isLoadingSaveClass: isLoadingSaveClass ?? this.isLoadingSaveClass,
        errorMessage: errorMessage ?? this.errorMessage,
      );
}
