import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/messages/infrastructure/infrastructure.dart';
import 'package:app_vcr/features/messages/presentation/providers/full_contacts_provider.dart';
import 'package:app_vcr/features/messages/presentation/providers/providers.dart';
import 'package:app_vcr/features/shared/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BodyMessages extends ConsumerWidget {
  const BodyMessages({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    //final messages = ref.watch(messagesListContactsProvider).messagesContacts!;
    final messages = ref.watch(listMessagesProvider).messagesContacts!;
    return Column(
      children: [
        _ChatsWidgets(messages: messages),
        const _NuevosContactos(),
      ],
    );
  }
}

class _ChatsWidgets extends StatelessWidget {
  final List<ContactsMessagesResponse> messages;
  const _ChatsWidgets({required this.messages});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Column(
      children: [
        Material(
          elevation: 2,
          child: Container(
            color: Colors.white,
            height: 50,
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            child: Text(
              "Chats",
              style: titleHomeStyle(),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: SizedBox(
            height: size.height * 0.35,
            child: messages.isEmpty
                ? _noMessages()
                : SingleChildScrollView(
                    child: Column(
                      children: messages.map((e) {
                        return MessageButton(message: e);
                      }).toList(),
                    ),
                  ),
          ),
        )
      ],
    );
  }

  Column _noMessages() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Center(
          child: Icon(
            Icons.message_outlined,
            size: 40,
            color: Colors.grey,
          ),
        ),
        Text(
          "No tienes mensajes.",
          style: subtitleHomeBoldStyle().copyWith(
            color: Colors.grey[600],
          ),
        )
      ],
    );
  }
}

class _NuevosContactos extends StatelessWidget {
  const _NuevosContactos();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Column(
      children: [
        Material(
          elevation: 2,
          child: Container(
            color: Colors.white,
            height: 50,
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            child: Text(
              "Nuevos Contactos",
              style: titleHomeStyle(),
            ),
          ),
        ),
        SizedBox(
          height: size.height * 0.35,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Center(
                child: Icon(
                  Icons.message_outlined,
                  size: 40,
                  color: Colors.grey,
                ),
              ),
              Text(
                "Necesitas estar inscrito a un curso.",
                style: subtitleHomeBoldStyle().copyWith(
                  color: Colors.grey[600],
                ),
              )
            ],
          ),
        )
      ],
    );
  }
}
