import 'package:app_vcr/features/user/domain/domain.dart';
import 'package:app_vcr/features/user/infrastructure/infrastructure.dart';

class UserRepositoryImpl extends UserRepository {
  final UserDatasource datasource;

  UserRepositoryImpl({UserDatasource? datasource})
      : datasource = datasource ?? UserDatasourceImpl();
  @override
  Future<String> update(
    String token,
    int userId,
    String name,
    String nroDocument,
    int idDocumentType,
    String phone,
    String email,
  ) {
    return datasource.update(
      token,
      userId,
      name,
      nroDocument,
      idDocumentType,
      phone,
      email,
    );
  }

  @override
  Future<UserEntity> getDataUser(String token, String userId) {
    return datasource.getDataUser(token, userId);
  }
  
  @override
  Future<double> getUserWallet(String token, String userId) {
    return datasource.getUserWallet(token, userId);
  }
}
