import 'package:app_vcr/features/dashboard/infrastructure/infrasctructure.dart';
import 'package:app_vcr/features/dashboard/domain/domain.dart';

class SellRepositoryImpl implements SellRepository {
  SellDatasource datasource;

  SellRepositoryImpl({SellDatasource? datasource})
      : datasource = datasource ?? SellDatasourceImpl();

  @override
  Future<List<SellEntity>> getSells(String token) {
    return datasource.getSells(token);
  }

}
