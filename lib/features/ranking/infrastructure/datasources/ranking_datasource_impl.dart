import 'package:app_vcr/config/constants/env.dart';
import 'package:app_vcr/config/helper/handle_error.dart';
import 'package:app_vcr/features/ranking/domain/domain.dart';
import 'package:dio/dio.dart';

class RankingDatasourceImpl extends RankingDatasource {
  final dio = Dio(BaseOptions(baseUrl: Environment.apiRest));

  @override
  Future<List<RankingEntity>> getRanking(String token, String courseId) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      final response = await dio.get("/course/all-dynamics-top/$courseId");

      if (response.statusCode == 200) {
        if (response.data["topTen"] == false) return [];
        List<RankingEntity> ranking = response.data["topTen"]
            .map<RankingEntity>((ranking) => RankingEntity.fromJson(ranking))
            .toList();

        return ranking;
      } else {
        throw Exception("Error in Get Ranking Request");
      }
    } catch (e) {
      throw handleError(e);
    }
  }
}
