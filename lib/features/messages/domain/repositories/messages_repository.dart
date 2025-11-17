import 'package:app_vcr/features/messages/domain/domain.dart';
import 'package:app_vcr/features/messages/infrastructure/infrastructure.dart';

abstract class MessagesRepository {
  Future<List<LastMessagesResponse>> getListContactsMessages(
      String token, String userId);
  Future<List<ContactsMessagesResponse>> getListMessages(
      String token);
  Future<List<MessageEntity>> getMessagesContent(
    String token,
    String tramitterId,
    String receiverId,
  );
  Future<bool> sendMessage(String token, String message, String receiverId);
}
