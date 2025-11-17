import 'package:app_vcr/features/messages/domain/domain.dart';
import 'package:app_vcr/features/messages/infrastructure/infrastructure.dart';
import 'package:app_vcr/features/shared/infrastructure/errors/custom_error.dart';
import 'package:app_vcr/features/shared/infrastructure/services/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final messageSendProvider = StateNotifierProvider<
    MessageSendNotifier, MessageSendState>((ref) {
  final messagesRepository = MessagesRepositoryImpl();
  final keyValueStorageService = KeyValueStorageServiceImpl();

  return MessageSendNotifier(
    messagesRepository: messagesRepository,
    keyValueStorageService: keyValueStorageService,
  );
});

class MessageSendNotifier
    extends StateNotifier<MessageSendState> {
  final MessagesRepository messagesRepository;
  final KeyValueStorageService keyValueStorageService;

  MessageSendNotifier({
    required this.messagesRepository,
    required this.keyValueStorageService,
  }) : super(MessageSendState());

  Future<void> sendMsg(String message, String receiverId) async {
    try {
      // Obtiene el token del almacenamiento
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoading: true);
      final messagesResponse =
          await messagesRepository.sendMessage(token, message, receiverId);

      state = state.copyWith(
        messagesResponse: messagesResponse,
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
      state = MessageSendState(
        messagesResponse: null,
        isLoading: false,
        errorMessage: errorMessage ?? "",
      );
    } catch (e) {
      throw Exception();
    }
  }
}

class MessageSendState {
  final bool? messagesResponse;
  final bool isLoading;
  final String errorMessage;

  MessageSendState({
    this.messagesResponse,
    this.isLoading = false,
    this.errorMessage = "",
  });

  MessageSendState copyWith({
    bool? messagesResponse,
    bool? isLoading,
    String? errorMessage,
  }) =>
      MessageSendState(
        messagesResponse: messagesResponse ?? this.messagesResponse,
        isLoading: isLoading ?? this.isLoading,
        errorMessage: errorMessage ?? this.errorMessage,
      );
}
