class UserEntity {
  final String token;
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

  UserEntity({
    required this.id,
    required this.token,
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

  factory UserEntity.fromJson(Map<String, dynamic> json) {
    return UserEntity(
      token: json['token'],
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
      timezone: json["timezone"],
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

  //copyWith
  UserEntity copyWith({
    String? token,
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
    //String? biography,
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
  }) {
    return UserEntity(
      token: token ?? this.token,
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
  }

  Map<String, dynamic> toJsonUpdate() {
    return {
      "id": id,
      "name": name,
      "nro_document": nroDocument,
      "id_document_type": idDocumentType,
      "phone": phone,
      "email": email,
    };
  }

  UserEntity.empty()
      : token = "",
        id = -1,
        username = "",
        email = "",
        statusUser = "",
        emailVerifiedAt = "",
        name = "",
        lastName = "",
        dateBirth = DateTime.now(),
        phone = "",
        idCountry = 0,
        idDocumentType = 0,
        nroDocument = "",
        idAccountType = 0,
        idReferrerSponsor = 0,
        request = "",
        expirationDate = DateTime.now(),
        position = "",
        createdAt = DateTime.now(),
        updatedAt = DateTime.now(),
        photo = "",
        //biography = "",
        statusPreference = "",
        userType = "",
        dailyQuizzStatus = 0,
        city = "",
        expirationMembershipDate = "",
        recoveryCode = "",
        recoveryAttempts = 0,
        timezone = "",
        fullName = "",
        leftPoints = 0,
        rightPoints = 0,
        active = false,
        qualified = false,
        encid = "",
        membershipActive = false,
        roles = [],
        accountType = AccountType(
          id: 0,
          account: "",
          price: 0,
          iva: 0,
          fastCashBonus: 0,
          discPurchasesCourse: 0,
          payInBinary: 0,
          profitOnPurchases: 0,
          profitOnPurchases2: 0,
          comission: 0,
          status: "",
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
          enrollmentDuration: 0,
          discPurchasesCertificates: 0,
        );

  //to json
  Map<String, dynamic> toJson() {
    return {
      "token": token,
      "id": id,
      "username": username,
      "email": email,
      "status_user": statusUser,
      "email_verified_at": emailVerifiedAt,
      "name": name,
      "last_name": lastName,
      "date_birth": dateBirth.toIso8601String(),
      "phone": phone,
      "id_country": idCountry,
      "id_document_type": idDocumentType,
      "nro_document": nroDocument,
      "id_account_type": idAccountType,
      "id_referrer_sponsor": idReferrerSponsor,
      "request": request,
      "expiration_date": expirationDate.toIso8601String(),
      "position": position,
      "created_at": createdAt.toIso8601String(),
      "updated_at": updatedAt.toIso8601String(),
      "photo": photo,
      //"biography": biography,
      "status_preference": statusPreference,
      "user_type": userType,
      "daily_quizz_status": dailyQuizzStatus,
      "city": city,
      "expiration_membership_date": expirationMembershipDate,
      "recovery_code": recoveryCode,
      "recovery_attempts": recoveryAttempts,
      "timezone": timezone,
      "fullName": fullName,
      "LeftPoints": leftPoints,
      "RightPoints": rightPoints,
      "active": active,
      "qualified": qualified,
      "encid": encid,
      "membershipActive": membershipActive,
      "roles": List<dynamic>.from(roles.map((x) => x.toJson())),
      "account_type": accountType.toJson(),
    };
  }
}

class UserRole {
  final int id;
  final String name;
  final String guardName;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Pivot pivot;

  UserRole({
    required this.id,
    required this.name,
    required this.guardName,
    required this.createdAt,
    required this.updatedAt,
    required this.pivot,
  });

  factory UserRole.fromJson(Map<String, dynamic> json) {
    return UserRole(
      id: json['id'],
      name: json['name'],
      guardName: json['guard_name'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      pivot: Pivot.fromJson(json['pivot']),
    );
  }
  //toJson

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "guard_name": guardName,
      "created_at": createdAt.toIso8601String(),
      "updated_at": updatedAt.toIso8601String(),
      "pivot": pivot.toJson(),
    };
  }

  //copyWith
  UserRole copyWith({
    int? id,
    String? name,
    String? guardName,
    DateTime? createdAt,
    DateTime? updatedAt,
    Pivot? pivot,
  }) {
    return UserRole(
      id: id ?? this.id,
      name: name ?? this.name,
      guardName: guardName ?? this.guardName,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      pivot: pivot ?? this.pivot,
    );
  }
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

  //toJson
  Map<String, dynamic> toJson() {
    return {
      "model_id": modelId,
      "role_id": roleId,
      "model_type": modelType,
    };
  }

  //copyWith
  Pivot copyWith({
    int? modelId,
    int? roleId,
    String? modelType,
  }) {
    return Pivot(
      modelId: modelId ?? this.modelId,
      roleId: roleId ?? this.roleId,
      modelType: modelType ?? this.modelType,
    );
  }
}

class AccountType {
  final int id;

  final String account;
  final double price;
  final int iva;
  final int fastCashBonus;
  final int discPurchasesCourse;
  final int payInBinary;
  final int profitOnPurchases;
  final int profitOnPurchases2;
  final int comission;
  final String status;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int enrollmentDuration;
  final int discPurchasesCertificates;

  AccountType({
    required this.id,
    required this.account,
    required this.price,
    required this.iva,
    required this.fastCashBonus,
    required this.discPurchasesCourse,
    required this.payInBinary,
    required this.profitOnPurchases,
    required this.profitOnPurchases2,
    required this.comission,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.enrollmentDuration,
    required this.discPurchasesCertificates,
  });

  factory AccountType.fromJson(Map<String, dynamic> json) {
    return AccountType(
      id: json['id'],
      account: json['account'],
      price: (json['price'] as num).toDouble(),
      iva: json['iva'],
      fastCashBonus: json['fast_cash_bonus'],
      discPurchasesCourse: json['disc_purchases_course'],
      profitOnPurchases: json['productor_bonus'] ?? 0,
      profitOnPurchases2: json['course_selling_bonus'] ?? 0,
      comission: json['comission'],
      status: json['status'],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
      enrollmentDuration: json['enrollment_duration'],
      discPurchasesCertificates: json['disc_purchases_certificates'],
      payInBinary: json['pay_in_binary'],
    );
  }

  //toJson
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "account": account,
      "price": price,
      "iva": iva,
      "fast_cash_bonus": fastCashBonus,
      "disc_purchases_course": discPurchasesCourse,
      "pay_in_binary": payInBinary,
      "profit_on_purchases": profitOnPurchases,
      "profit_on_purchases2": profitOnPurchases2,
      "comission": comission,
      "status": status,
      "created_at": createdAt?.toIso8601String(),
      "updated_at": updatedAt?.toIso8601String(),
      "enrollment_duration": enrollmentDuration,
      "disc_purchases_certificates": discPurchasesCertificates,
    };
  }

  AccountType copyWith({
    int? id,
    String? account,
    double? price,
    int? iva,
    int? fastCashBonus,
    int? discPurchasesCourse,
    int? payInBinary,
    int? profitOnPurchases,
    int? profitOnPurchases2,
    int? comission,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? enrollmentDuration,
    int? discPurchasesCertificates,
  }) {
    return AccountType(
      id: id ?? this.id,
      account: account ?? this.account,
      price: price ?? this.price,
      iva: iva ?? this.iva,
      fastCashBonus: fastCashBonus ?? this.fastCashBonus,
      discPurchasesCourse: discPurchasesCourse ?? this.discPurchasesCourse,
      payInBinary: payInBinary ?? this.payInBinary,
      profitOnPurchases: profitOnPurchases ?? this.profitOnPurchases,
      profitOnPurchases2: profitOnPurchases2 ?? this.profitOnPurchases2,
      comission: comission ?? this.comission,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      enrollmentDuration: enrollmentDuration ?? this.enrollmentDuration,
      discPurchasesCertificates:
          discPurchasesCertificates ?? this.discPurchasesCertificates,
    );
  }
}
