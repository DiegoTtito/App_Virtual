import 'package:app_vcr/features/comments/domain/domain.dart';
import 'package:app_vcr/features/comments/infrastructure/infrastructure.dart';
import 'package:app_vcr/features/shared/infrastructure/errors/custom_error.dart';
import 'package:app_vcr/features/shared/infrastructure/services/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final commentSendProvider =
    StateNotifierProvider<CommentSendNotifier, CommentSendState>((ref) {
  final commentRepository = CommentRepositoryImpl();
  final keyValueStorageService = KeyValueStorageServiceImpl();

  return CommentSendNotifier(
    commentRepository: commentRepository,
    keyValueStorageService: keyValueStorageService,
  );
});

class CommentSendNotifier extends StateNotifier<CommentSendState> {
  final CommentRepository commentRepository;
  final KeyValueStorageService keyValueStorageService;

  CommentSendNotifier({
    required this.commentRepository,
    required this.keyValueStorageService,
  }) : super(CommentSendState());

  Future<void> sendCommentClass(
    String emisorId,
    String receptorId,
    String classId,
    String comment,
  ) async {
    try {
      // Obtiene el token del almacenamiento
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoadingSend: true);
      final sendResponse = await commentRepository.sendCommentClass(
        token,
        emisorId,
        receptorId,
        classId,
        comment,
      );

      state = state.copyWith(
        sendResponse: sendResponse,
        isLoadingSend: false,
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
      state = CommentSendState(
        sendResponse: null,
        isLoadingSend: false,
        errorMessage: errorMessage ?? "",
      );
    } catch (e) {
      throw Exception();
    }
  }
}

class CommentSendState {
  final String? sendResponse;
  final bool isLoadingSend;
  final String errorMessage;

  CommentSendState({
    this.sendResponse,
    this.isLoadingSend = false,
    this.errorMessage = "",
  });

  CommentSendState copyWith({
    String? sendResponse,
    bool? isLoadingSend,
    String? errorMessage,
  }) =>
      CommentSendState(
        sendResponse: sendResponse ?? this.sendResponse,
        isLoadingSend: isLoadingSend ?? this.isLoadingSend,
        errorMessage: errorMessage ?? this.errorMessage,
      );
}

// Provider to manage the current content in the text field
final commentTextProvider = StateProvider<String>((ref) => "");
