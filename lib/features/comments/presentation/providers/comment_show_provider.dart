import 'package:app_vcr/features/comments/domain/domain.dart';
import 'package:app_vcr/features/comments/infrastructure/infrastructure.dart';
import 'package:app_vcr/features/shared/infrastructure/errors/custom_error.dart';
import 'package:app_vcr/features/shared/infrastructure/services/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final commentShowProvider =
    StateNotifierProvider<CommentShowNotifier, CommentShowState>((ref) {
  final commentRepository = CommentRepositoryImpl();
  final keyValueStorageService = KeyValueStorageServiceImpl();

  return CommentShowNotifier(
    commentRepository: commentRepository,
    keyValueStorageService: keyValueStorageService,
  );
});

class CommentShowNotifier extends StateNotifier<CommentShowState> {
  final CommentRepository commentRepository;
  final KeyValueStorageService keyValueStorageService;

  CommentShowNotifier({
    required this.commentRepository,
    required this.keyValueStorageService,
  }) : super(CommentShowState());

  Future<void> getShowCommentsClass(String classId) async {
    try {
      print("CURRENT COMMEND ID CLASS: $classId");

      // Obtiene el token del almacenamiento
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoadingComments: true);
      final commentsResponse =
          await commentRepository.getShowCommentsClass(token, classId);

      state = state.copyWith(
        commentsClass: commentsResponse,
        isLoadingComments: false,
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
      state = CommentShowState(
        commentsClass: null,
        isLoadingComments: false,
        errorMessage: errorMessage ?? "",
      );
    } catch (e) {
      throw Exception();
    }
  }
}

class CommentShowState {
  final List<CommentClassEntity>? commentsClass;
  final bool isLoadingComments;
  final String errorMessage;

  CommentShowState({
    this.commentsClass,
    this.isLoadingComments = false,
    this.errorMessage = "",
  });

  CommentShowState copyWith({
    List<CommentClassEntity>? commentsClass,
    bool? isLoadingComments,
    String? errorMessage,
  }) =>
      CommentShowState(
        commentsClass: commentsClass ?? this.commentsClass,
        isLoadingComments: isLoadingComments ?? this.isLoadingComments,
        errorMessage: errorMessage ?? this.errorMessage,
      );
}
