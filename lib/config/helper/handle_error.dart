import 'dart:io';

import 'package:app_vcr/features/shared/infrastructure/errors/custom_error.dart';
import 'package:dio/dio.dart';

CustomError handleError(dynamic e) {
  if (e is DioException) {
    switch (e.response?.statusCode) {
      case 400:
        final errorMessage =
            e.response?.data["message"] ?? "Solicitud incorrecta";
        return CustomError(
          code: 400,
          message: "Error 400: $errorMessage",
        );
      case 401:
        final errorMessage = e.response?.data["message"] ?? "No autorizado";
        return CustomError(
          code: 401,
          message: "Error 401: $errorMessage",
        );
      case 404:
        final errorMessage =
            e.response?.data["message"] ?? "Contenido no encontrado";
        return CustomError(
          code: 404,
          message: "Error 404: $errorMessage",
        );
      case 500:
        final errorMessage = e.response?.data["message"] ??
            "Error en el servidor al procesar la solicitud";
        return CustomError(
          code: 500,
          message: "Error 500: $errorMessage",
        );
      case 503:
        final errorMessage = e.response?.data["message"] ??
            "Servidor temporalmente fuera de servicio";
        return CustomError(
          code: 503,
          message: "Error 503: $errorMessage",
        );
      default:
        if (e.error is HandshakeException ||
            e.error is SocketException ||
            e.type == DioExceptionType.connectionError) {
          return CustomError(message: "Fallo en la conexión a internet");
        } else {
          return CustomError(message: "Error no controlado");
        }
    }
  }
  return CustomError(message: "Error no controlado");
}
