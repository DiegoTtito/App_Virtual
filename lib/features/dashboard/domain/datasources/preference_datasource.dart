import 'package:app_vcr/features/dashboard/domain/entities/achievement_entity.dart';
import 'package:app_vcr/features/dashboard/domain/entities/preference_entity.dart';

abstract class PreferenceDatasource {
  Future<List<PreferenceEntity>> getPreferences(String token);
  Future<List<PreferenceEntity>> getCategories(String token);
  Future<List<AchievementEntity>> getAchievements(String token);
  
}
