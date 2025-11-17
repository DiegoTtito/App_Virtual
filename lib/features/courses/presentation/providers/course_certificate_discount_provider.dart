import 'package:app_vcr/features/courses/domain/domain.dart';
import 'package:app_vcr/features/courses/infrastructure/infrastructure.dart';
import 'package:app_vcr/features/shared/infrastructure/errors/custom_error.dart';
import 'package:app_vcr/features/shared/infrastructure/services/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final courseCertificateDiscountProvider = StateNotifierProvider<
    CourseCertificateDiscountNotifier, CourseCertificateDiscountState>((ref) {
  final coursesRepository = CoursesRepositoryImpl();
  final keyValueStorageService = KeyValueStorageServiceImpl();

  return CourseCertificateDiscountNotifier(
    coursesRepository: coursesRepository,
    keyValueStorageService: keyValueStorageService,
  );
});

class CourseCertificateDiscountNotifier
    extends StateNotifier<CourseCertificateDiscountState> {
  final CoursesRepository coursesRepository;
  final KeyValueStorageService keyValueStorageService;

  CourseCertificateDiscountNotifier({
    required this.coursesRepository,
    required this.keyValueStorageService,
  }) : super(CourseCertificateDiscountState());

  Future<void> getCertificateCourse() async {
    try {
      // Obtiene el token del almacenamiento
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoadingCertificateDiscount: true);
      final certificateDiscountResponse =
          await coursesRepository.getCertificateDiscount(token);

      state = state.copyWith(
        discount: certificateDiscountResponse,
        isLoadingCertificateDiscount: false,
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
      state = CourseCertificateDiscountState(
        discount: null,
        isLoadingCertificateDiscount: false,
        errorMessage: errorMessage ?? "",
      );
    } catch (e) {
      throw Exception();
    }
  }
}

class CourseCertificateDiscountState {
  final double? discount;
  final bool isLoadingCertificateDiscount;
  final String errorMessage;

  CourseCertificateDiscountState({
    this.discount,
    this.isLoadingCertificateDiscount = false,
    this.errorMessage = "",
  });

  CourseCertificateDiscountState copyWith({
    double? discount,
    bool? isLoadingCertificateDiscount,
    String? errorMessage,
  }) =>
      CourseCertificateDiscountState(
        discount: discount ?? this.discount,
        isLoadingCertificateDiscount:
            isLoadingCertificateDiscount ?? this.isLoadingCertificateDiscount,
        errorMessage: errorMessage ?? this.errorMessage,
      );
}
