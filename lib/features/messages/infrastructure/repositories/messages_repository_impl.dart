import 'package:app_vcr/features/messages/domain/domain.dart';
import 'package:app_vcr/features/messages/infrastructure/infrastructure.dart';

class MessagesRepositoryImpl extends MessagesRepository {
  final MessagesDatasource datasource;

  MessagesRepositoryImpl({MessagesDatasource? datasource})
      : datasource = datasource ?? MessagesDatasourceImpl();
  // @override
  // Future<List<ContactsMessagesResponse>> getListContactsMessages(
  //     String token, String userId) {
  //   return datasource.getListContactsMessages(token, userId);
  // }
  Future<List<LastMessagesResponse>> getListContactsMessages(
      String token, String userId){
    return datasource.getListContactsMessages(token, userId);
  }
  Future<List<ContactsMessagesResponse>> getListMessages(
  String token){
    return datasource.getListMessages(token);
  }

  @override
  Future<List<MessageEntity>> getMessagesContent(
      String token, String tramitterId, String receiverId) {
    return datasource.getMessagesContent(token, tramitterId, receiverId);
  }

  @override
  Future<bool> sendMessage(
      String token, String message, String receiverId) {
    return datasource.sendMessage(token, message, receiverId);
  }
}
