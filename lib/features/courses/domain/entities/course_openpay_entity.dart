import 'dart:convert';

CourseOpenpayEntity userProductEntityFromJson(String str) =>
    CourseOpenpayEntity.fromJson(json.decode(str));

String userProductEntityToJson(CourseOpenpayEntity data) =>
    json.encode(data.toJson());

class CourseOpenpayEntity {
  final int userId;
  final String userName;
  final String userLastname;
  final String userPhone;
  final String userEmail;
  final String productId;
  final String productName;
  final double productPrice;
  final String productDetail;
  final String keyOpenpay;
  final String idOpenpay;

  CourseOpenpayEntity({
    required this.userId,
    required this.userName,
    required this.userLastname,
    required this.userPhone,
    required this.userEmail,
    required this.productId,
    required this.productName,
    required this.productPrice,
    required this.productDetail,
    required this.keyOpenpay,
    required this.idOpenpay,
  });

  factory CourseOpenpayEntity.fromJson(Map<String, dynamic> json) =>
      CourseOpenpayEntity(
        userId: json["user_id"],
        userName: json["user_name"],
        userLastname: json["user_lastname"],
        userPhone: json["user_phone"],
        userEmail: json["user_email"],
        productId: json["product_id"],
        productName: json["product_name"],
        productPrice: (json["product_price"] as num).toDouble(),
        productDetail: json["product_detail"],
        keyOpenpay: json["key_openpay"],
        idOpenpay: json["id_openpay"],
      );

  Map<String, dynamic> toJson() => {
        "user_id": userId,
        "user_name": userName,
        "user_lastname": userLastname,
        "user_phone": userPhone,
        "user_email": userEmail,
        "product_id": productId,
        "product_name": productName,
        "product_price": productPrice,
        "product_detail": productDetail,
        "key_openpay": keyOpenpay,
        "id_openpay": idOpenpay,
      };
}
