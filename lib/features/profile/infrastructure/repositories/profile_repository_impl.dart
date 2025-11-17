import 'package:app_vcr/features/profile/domain/domain.dart';
import 'package:app_vcr/features/profile/infrastructure/infrastructure.dart';
import 'package:app_vcr/features/user/domain/entities/user_entity.dart';

class ProfileRepositoryImpl extends ProfileRepository {
  final ProfileDatasource datasource;

  ProfileRepositoryImpl({ProfileDatasource? datasource})
      : datasource = datasource ?? ProfileDatasourceImpl();
  @override
  Future<String> changePassword(
    String token,
    String currentPass,
    String newPass,
  ) {
    return datasource.changePassword(token, currentPass, newPass);
  }

  @override
  Future<UserEntity> getProfileInfo(String token) {
    return datasource.getProfileInfo(token);
  }
}
