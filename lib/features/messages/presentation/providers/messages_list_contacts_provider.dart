import 'package:app_vcr/features/messages/domain/domain.dart';
import 'package:app_vcr/features/messages/infrastructure/infrastructure.dart';
import 'package:app_vcr/features/shared/infrastructure/errors/custom_error.dart';
import 'package:app_vcr/features/shared/infrastructure/services/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final messagesListContactsProvider = StateNotifierProvider<
    MessagesListContactsNotifier, MessagesListContactsState>((ref) {
  final messagesRepository = MessagesRepositoryImpl();
  final keyValueStorageService = KeyValueStorageServiceImpl();

  return MessagesListContactsNotifier(
    messagesRepository: messagesRepository,
    keyValueStorageService: keyValueStorageService,
  );
});

class MessagesListContactsNotifier
    extends StateNotifier<MessagesListContactsState> {
  final MessagesRepository messagesRepository;
  final KeyValueStorageService keyValueStorageService;

  MessagesListContactsNotifier({
    required this.messagesRepository,
    required this.keyValueStorageService,
  }) : super(MessagesListContactsState());

  Future<void> getListContactsMsg(String userId) async {
    try {
      // Obtiene el token del almacenamiento
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoading: true);
      final messagesContacts =
          await messagesRepository.getListContactsMessages(token, userId);

      state = state.copyWith(
        messagesContacts: messagesContacts,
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
      state = MessagesListContactsState(
        messagesContacts: null,
        isLoading: false,
        errorMessage: errorMessage ?? "",
      );
    } catch (e) {
      throw Exception();
    }
  }
}

class MessagesListContactsState {
  final List<LastMessagesResponse>? messagesContacts;
  final bool isLoading;
  final String errorMessage;

  MessagesListContactsState({
    this.messagesContacts,
    this.isLoading = false,
    this.errorMessage = "",
  });

  MessagesListContactsState copyWith({
    List<LastMessagesResponse>? messagesContacts,
    bool? isLoading,
    String? errorMessage,
  }) =>
      MessagesListContactsState(
        messagesContacts: messagesContacts ?? this.messagesContacts,
        isLoading: isLoading ?? this.isLoading,
        errorMessage: errorMessage ?? this.errorMessage,
      );
}
