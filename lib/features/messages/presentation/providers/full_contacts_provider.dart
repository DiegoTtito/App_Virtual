import 'package:app_vcr/features/messages/domain/domain.dart';
import 'package:app_vcr/features/messages/infrastructure/infrastructure.dart';
import 'package:app_vcr/features/shared/infrastructure/errors/custom_error.dart';
import 'package:app_vcr/features/shared/infrastructure/services/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final listMessagesProvider = StateNotifierProvider<
    ListMessagesNotifier, ListMessagesState>((ref) {
  final messagesRepository = MessagesRepositoryImpl();
  final keyValueStorageService = KeyValueStorageServiceImpl();

  return ListMessagesNotifier(
    messagesRepository: messagesRepository,
    keyValueStorageService: keyValueStorageService,
  );
});

class ListMessagesNotifier
    extends StateNotifier<ListMessagesState> {
  final MessagesRepository messagesRepository;
  final KeyValueStorageService keyValueStorageService;

  ListMessagesNotifier({
    required this.messagesRepository,
    required this.keyValueStorageService,
  }) : super(ListMessagesState());

  Future<void> getListMsg() async {
    try {
      // Obtiene el token del almacenamiento
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoading: true);
      final messagesContacts =
          await messagesRepository.getListMessages(token);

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
      state = ListMessagesState(
        messagesContacts: null,
        isLoading: false,
        errorMessage: errorMessage ?? "",
      );
    } catch (e) {
      throw Exception();
    }
  }
}

class ListMessagesState {
  final List<ContactsMessagesResponse>? messagesContacts;
  final bool isLoading;
  final String errorMessage;

  ListMessagesState({
    this.messagesContacts,
    this.isLoading = false,
    this.errorMessage = "",
  });

  ListMessagesState copyWith({
    List<ContactsMessagesResponse>? messagesContacts,
    bool? isLoading,
    String? errorMessage,
  }) =>
      ListMessagesState(
        messagesContacts: messagesContacts ?? this.messagesContacts,
        isLoading: isLoading ?? this.isLoading,
        errorMessage: errorMessage ?? this.errorMessage,
      );
}
