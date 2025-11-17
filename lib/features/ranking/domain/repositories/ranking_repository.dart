import 'package:app_vcr/features/ranking/domain/entities/ranking_entity.dart';

abstract class RankingRepository {
  Future<List<RankingEntity>> getRanking(String token, String courseId);
}
