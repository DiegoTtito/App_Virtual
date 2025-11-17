import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/courses/domain/domain.dart';
import 'package:app_vcr/features/courses/domain/entities/dynamic_game_entity.dart';
import 'package:dio/dio.dart';

class CoursesDinamicaDatasourceImpl extends CoursesDinamicaDatasource {
  final dio = Dio(BaseOptions(baseUrl: Environment.apiRest));

  @override
  Future<List<DinamicaEntity>> getListDinamica(
      String token, String courseId) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      final response = await dio.get("/course/dinamicas/list/$courseId");
      List<DinamicaEntity> dinamicas = dinamicaEntityFromJson(response.data);
      return dinamicas;
    } catch (e) {
      throw handleError(e);
    }
  }

  @override
  Future<DynamicGameEntity> getDynamicGame(String token, String gameId) async {
    //https://crm.promolider.org/api/v1/course/game
// {game_id: 18}

    try {
      dio.options.headers["Authorization"] = "Bearer $token";
      final response =
          await dio.post("/course/game", data: {"game_id": gameId});

      if (response.statusCode == 200) {
        DynamicGameEntity dynamicGameEntity =
            DynamicGameEntity.fromJson(response.data);

        return dynamicGameEntity;
      } else {
        throw handleError(response.data);
      }
    } catch (e) {
      throw handleError(e);
    }
  }

  @override
  Future postDynamicGameScore(String token, dynamic data) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";
      final response = await dio.post("/course/game/add-points", data: data);

      if (response.statusCode == 200) {
        return response.data;
      } else {
        throw handleError(response.data);
      }
    } catch (e) {
      throw handleError(e);
    }
  }

  @override
  Future getActiveDynamics(String token, String gameFor, String classId) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";
      final response = await dio.post("/course/game/active", data: {
        "game_for": gameFor,
        "id_type": classId,
      });

      if (response.statusCode == 200) {
        
        return response.data;
      } else {
        throw handleError(response.data);
      }
    } catch (e) {
      throw handleError(e);
    }
  }
}
