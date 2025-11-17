import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_vcr/features/user/domain/domain.dart';
import 'package:app_vcr/features/user/infrastructure/infrastructure.dart';
import 'package:app_vcr/features/shared/infrastructure/errors/custom_error.dart';
import 'package:app_vcr/features/shared/infrastructure/services/services.dart';

final userDataProvider =
    StateNotifierProvider<UserdataNotifier, UserDataState>((ref) {
  final userRepository = UserRepositoryImpl();
  final keyValueStorageService = KeyValueStorageServiceImpl();

  return UserdataNotifier(
    userRepository: userRepository,
    keyValueStorageService: keyValueStorageService,
  );
});

class UserdataNotifier extends StateNotifier<UserDataState> {
  final UserRepository userRepository;
  final KeyValueStorageService keyValueStorageService;

  UserdataNotifier({
    required this.userRepository,
    required this.keyValueStorageService,
  }) : super(UserDataState());

  Future<void> getDataUser(String userId) async {
    try {
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return logout("Token no encontrado.");

      state = state.copyWith(isLoadingUser: true);
      final user = await userRepository.getDataUser(token, userId);

      state = state.copyWith(
        user: user,
        isLoadingUser: false,
        errorMessage: "",
      );
    } on CustomError catch (e) {
      logout(e.message);
    } catch (e) {
      logout("Error no controlado");
    }
  }

  Future<double> getUserWallet(String userId) async {
    try {
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return 0;

      state = state.copyWith(isLoadingUserWallet: true);
      final wallet = await userRepository.getUserWallet(token, userId);

      state = state.copyWith(
        wallet: wallet,
        isLoadingUserWallet: false,
        errorMessage: "",
      );

      return wallet;
    } on CustomError catch (e) {
      logout(e.message);
      return 0;
    } catch (e) {
      logout("Error no controlado");
      return 0;
    }
  }

  Future<void> logout([String? errorMessage]) async {
    try {
      state = UserDataState(
        user: null,
        isLoadingUser: false,
        errorMessage: errorMessage ?? "",
      );
    } catch (e) {
      throw Exception();
    }
  }
}

class UserDataState {
  final UserEntity? user;
  final double? wallet;
  final bool isLoadingUser;
  final String errorMessage;
  final bool isLoadingUserWallet;

  UserDataState({
    this.user,
    this.isLoadingUser = false,
    this.errorMessage = "",
    this.wallet = 0,
    this.isLoadingUserWallet = false,
  });

  UserDataState copyWith({
    UserEntity? user,
    bool? isLoadingUser,
    String? errorMessage,
    double? wallet,
    bool? isLoadingUserWallet,
  }) =>
      UserDataState(
        user: user ?? this.user,
        isLoadingUser: isLoadingUser ?? this.isLoadingUser,
        errorMessage: errorMessage ?? this.errorMessage,
        wallet: wallet ?? this.wallet,
        isLoadingUserWallet: isLoadingUserWallet ?? this.isLoadingUserWallet,
      );
}
