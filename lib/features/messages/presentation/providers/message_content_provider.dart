import 'package:app_vcr/features/messages/domain/domain.dart';
import 'package:app_vcr/features/messages/infrastructure/infrastructure.dart';
import 'package:app_vcr/features/shared/infrastructure/errors/custom_error.dart';
import 'package:app_vcr/features/shared/infrastructure/services/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final messageContentProvider =
    StateNotifierProvider<MessageContentNotifier, MessageContentState>((ref) {
  final messagesRepository = MessagesRepositoryImpl();
  final keyValueStorageService = KeyValueStorageServiceImpl();

  return MessageContentNotifier(
    messagesRepository: messagesRepository,
    keyValueStorageService: keyValueStorageService,
  );
});

class MessageContentNotifier extends StateNotifier<MessageContentState> {
  final MessagesRepository messagesRepository;
  final KeyValueStorageService keyValueStorageService;

  MessageContentNotifier({
    required this.messagesRepository,
    required this.keyValueStorageService,
  }) : super(MessageContentState());

  Future<void> getMessagesContent(String tramitterId, String receiverId) async {
    try {
      // Obtiene el token del almacenamiento
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoading: true);
      final messages = await messagesRepository.getMessagesContent(
          token, tramitterId, receiverId);

      state = state.copyWith(
        messages: messages,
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
      state = MessageContentState(
        messages: null,
        isLoading: false,
        errorMessage: errorMessage ?? "",
      );
    } catch (e) {
      throw Exception();
    }
  }
}

class MessageContentState {
  final List<MessageEntity>? messages;
  final bool isLoading;
  final String errorMessage;

  MessageContentState({
    this.messages,
    this.isLoading = false,
    this.errorMessage = "",
  });

  MessageContentState copyWith({
    List<MessageEntity>? messages,
    bool? isLoading,
    String? errorMessage,
  }) =>
      MessageContentState(
        messages: messages ?? this.messages,
        isLoading: isLoading ?? this.isLoading,
        errorMessage: errorMessage ?? this.errorMessage,
      );
}
