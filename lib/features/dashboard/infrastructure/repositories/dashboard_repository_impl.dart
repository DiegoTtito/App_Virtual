import 'package:app_vcr/features/dashboard/domain/domain.dart';
import 'package:app_vcr/features/dashboard/infrastructure/datasources/dashboard_datasource_impl.dart';
import 'package:app_vcr/features/dashboard/infrastructure/models/dashboard_attributes_model.dart';

class DashboardRepositoryImpl extends DashboardRepository {
  DashboardDatasource datasource;

  DashboardRepositoryImpl({DashboardDatasource? datasource})
      : datasource = datasource ?? DashboardDatasourceImpl();

  @override
  Future<DashboardAttributesModel> getAttributes(String token) {
    return datasource.getAttributes(token);
  }
}
