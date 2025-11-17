import 'package:app_vcr/features/user/domain/domain.dart';

abstract class AuthDatasource {
  Future<UserEntity> login(String username, String password);

  Future<void> logout(String token);
  Future<bool> updateuser(var userUpdate, String token);
  Future<String> updatePassword(
      String currentPassword, String newPassword, String token);
  Future<bool> updateProfileImage(String token, String imagePath);
}
