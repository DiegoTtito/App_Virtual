import 'package:app_vcr/features/courses/domain/domain.dart';
import 'package:app_vcr/features/courses/domain/entities/dynamic_game_entity.dart';

abstract class CoursesDinamicaRepository {
  Future<List<DinamicaEntity>> getListDinamica(String token, String courseId);
  Future<DynamicGameEntity> getDynamicGame(String token, String gameId);
  Future<dynamic> postDynamicGameScore(String token, dynamic data);

  Future<dynamic> getActiveDynamics(
      String token, String gameFor, String classId);
}
