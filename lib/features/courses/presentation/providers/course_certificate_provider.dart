import 'package:app_vcr/features/courses/domain/domain.dart';
import 'package:app_vcr/features/courses/infrastructure/infrastructure.dart';
import 'package:app_vcr/features/shared/infrastructure/errors/custom_error.dart';
import 'package:app_vcr/features/shared/infrastructure/services/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final courseCertificateProvider =
    StateNotifierProvider<CourseCertificateNotifier, CourseCertificateState>(
        (ref) {
  final coursesRepository = CoursesRepositoryImpl();
  final keyValueStorageService = KeyValueStorageServiceImpl();

  return CourseCertificateNotifier(
    coursesRepository: coursesRepository,
    keyValueStorageService: keyValueStorageService,
  );
});

class CourseCertificateNotifier extends StateNotifier<CourseCertificateState> {
  final CoursesRepository coursesRepository;
  final KeyValueStorageService keyValueStorageService;

  CourseCertificateNotifier({
    required this.coursesRepository,
    required this.keyValueStorageService,
  }) : super(CourseCertificateState());

  Future<void> getCertificateCourse(String idCourse) async {
    try {
      // Obtiene el token del almacenamiento
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoadingCertificate: true);
      final certificateResponse =
          await coursesRepository.getCertificate(token, idCourse);

      state = state.copyWith(
        certificate: certificateResponse,
        isLoadingCertificate: false,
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
      state = CourseCertificateState(
        certificate: null,
        isLoadingCertificate: false,
        errorMessage: errorMessage ?? "",
      );
    } catch (e) {
      throw Exception();
    }
  }
}

class CourseCertificateState {
  final CertificateEntity? certificate;
  final bool isLoadingCertificate;
  final String errorMessage;

  CourseCertificateState({
    this.certificate,
    this.isLoadingCertificate = false,
    this.errorMessage = "",
  });

  CourseCertificateState copyWith({
    CertificateEntity? certificate,
    bool? isLoadingCertificate,
    String? errorMessage,
  }) =>
      CourseCertificateState(
        certificate: certificate ?? this.certificate,
        isLoadingCertificate: isLoadingCertificate ?? this.isLoadingCertificate,
        errorMessage: errorMessage ?? this.errorMessage,
      );
}
