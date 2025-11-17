import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/auth/presentation/providers/providers.dart';
import 'package:app_vcr/features/messages/infrastructure/infrastructure.dart';
import 'package:app_vcr/features/messages/presentation/providers/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class MessageButton extends ConsumerWidget {
  final ContactsMessagesResponse message;
  const MessageButton({super.key, required this.message});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    //final size = MediaQuery.of(context).size;
    final userId = ref.watch(authProvider).user!.id.toString();
    return InkWell(
      onTap: () {
        ref.read(messageContentProvider.notifier).getMessagesContent(
              userId,
              message.id.toString(),
            );
        context.push("/mensajes/chat", extra: message);
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            _Avatar(message: message),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  child: Text(message.name, style: subtitleHomeBoldStyle()),
                ),
                SizedBox(
                  child: Text(
                    message.lastMessage,
                    style: littletitleHomeStyle().copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({
    required this.message,
  });

  final ContactsMessagesResponse message;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(50),
      child: Image.network(
        message.photo,
        height: 50,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) {
            return child;
          }
          return const Center(
            child: CircularProgressIndicator(strokeWidth: 2),
          );
        },
      ),
    );
  }
}
