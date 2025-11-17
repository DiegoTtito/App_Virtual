import 'package:app_vcr/features/auth/infrastructure/infrastructure.dart';
import 'package:app_vcr/features/user/domain/domain.dart';

class LoginMapper {
  static UserEntity loginJsonToUsuarioEntity(LoginResponse loginResponse) =>
      UserEntity(
        id: loginResponse.data.user.id,
        token: loginResponse.data.accessToken,
        username: loginResponse.data.user.username,
        email: loginResponse.data.user.email,
        statusUser: loginResponse.data.user.statusUser,
        emailVerifiedAt: loginResponse.data.user.emailVerifiedAt,
        name: loginResponse.data.user.name,
        lastName: loginResponse.data.user.lastName,
        dateBirth: loginResponse.data.user.dateBirth,
        phone: loginResponse.data.user.phone,
        idCountry: loginResponse.data.user.idCountry,
        idDocumentType: loginResponse.data.user.idDocumentType,
        nroDocument: loginResponse.data.user.nroDocument,
        idAccountType: loginResponse.data.user.idAccountType,
        idReferrerSponsor: loginResponse.data.user.idReferrerSponsor,
        request: loginResponse.data.user.request,
        expirationDate: loginResponse.data.user.expirationDate,
        position: loginResponse.data.user.position,
        createdAt: loginResponse.data.user.createdAt,
        updatedAt: loginResponse.data.user.updatedAt,
        photo: loginResponse.data.user.photo,
        //biography: loginResponse.data.user.biography,
        statusPreference: loginResponse.data.user.statusPreference,
        userType: loginResponse.data.user.userType,
        dailyQuizzStatus: loginResponse.data.user.dailyQuizzStatus,
        city: loginResponse.data.user.city,
        expirationMembershipDate:
            loginResponse.data.user.expirationMembershipDate,
        recoveryCode: loginResponse.data.user.recoveryCode,
        recoveryAttempts: loginResponse.data.user.recoveryAttempts,
        timezone: loginResponse.data.user.timezone,
        fullName: loginResponse.data.user.fullName,
        leftPoints: loginResponse.data.user.leftPoints,
        rightPoints: loginResponse.data.user.rightPoints,
        active: loginResponse.data.user.active,
        qualified: loginResponse.data.user.qualified,
        encid: loginResponse.data.user.encid,
        membershipActive: loginResponse.data.user.membershipActive,
        roles: loginResponse.data.user.roles,
        accountType: loginResponse.data.user.accountType,
      );
}
