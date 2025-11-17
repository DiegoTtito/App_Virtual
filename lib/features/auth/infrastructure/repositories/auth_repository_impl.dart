import 'package:app_vcr/features/auth/domain/domain.dart';
import 'package:app_vcr/features/auth/infrastructure/datasources/auth_datasource_impl.dart';
import 'package:app_vcr/features/user/domain/domain.dart';

class AuthRepositoryImpl extends AuthRepository {
  final AuthDatasource datasource;

  AuthRepositoryImpl({AuthDatasource? datasource})
      : datasource = datasource ?? AuthDatasourceImpl();

  @override
  Future<UserEntity> login(String username, String password) {
    return datasource.login(username, password);
  }

  @override
  Future<void> logout(String token) {
    return datasource.logout(token);
  }

  @override
  Future<bool> updateuser(var userUpdate, String token) {
    return datasource.updateuser(userUpdate, token);
  }

  @override
  Future<String> updatePassword(
      String currentPassword, String newPassword, String token) {
    return datasource.updatePassword(currentPassword, newPassword, token);
  }
  
  @override
  Future<bool> updateProfileImage(String token, String imagePath) {
    return datasource.updateProfileImage(token, imagePath);
  }
  
   
}
