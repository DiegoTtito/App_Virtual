import 'package:app_vcr/features/user/domain/domain.dart';

class LoginResponse {
  final int status;
  final String message;
  final LoginResponseData data;

  LoginResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      status: json['status'],
      message: json['message'],
      data: LoginResponseData.fromJson(json['data']),
    );
  }
}

class LoginResponseData {
  final String accessToken;
  final String tokenType;
  final UserData user;

  LoginResponseData({
    required this.accessToken,
    required this.tokenType,
    required this.user,
  });

  factory LoginResponseData.fromJson(Map<String, dynamic> json) {
    return LoginResponseData(
      accessToken: json['access_token'],
      tokenType: json['token_type'],
      user: UserData.fromJson(json['user']),
    );
  }
}

class UserData {
  final int id;
  final String username;
  final String email;
  final String statusUser;
  final dynamic emailVerifiedAt;
  final String name;
  final String lastName;
  final DateTime dateBirth;
  final String phone;
  final int idCountry;
  final int idDocumentType;
  final String nroDocument;
  final int idAccountType;
  final int idReferrerSponsor;
  final String request;
  final DateTime expirationDate;
  final String position;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String photo;
  //final String biography;
  final String statusPreference;
  final dynamic userType;
  final int dailyQuizzStatus;
  final String city;
  final dynamic expirationMembershipDate;
  final dynamic recoveryCode;
  final int recoveryAttempts;
  final String timezone;
  final String fullName;
  final int leftPoints;
  final int rightPoints;
  final bool active;
  final bool qualified;
  final String encid;
  final bool membershipActive;
  final List<UserRole> roles;
  final AccountType accountType;

  UserData({
    required this.id,
    required this.username,
    required this.email,
    required this.statusUser,
    required this.emailVerifiedAt,
    required this.name,
    required this.lastName,
    required this.dateBirth,
    required this.phone,
    required this.idCountry,
    required this.idDocumentType,
    required this.nroDocument,
    required this.idAccountType,
    required this.idReferrerSponsor,
    required this.request,
    required this.expirationDate,
    required this.position,
    required this.createdAt,
    required this.updatedAt,
    required this.photo,
    //required this.biography,
    required this.statusPreference,
    required this.userType,
    required this.dailyQuizzStatus,
    required this.city,
    required this.expirationMembershipDate,
    required this.recoveryCode,
    required this.recoveryAttempts,
    required this.timezone,
    required this.fullName,
    required this.leftPoints,
    required this.rightPoints,
    required this.active,
    required this.qualified,
    required this.encid,
    required this.membershipActive,
    required this.roles,
    required this.accountType,
  });

  UserData copyWith({
    int? id,
    String? username,
    String? email,
    String? statusUser,
    dynamic emailVerifiedAt,
    String? name,
    String? lastName,
    DateTime? dateBirth,
    String? phone,
    int? idCountry,
    int? idDocumentType,
    String? nroDocument,
    int? idAccountType,
    int? idReferrerSponsor,
    String? request,
    DateTime? expirationDate,
    String? position,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? photo,
    // String? biography,
    String? statusPreference,
    dynamic userType,
    int? dailyQuizzStatus,
    String? city,
    dynamic expirationMembershipDate,
    dynamic recoveryCode,
    int? recoveryAttempts,
    String? timezone,
    String? fullName,
    int? leftPoints,
    int? rightPoints,
    bool? active,
    bool? qualified,
    String? encid,
    bool? membershipActive,
    List<UserRole>? roles,
    AccountType? accountType,
  }) =>
      UserData(
        id: id ?? this.id,
        username: username ?? this.username,
        email: email ?? this.email,
        statusUser: statusUser ?? this.statusUser,
        emailVerifiedAt: emailVerifiedAt ?? this.emailVerifiedAt,
        name: name ?? this.name,
        lastName: lastName ?? this.lastName,
        dateBirth: dateBirth ?? this.dateBirth,
        phone: phone ?? this.phone,
        idCountry: idCountry ?? this.idCountry,
        idDocumentType: idDocumentType ?? this.idDocumentType,
        nroDocument: nroDocument ?? this.nroDocument,
        idAccountType: idAccountType ?? this.idAccountType,
        idReferrerSponsor: idReferrerSponsor ?? this.idReferrerSponsor,
        request: request ?? this.request,
        expirationDate: expirationDate ?? this.expirationDate,
        position: position ?? this.position,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        photo: photo ?? this.photo,
        //biography: biography ?? this.biography,
        statusPreference: statusPreference ?? this.statusPreference,
        userType: userType ?? this.userType,
        dailyQuizzStatus: dailyQuizzStatus ?? this.dailyQuizzStatus,
        city: city ?? this.city,
        expirationMembershipDate:
            expirationMembershipDate ?? this.expirationMembershipDate,
        recoveryCode: recoveryCode ?? this.recoveryCode,
        recoveryAttempts: recoveryAttempts ?? this.recoveryAttempts,
        timezone: timezone ?? this.timezone,
        fullName: fullName ?? this.fullName,
        leftPoints: leftPoints ?? this.leftPoints,
        rightPoints: rightPoints ?? this.rightPoints,
        active: active ?? this.active,
        qualified: qualified ?? this.qualified,
        encid: encid ?? this.encid,
        membershipActive: membershipActive ?? this.membershipActive,
        roles: roles ?? this.roles,
        accountType: accountType ?? this.accountType,
      );

  factory UserData.fromJson(Map<String, dynamic> json) => UserData(
    
        id: json["id"],
        username: json["username"],
        email: json["email"],
        statusUser: json["status_user"],
        emailVerifiedAt: json["email_verified_at"],
        name: json["name"],
        lastName: json["last_name"],
        dateBirth: DateTime.parse(json["date_birth"]),
        phone: json["phone"],
        idCountry: json["id_country"],
        idDocumentType: json["id_document_type"],
        nroDocument: json["nro_document"],
        idAccountType: json["id_account_type"],
        idReferrerSponsor: json["id_referrer_sponsor"],
        request: json["request"],
        expirationDate: DateTime.parse(json["expiration_date"]),
        position: json["position"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        photo: json["photo"],
        //biography: json["biography"],
        statusPreference: json["status_preference"],
        userType: json["user_type"],
        dailyQuizzStatus: json["daily_quizz_status"],
        city: json["city"],
        expirationMembershipDate: json["expiration_membership_date"],
        recoveryCode: json["recovery_code"],
        recoveryAttempts: json["recovery_attempts"],
        timezone: json["timezone"] ?? '',
        fullName: json["fullName"],
        leftPoints: json["LeftPoints"],
        rightPoints: json["RightPoints"],
        active: json["active"],
        qualified: json["qualified"],
        encid: json["encid"],
        membershipActive: json["membershipActive"],
        roles:
            List<UserRole>.from(json["roles"].map((x) => UserRole.fromJson(x))),
        accountType: AccountType.fromJson(json["account_type"]),
      );
}

class Pivot {
  final int modelId;
  final int roleId;
  final String modelType;

  Pivot({
    required this.modelId,
    required this.roleId,
    required this.modelType,
  });

  factory Pivot.fromJson(Map<String, dynamic> json) {
    return Pivot(
      modelId: json['model_id'],
      roleId: json['role_id'],
      modelType: json['model_type'],
    );
  }
}
