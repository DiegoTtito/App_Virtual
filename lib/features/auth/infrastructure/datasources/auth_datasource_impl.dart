import 'dart:convert';
import 'dart:io';
import 'package:app_vcr/features/user/domain/domain.dart';
import 'package:dio/dio.dart';
import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/auth/domain/domain.dart';
import 'package:app_vcr/features/auth/infrastructure/infrastructure.dart';
import 'package:flutter/material.dart';

class AuthDatasourceImpl extends AuthDatasource {
  final dio = Dio(BaseOptions(baseUrl: Environment.apiRest));

  @override
  Future<UserEntity> login(String username, String password) async {
    try {
      final authData = {
        "username": username,
        "password": password,
      };

      final response =
          await dio.post("/auth/login", data: json.encode(authData));

      if (response.statusCode == 401) {
        print("Acceso denegado: Usuario o contraseña incorrectos");
        throw Exception("Usuario o contraseña incorrectos");
      }

      final loginResponse = _jsonToLogin(response.data);
      UserEntity usuarioEntity =
          LoginMapper.loginJsonToUsuarioEntity(loginResponse);
      return usuarioEntity;
    } on DioException catch (dioError) {
      // Aquí puedes verificar el tipo de error (e.g., error de conexión, respuesta no exitosa, etc.)
      if (dioError.response != null && dioError.response!.statusCode == 401) {
        return UserEntity.empty();
      } else {
        // Puedes manejar otros errores de `Dio` aquí
        print("Error de red o del servidor: ${dioError.message}");
        throw Exception("Error de red o del servidor: ${dioError.message}");
      }
    } catch (e) {
      // Otros errores no específicos de Dio
      print("Error inesperado: $e");
      throw Exception("Error inesperado: $e");
    }
  }

  @override
  Future<UserEntity> loginForUpdateUser(
      String username, String password) async {
    try {
      final authData = {
        "username": username,
        "password": password,
      };

      final response =
          await dio.post("/auth/login", data: json.encode(authData));
      final loginResponse = _jsonToLogin(response.data);
      UserEntity usuarioEntity =
          LoginMapper.loginJsonToUsuarioEntity(loginResponse);
      return usuarioEntity;
    } catch (e) {
      throw handleError(e);
    }
  }

  @override
  Future<void> logout(String token) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";
      await dio.post("/auth/logout");
    } catch (e) {
      throw handleError(e);
    }
  }

  LoginResponse _jsonToLogin(Map<String, dynamic> json) {
    final loginResponse = LoginResponse.fromJson(json);
    return loginResponse;
  }

  @override
  Future<bool> updateuser(var userUpdate, String token) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      final response =
          await dio.post("/user/update", data: json.encode(userUpdate));

      if (response.statusCode == 200) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      throw handleError(e);
    }
  }

  @override
  Future<String> updatePassword(
      String currentPassword, String newPassword, String token) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      final response = await dio.post("/profile/change-pass",
          data: json.encode({
            "actual_pass": currentPassword,
            "new_pass": newPassword,
            "repeat_pass": newPassword
          }));

      return response.data;
    } catch (e) {
      throw handleError(e);
    }
  }

  @override
  Future<bool> updateProfileImage(String token, String imagePath) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";
      dio.options.headers["Content-Type"] = "multipart/form-data";

      File imageFile = File(imagePath);

      FormData formData = FormData.fromMap({
        "user-photo": await MultipartFile.fromFile(imageFile.path,
            filename: "profile_photo.jpg"),
      });

      final response = await dio.post("/profile/upload-photo", data: formData);

      if (response.statusCode == 200) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      throw handleError(e);
    }
  }
}
