
import 'package:app_vcr/features/dashboard/domain/domain.dart';

abstract class SellRepository {
  Future<List<SellEntity>> getSells(String token);
}
