import 'package:app_vcr/features/purchased/domain/domain.dart';
import 'package:app_vcr/features/purchased/infrastructure/infrastructure.dart';

class PurchasedRepositoryImpl extends PurchasedRepository {
  final PurchasedDatasource datasource;

  PurchasedRepositoryImpl({PurchasedDatasource? datasource})
      : datasource = datasource ?? PurchasedDatasourceImpl();

  @override
  Future<double> getTimeClassPurchased(
      String token, String courseId, String classId) {
    return datasource.getTimeClassPurchased(token, courseId, classId);
  }

  @override
  Future<ClassSeenEntity> saveClassSeenPurchased(
      String token, String courseId, String classId, double displayTime) {
    return datasource.saveClassSeenPurchased(
        token, courseId, classId, displayTime);
  }
}
