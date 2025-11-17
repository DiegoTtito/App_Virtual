import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/auth/presentation/providers/providers.dart';
import 'package:app_vcr/features/messages/presentation/providers/providers.dart';
import 'package:app_vcr/features/messages/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/presentation/widgets/widgets.dart';

class MessagesScreen extends ConsumerWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final messagesListContactsState = ref.watch(messagesListContactsProvider);
    final userId = ref.watch(authProvider).user!.id.toString();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorsCustom.darkColor2,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text("Mensajes", style: appBarStyle()),
      ),
      body: _buildBody(ref, messagesListContactsState, userId),
    );
  }

  _buildBody(
    WidgetRef ref,
    MessagesListContactsState messagesListContactsState,
    String userId,
  ) {
    if (messagesListContactsState.isLoading) {
      return const Center(child: CircularProgressIndicator(strokeWidth: 2));
    } else if (messagesListContactsState.messagesContacts != null) {
      return const BodyMessages();
    } else if (messagesListContactsState.errorMessage.isNotEmpty) {
      return RetryWidget(
        errorMessage: messagesListContactsState.errorMessage,
        onPressed: () async => await ref
            .read(messagesListContactsProvider.notifier)
            .getListContactsMsg(userId),
      );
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
