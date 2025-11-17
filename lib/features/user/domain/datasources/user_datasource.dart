import 'package:app_vcr/features/user/domain/domain.dart';

abstract class UserDatasource {
  Future<String> update(
    String token,
    int userId,
    String name,
    String nroDocument,
    int idDocumentType,
    String phone,
    String email,
  );
  Future<UserEntity> getDataUser(String token, String userId);
  Future<double> getUserWallet(String token, String userId);
}
