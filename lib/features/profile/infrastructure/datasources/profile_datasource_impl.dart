import 'dart:convert';

import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/profile/domain/domain.dart';
import 'package:app_vcr/features/user/domain/entities/user_entity.dart';
import 'package:dio/dio.dart';

class ProfileDatasourceImpl extends ProfileDatasource {
  final dio = Dio(BaseOptions(baseUrl: Environment.apiRest));

  @override
  Future<String> changePassword(
    String token,
    String currentPass,
    String newPass,
  ) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      final data = {
        "actual_pass": currentPass,
        "new_pass": newPass,
      };

      final response =
          await dio.post("/profile/change-pass", data: json.encode(data));
      String message = response.data;
      return message;
    } catch (e) {
      throw handleError(e);
    }
  }

  @override
  Future<UserEntity> getProfileInfo(String token) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      final response = await dio.post("/profile/info");
      UserEntity userEntity = response.data;
      return userEntity;
    } catch (e) {
      throw handleError(e);
    }
  }
}
