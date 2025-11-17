import 'package:app_vcr/config/constants/env.dart';
import 'package:app_vcr/config/helper/handle_error.dart';
import 'package:app_vcr/features/dashboard/domain/datasources/preference_datasource.dart';
import 'package:app_vcr/features/dashboard/domain/entities/achievement_entity.dart';
import 'package:app_vcr/features/dashboard/domain/entities/preference_entity.dart';
import 'package:dio/dio.dart';

class PreferenceDatasourceImpl implements PreferenceDatasource {
  final dio = Dio(BaseOptions(baseUrl: Environment.apiRest));

  @override
  Future<List<PreferenceEntity>> getPreferences(String token) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      final response = await dio.get("/preferences/show-preferences");

      if (response.statusCode == 200) {
        final preferences = response.data['data']
            .map<PreferenceEntity>(
                (preference) => PreferenceEntity.fromJson(preference))
            .toList();
        return preferences;
      } else {
        throw Exception(response.data['message']);
      }
    } catch (e) {
      throw handleError(e);
    }
  }

  @override
  Future<List<PreferenceEntity>> getCategories(String token) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      final response = await dio.get("/category/list");

      if (response.statusCode == 200) {
        final categories = response.data['data']
            .map<PreferenceEntity>(
                (category) => PreferenceEntity.fromJson(category))
            .toList();
        return categories;
      } else {
        throw Exception(response.data['message']);
      }
    } catch (e) {
      throw handleError(e);
    }
  }

  @override
  Future<List<AchievementEntity>> getAchievements(String token) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";
      final response = await dio.get("/badges/my-progress");

      if (response.statusCode == 200) {
        final achievements = response.data
            .map<AchievementEntity>(
                (achievement) => AchievementEntity.fromJson(achievement))
            .toList();
        return achievements;
      } else {
        throw Exception(response.data['message']);
      }
    } catch (e) {
      throw handleError(e);
    }
  }
}
