import 'package:app_vcr/features/ranking/domain/entities/ranking_entity.dart';

abstract class RankingDatasource {
  Future<List<RankingEntity>> getRanking(String token, String courseId);
}
