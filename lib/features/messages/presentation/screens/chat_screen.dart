import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/auth/presentation/providers/providers.dart';
import 'package:app_vcr/features/messages/infrastructure/infrastructure.dart';
import 'package:app_vcr/features/messages/presentation/providers/providers.dart';
import 'package:app_vcr/features/messages/presentation/widgets/widgets.dart';
import 'package:app_vcr/features/shared/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChatScreen extends ConsumerWidget {
  final ContactsMessagesResponse message;

  const ChatScreen({super.key, required this.message});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final messageContentState = ref.watch(messageContentProvider);
    final userId = ref.watch(authProvider).user!.id.toString();
    return Scaffold(
      appBar: ChatCustomAppbar(message: message),
      body: _buildBody(
        ref,
        messageContentState,
        userId,
        message.id.toString(),
      ),
    );
  }

  _buildBody(
    WidgetRef ref,
    MessageContentState messageContentState,
    String userId,
    String receiverId,
  ) {
    if (messageContentState.isLoading) {
      return const Center(child: CircularProgressIndicator(strokeWidth: 2));
    } else if (messageContentState.messages != null) {
      // return BodyChat(messages: messageContentState.messages!);
      return BodyChat(messages: messageContentState.messages!, receiverId: receiverId);
    } else if (messageContentState.errorMessage.isNotEmpty) {
      return RetryWidget(
          errorMessage: messageContentState.errorMessage,
          onPressed: () async => await ref
              .read(messageContentProvider.notifier)
              .getMessagesContent(userId, receiverId));
    } else {
      return Center(
        child: Text(
          "No se pudo obtener la información.",
          style: subtitleHomeBoldStyle(),
        ),
      );
    }
  }
}
