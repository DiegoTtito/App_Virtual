import 'package:app_vcr/features/purchased/domain/domain.dart';

abstract class PurchasedDatasource {
  Future<double> getTimeClassPurchased(
    String token,
    String courseId,
    String classId,
  );
  Future<ClassSeenEntity> saveClassSeenPurchased(
    String token,
    String courseId,
    String classId,
    double displayTime,
  );
}
