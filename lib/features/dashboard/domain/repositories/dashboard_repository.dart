import 'package:app_vcr/features/dashboard/infrastructure/infrasctructure.dart';

abstract class DashboardRepository {
  Future<DashboardAttributesModel> getAttributes(String token);
}
