import 'package:app_vcr/features/user/domain/domain.dart';

abstract class ProfileDatasource {
  Future<UserEntity> getProfileInfo(String token);
  Future<String> changePassword(
    String token,
    String currentPass,
    String newPass,
  );
}
