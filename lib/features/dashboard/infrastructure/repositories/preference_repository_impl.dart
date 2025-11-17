import 'package:app_vcr/features/dashboard/domain/datasources/preference_datasource.dart';
import 'package:app_vcr/features/dashboard/domain/entities/achievement_entity.dart';
import 'package:app_vcr/features/dashboard/domain/entities/preference_entity.dart';
import 'package:app_vcr/features/dashboard/domain/repositories/preference_repository.dart';
import 'package:app_vcr/features/dashboard/infrastructure/datasources/preference_datasource_impl.dart';

class PreferenceRepositoryImpl implements PreferenceRepository {
  PreferenceDatasource datasource;

  PreferenceRepositoryImpl({PreferenceDatasource? datasource})
      : datasource = datasource ?? PreferenceDatasourceImpl();

  @override
  Future<List<PreferenceEntity>> getPreferences(String token) {
    return datasource.getPreferences(token);
  }

  @override
  Future<List<PreferenceEntity>> getCategories(String token) {
    return datasource.getCategories(token);
  }

  @override
  Future<List<AchievementEntity>> getAchievements(String token) {
    return datasource.getAchievements(token);
  }
}
