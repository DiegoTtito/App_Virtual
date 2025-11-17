import 'package:app_vcr/features/courses/domain/domain.dart';
import 'package:app_vcr/features/courses/domain/entities/dynamic_game_entity.dart';
import 'package:app_vcr/features/courses/infrastructure/infrastructure.dart';

class CoursesDinamicaRepositoryImpl extends CoursesDinamicaRepository {
  final CoursesDinamicaDatasource datasource;

  CoursesDinamicaRepositoryImpl({CoursesDinamicaDatasource? datasource})
      : datasource = datasource ?? CoursesDinamicaDatasourceImpl();

  @override
  Future<List<DinamicaEntity>> getListDinamica(String token, String courseId) {
    return datasource.getListDinamica(token, courseId);
  }

  @override
  Future<DynamicGameEntity> getDynamicGame(String token, String gameId) {
    return datasource.getDynamicGame(token, gameId);
  }

  @override
  Future postDynamicGameScore(String token, data) {
    return datasource.postDynamicGameScore(token, data);
  }
  
  @override
  Future getActiveDynamics(String token, String gameFor, String classId) {
    return datasource.getActiveDynamics(token, gameFor, classId);
  }
}
