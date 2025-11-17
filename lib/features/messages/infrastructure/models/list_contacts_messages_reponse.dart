import 'dart:convert';

List<ContactsMessagesResponse> listContactsMessagesResponseFromJson(
    dynamic json) {
  if (json is List) {
    return json.map((x) => ContactsMessagesResponse.fromJson(x)).toList();
  } else {
    return [];
  }
}

String listContactsMessagesResponseToJson(
        List<ContactsMessagesResponse> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ContactsMessagesResponse {
  final int id;
  final String name;
  final String photo;
  final String lastname;
  final String lastMessage;
  final DateTime time;

  ContactsMessagesResponse({
    required this.id,
    required this.name,
    required this.photo,
    required this.lastname,
    required this.lastMessage,
    required this.time,
  });

  ContactsMessagesResponse copyWith({
    int? id,
    String? name,
    String? photo,
    String? lastname,
    String? lastMessage,
    DateTime? time,
  }) =>
      ContactsMessagesResponse(
        id: id ?? this.id,
        name: name ?? this.name,
        photo: photo ?? this.photo,
        lastname: lastname ?? this.lastname,
        lastMessage: lastMessage ?? this.lastMessage,
        time: time ?? this.time,
      );

  factory ContactsMessagesResponse.fromJson(Map<String, dynamic> json) =>
      ContactsMessagesResponse(
        id: json["id"],
        name: json["name"],
        photo: json["photo"],
        lastname: json["lastname"],
        lastMessage: json["last_message"],
        //time: DateTime.parse(json["time"]),
        time: DateTime.parse(json["last_message_time"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "photo": photo,
        "lastname": lastname,
        "last_message": lastMessage,
        "time": time.toIso8601String(),
      };
}
