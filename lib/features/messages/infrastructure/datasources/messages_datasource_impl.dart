import 'dart:convert';

import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/messages/domain/domain.dart';
import 'package:app_vcr/features/messages/infrastructure/infrastructure.dart';
import 'package:dio/dio.dart';

class MessagesDatasourceImpl extends MessagesDatasource {
  final dio = Dio(BaseOptions(baseUrl: Environment.apiRest));

  @override
  Future<List<LastMessagesResponse>> getListContactsMessages(
      String token, String userId) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      //final response = await dio.get("/messages/listContacts/$userId");
      final response = await dio.get("/messages/list");
      //print(response.data);
      if (response.data["data"] is List) {
        // Convertir los datos de comentarios a la lista de entidades
        //print("PUNTO 1");
        List<LastMessagesResponse> contactsMessages = (response.data["data"]
                as List<dynamic>)
            .map(
                (commentData) => LastMessagesResponse.fromJson(commentData))
            .toList();
        //print("PUNTO 2");
        return contactsMessages;
      } else {
        // Manejar el caso en el que no hay comentarios
        return [];
      }
    } catch (e) {
      throw handleError(e);
    }
  }
  @override
  Future<List<ContactsMessagesResponse>> getListMessages(
      String token) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      //final response = await dio.get("/messages/listContacts/$userId");
      final response = await dio.get("/messages/listContacts");
      
      //print(response.data);
      if (response.data["data"] is List) {
        // Convertir los datos de comentarios a la lista de entidades
        //print("PUNTO 1");
        List<ContactsMessagesResponse> contactsMessages = (response.data["data"]
                as List<dynamic>)
            .map(
                (commentData) => ContactsMessagesResponse.fromJson(commentData))
            .toList();
        //print("PUNTO 2");
        return contactsMessages;
      } else {
        // Manejar el caso en el que no hay comentarios
        return [];
      }
    } catch (e) {
      throw handleError(e);
    }
  }

  @override
  Future<List<MessageEntity>> getMessagesContent(
      String token, String tramitterId, String receiverId) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      int rId = int.parse(receiverId);

      final data = {
        "transmitter_id": tramitterId,
        "receiver_id": rId,
      };

      final response =
          await dio.post("/messages/content", data: json.encode(data));

      if (response.data["data"] is List) {
        // Convertir los datos de comentarios a la lista de entidades
        List<MessageEntity> messages = (response.data["data"] as List<dynamic>)
            .map((msg) => MessageEntity.fromJson(msg))
            .toList();

        return messages;
      } else {
        return [];
      }
    } catch (e) {
      throw handleError(e);
    }
  }

  @override
  Future<bool> sendMessage(String token, String message, String receiverId) async {
    try {
      dio.options.headers["Authorization"] = "Bearer $token";

      final data = {
        "message": message,
        "receiver_id": int.parse(receiverId),
      };

      final response =
          await dio.post("/messages/add", data: json.encode(data));

      if (response.statusCode == 200) {
        // Convertir los datos de comentarios a la lista de entidades
        

        return true;
      } else {
        return false;
      }
    } catch (e) {
      throw handleError(e);
    }
  }
}
