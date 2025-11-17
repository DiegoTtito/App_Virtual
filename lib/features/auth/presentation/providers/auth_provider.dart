import 'package:app_vcr/features/auth/domain/domain.dart';
import 'package:app_vcr/features/shared/infrastructure/errors/custom_error.dart';
import 'package:app_vcr/features/auth/infrastructure/repositories/auth_repository_impl.dart';
import 'package:app_vcr/features/shared/infrastructure/services/services.dart';
import 'package:app_vcr/features/user/domain/domain.dart';
import 'package:app_vcr/features/video/infrastructure/models/generate_video_thumbnail.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

final userPhotoProvider = StateProvider<String>((ref) {
  return "";
});

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final authRepository = AuthRepositoryImpl();
  final keyValueStorageService = KeyValueStorageServiceImpl();

  return AuthNotifier(
    authRepository: authRepository,
    keyValueStorageService: keyValueStorageService,
  );
});

class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository authRepository;
  final KeyValueStorageService keyValueStorageService;

  AuthNotifier({
    required this.authRepository,
    required this.keyValueStorageService,
  }) : super(AuthState()) {
    checkAuthStatus();
  }

  Future<bool> loginUser(String username, String password) async {
    try {
      final usuario = await authRepository.login(username, password);

      if (usuario.id == -1) {
        //logout("Usuario o contraseña incorrectos");
        return false;
      }

      if (usuario.roles.isEmpty) {
        logout("Su cuenta no tiene un rol asociado, contacte con soporte.");
        return false;
      }
      await _saveToken(usuario);
      //save user in memory
      await _saveUserDetails(usuario);
      setLoggedUser(usuario);

      return true;
    } on CustomError catch (e) {
      logout(e.message);
      return false;
    } catch (e) {
      logout("Error no controlado");
      return false;
    }
  }

  Future<void> _saveUserDetails(UserEntity usuario) async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = jsonEncode(usuario.toJson());
    await prefs.setString('loggedInUser', userJson);
    await keyValueStorageService.setKeyValue<String>(
      "token",
      usuario.token.toString(),
    );
  }

  Future<bool> authenticateUserFromPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString('loggedInUser');

    if (userJson == null) {
      return false;
    }

    try {
      final userMap = jsonDecode(userJson) as Map<String, dynamic>;
      final usuario = UserEntity.fromJson(userMap);

      setLoggedUser(usuario);

      return true;
    } catch (e) {
      await prefs.remove('loggedInUser');
      await keyValueStorageService.removeKey("token");
      return false;
    }
  }

  Future<void> logoutUser() async {
    try {
      await Future.delayed(const Duration(seconds: 2));
      final token = await keyValueStorageService.getValue<String>("token");

      await keyValueStorageService.removeKey("token");
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('loggedInUser');

      state = state.copyWith(
        authStatus: AuthStatus.notAuthenticated,
        user: null,
        errorMessage: "",
      );

      if (token == null) return logout();
      await authRepository.logout(token);
    } on CustomError catch (e) {
      logout(e.message);
    } catch (e) {
      logout("Error no controlado");
    }
  }

  Future<void> checkAuthStatus() async {
    try {
      await Future.delayed(const Duration(seconds: 2));

      if (await authenticateUserFromPreferences()) {
        state = state.copyWith(
          authStatus: AuthStatus.authenticated,
        );
      } else {
        state = state.copyWith(
          authStatus: AuthStatus.notAuthenticated,
        );
      }
    } on CustomError catch (e) {
      logout(e.message);
    } catch (e) {
      logout("Error no controlado");
    }
  }

  Future<void> _saveToken(UserEntity usuario) async {
    await keyValueStorageService.setKeyValue<String>(
      "token",
      usuario.token.toString(),
    );
  }

  void setLoggedUser(UserEntity usuario) {
    state = state.copyWith(
      user: usuario,
      authStatus: AuthStatus.authenticated,
      errorMessage: "",
    );
  }

  Future<void> logout([String? errorMessage]) async {
    try {
      if (!mounted) return;
      await keyValueStorageService.removeKey("token");

      state = state.copyWith(
        authStatus: AuthStatus.notAuthenticated,
        user: null,
        errorMessage: errorMessage ?? "",
      );
    } catch (e) {
      throw Exception();
    }
  }

  Future<bool> updateUser(var json) async {
    try {
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) {
        logout();
        return false;
      }

      json["id"] = state.user!.id;

      final userUpdated = await authRepository.updateuser(json, token);

      if (userUpdated) {
        state = state.copyWith(
            user: state.user!.copyWith(
          name: json["name"],
          nroDocument: json["nro_document"],
          idDocumentType: json["id_document_type"],
          phone: json["phone"],
          email: json["email"],
        ));

        return true;
      } else {
        return false;
      }
    } catch (e) {
      throw Exception();
    }
  }

  //updateUserPassword

  Future<String> updatePassword(
      String currentPassword, String newPassword) async {
    try {
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) return "No se pudo actualizar la contraseña";

      final response = await authRepository.updatePassword(
        currentPassword,
        newPassword,
        token,
      );

      return response;
    } catch (e) {
      return "No se pudo actualizar la contraseña";
    }
  }

  Future<bool> updateProfileImage(String imagePath) async {
    try {
      final token = await keyValueStorageService.getValue<String>("token");
      if (token == null) {
        logout();
        return false;
      }

      final response =
          await authRepository.updateProfileImage(token, imagePath);

      return response;
    } catch (e) {
      return false;
    }
  }
}

enum AuthStatus { checking, authenticated, notAuthenticated }

class AuthState {
  final AuthStatus authStatus;
  final UserEntity? user;
  final String errorMessage;

  AuthState({
    this.authStatus = AuthStatus.checking,
    this.user,
    this.errorMessage = "",
  });

  AuthState copyWith({
    AuthStatus? authStatus,
    UserEntity? user,
    String? errorMessage,
  }) =>
      AuthState(
        authStatus: authStatus ?? this.authStatus,
        user: user ?? this.user,
        errorMessage: errorMessage ?? this.errorMessage,
      );
}
