import 'package:app_vcr/features/dashboard/infrastructure/infrasctructure.dart';
import 'package:app_vcr/features/dashboard/domain/domain.dart';

abstract class SellDatasource {
  Future<List<SellEntity>> getSells(String token);
}
