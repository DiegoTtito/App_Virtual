import 'package:app_vcr/features/ranking/domain/datasources/ranking_datasource.dart';
import 'package:app_vcr/features/ranking/domain/entities/ranking_entity.dart';
import 'package:app_vcr/features/ranking/domain/repositories/ranking_repository.dart';
import 'package:app_vcr/features/ranking/infrastructure/datasources/ranking_datasource_impl.dart';

class RankingRepositoryImpl extends RankingRepository {
  final RankingDatasource datasource;

  RankingRepositoryImpl({RankingDatasource? datasource})
      : datasource = datasource ?? RankingDatasourceImpl();

  @override
  Future<List<RankingEntity>> getRanking(String token, String courseId) {
    return datasource.getRanking(token, courseId);
  }
}
