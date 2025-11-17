import 'package:app_vcr/features/dashboard/infrastructure/infrasctructure.dart';

abstract class DashboardDatasource {
  Future<DashboardAttributesModel> getAttributes(String token);
}
