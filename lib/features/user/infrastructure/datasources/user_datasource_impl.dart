import 'dart:convert';

import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/shared/infrastructure/models/response_ok.dart';
import 'package:app_vcr/features/user/domain/domain.dart';
import 'package:dio/dio.dart';

class UserDatasourceImpl extends UserDatasource {
  final dio = Dio(BaseOptions(baseUrl: Environment.apiRest));

  @override
  Future<String> update(
    String token,
    int userId,
    String name,
    String nroDocument,
    int idDocumentType,
    String phone,
    String email,
  ) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      final data = {
        "id": userId,
        "name": name,
        "nro_document": nroDocument,
        "id_document_type": idDocumentType,
        "phone": phone,
        "email": email,
      };

      final response = await dio.post("/user/update", data: json.encode(data));
      final updateResponse = responseOkFromJson(response.data);
      return updateResponse.message ?? "Usuario Actualizado";
    } catch (e) {
      throw handleError(e);
    }
  }

  @override
  Future<UserEntity> getDataUser(String token, String userId) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      final response = await dio.get("/user/show?id=8");
      final user = UserEntity.fromJson(response.data);
      return user;
    } catch (e) {
      throw handleError(e);
    }
  }

  @override
  Future<double> getUserWallet(String token, String userId) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      final response = await dio.get("/reports/mymovements/$userId");

      if (response.statusCode == 200) {
        final List<dynamic> movements = response.data['data'];
        // Use double for saldoTotal to avoid casting issues
        final double saldoTotal =
            movements.fold<double>(0, (previousValue, element) {
          // Ensure amount is treated as double
          final double amount = (element['amount'] as num).toDouble();
          //print("$amount ${element["reason"]}");
          if (element['type'] == 1) {
            return previousValue + amount;
          } else if (element['type'] == 0) {
            //print("$amount ${element["reason"]}");
            return previousValue - amount;
          }
          return previousValue;
        });
        //print('FSAFDS  ${double.parse(saldoTotal.toStringAsFixed(2))}');
        return double.parse(saldoTotal.toStringAsFixed(2));
      } else {
        throw Exception('Failed to load wallet amount');
      }
    } catch (e) {
      throw handleError(e);
    }
  }
}
