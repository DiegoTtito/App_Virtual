import 'package:formz/formz.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_vcr/features/auth/infrastructure/infrastructure.dart';
import 'package:app_vcr/features/auth/presentation/providers/providers.dart';

//StateNotifierProvider
final loginFormProvider =
    StateNotifierProvider.autoDispose<LoginFormNotifier, LoginFormState>((ref) {
  final loginUserCallback = ref.watch(authProvider.notifier).loginUser;
  return LoginFormNotifier(
    loginUserCallback: loginUserCallback,
    ref: ref,
  );
});

//Notifier

class LoginFormNotifier extends StateNotifier<LoginFormState> {
  Function(String, String) loginUserCallback;
  Ref ref;
  LoginFormNotifier({
    required this.loginUserCallback,
    required this.ref,
  }) : super(LoginFormState());

  void logout() {
    state = state.copyWith(
        username: const Username.pure(),
        password: const Password.pure(),
        isValid: false,
        isFormPosted: false,
        isPosting: false);
  }

  onUsernameChange(String value) {
    final newUsername = Username.dirty(value);
    state = state.copyWith(
      username: newUsername,
      isValid: Formz.validate([newUsername, state.password]),
    );
  }

  onPasswordChange(String value) {
    final newPassword = Password.dirty(value);
    state = state.copyWith(
      password: newPassword,
      isValid: Formz.validate([newPassword, state.username]),
    );
  }

  onFormSubmit() async {
    _touchEveryField();
    if (!state.isValid) return;
    state = state.copyWith(isPosting: true);
    final isLogin =
        await loginUserCallback(state.username.value, state.password.value);
    state = state.copyWith(isPosting: false);
    if (!isLogin) return false;
  }

  _touchEveryField() {
    final username = Username.dirty(state.username.value);
    final password = Password.dirty(state.password.value);
    state = state.copyWith(
      isFormPosted: true,
      username: username,
      password: password,
    );
  }
}

//State

class LoginFormState {
  final bool isPosting;
  final bool isFormPosted;
  final bool isValid;
  final Username username;
  final Password password;

  LoginFormState({
    this.isPosting = false,
    this.isFormPosted = false,
    this.isValid = false,
    this.username = const Username.pure(),
    this.password = const Password.pure(),
  });

  LoginFormState copyWith({
    bool? isPosting,
    bool? isFormPosted,
    bool? isValid,
    bool? isTerminosCondiciones,
    Username? username,
    Password? password,
  }) =>
      LoginFormState(
        isPosting: isPosting ?? this.isPosting,
        isFormPosted: isFormPosted ?? this.isFormPosted,
        isValid: isValid ?? this.isValid,
        username: username ?? this.username,
        password: password ?? this.password,
      );

  @override
  String toString() {
    return """
    LoginFormState:
      isPosting: $isPosting
      isFormPosted: $isFormPosted
      isValid: $isValid
      username: $username
      password: $password
""";
  }
}
