import 'package:animate_do/animate_do.dart';
import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/auth/presentation/providers/auth_provider.dart';
import 'package:app_vcr/features/messages/domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class MessageContainer extends ConsumerWidget {
  final MessageEntity message;
  const MessageContainer({super.key, required this.message});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userId = ref.watch(authProvider).user!.id;
    return FadeIn(
      child: Column(
        children: [
          Container(
            child: message.transmitterId == userId
                ? MyMesasge(message: message)
                : NotMyMessage(message: message),
          )
        ],
      ),
    );
  }
}

class MyMesasge extends StatelessWidget {
  final MessageEntity message;
  const MyMesasge({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            padding: const EdgeInsets.all(9),
            margin: const EdgeInsets.only(bottom: 5, left: 55, right: 10),
            decoration: BoxDecoration(
              color: ColorsCustom.senderChatMessage,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Text(message.message, style: chatMessagesStyle()),
          ),
          // Contenedor de la hora del mensaje
          Container(
            margin: const EdgeInsets.only(bottom: 8, left: 55, right: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  DateFormat('MM/dd/yyyy h:mm a').format(message.createdAt),
                  style: chatMessageDateStyle(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class NotMyMessage extends StatelessWidget {
  final MessageEntity message;
  const NotMyMessage({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(9),
            margin: const EdgeInsets.only(bottom: 5, left: 10, right: 55),
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Text(message.message, style: chatMessagesStyle()),
          ),
          // Contenedor de la hora del mensaje
          Container(
            margin: const EdgeInsets.only(bottom: 8, left: 15, right: 50),
            child: Text(
              DateFormat('MM/dd/yyyy h:mm a').format(message.createdAt),
              style: chatMessageDateStyle(),
            ),
          ),
        ],
      ),
    );
  }
}
