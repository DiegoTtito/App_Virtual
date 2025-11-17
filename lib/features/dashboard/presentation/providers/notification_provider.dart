
import 'package:app_vcr/features/dashboard/domain/domain.dart';
import 'package:app_vcr/features/dashboard/infrastructure/infrasctructure.dart';
import 'package:app_vcr/features/shared/infrastructure/errors/custom_error.dart';
import 'package:app_vcr/features/shared/infrastructure/services/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


final notificationCountProvider = StateProvider((ref) => 0);


final notificationsProvider =
    StateNotifierProvider<NotificationsNotifier, NotificationsState>((ref) {
  final notificationsRepository = NotificationsRepositoryImpl();
  final keyValueStorageService = KeyValueStorageServiceImpl();

  return NotificationsNotifier(
    notificationsRepository: notificationsRepository,
    keyValueStorageService: keyValueStorageService,
  );
});

class NotificationsNotifier extends StateNotifier<NotificationsState> {
  final NotificationRepository notificationsRepository;
  final KeyValueStorageService keyValueStorageService;

  NotificationsNotifier({
    required this.notificationsRepository,
    required this.keyValueStorageService,
  }) : super(NotificationsState());

  Future<void> getNotifications() async {
    try {
      // Obtiene el token del almacenamiento
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoading: true);
      final notifications = await notificationsRepository.getNotifications(token);

      state = state.copyWith(
        notifications: notifications,
        isLoading: false,
        errorMessage: "",
      );
    } on CustomError catch (e) {
      print("NOTIFICAIONESSSSSSSSSSSS ${e.message}");
      logout(e.message);
    } catch (e) {
      logout("Error no controlado");
    }
  }

  Future<void> logout([String? errorMessage]) async {
    try {
      state = NotificationsState(
        notifications: null,
        isLoading: false,
        errorMessage: errorMessage ?? "",
      );
    } catch (e) {
      throw Exception();
    }
  }
}

class NotificationsState {
  final List<NotificationEntity>? notifications;
  final bool isLoading;
  final String errorMessage;

  NotificationsState({
    this.notifications,
    this.isLoading = false,
    this.errorMessage = "",
  });

  NotificationsState copyWith({
    List<NotificationEntity>? notifications,
    bool? isLoading,
    String? errorMessage,
  }) =>
      NotificationsState(
        notifications: notifications ?? this.notifications,
        isLoading: isLoading ?? this.isLoading,
        errorMessage: errorMessage ?? this.errorMessage,
      );
}
