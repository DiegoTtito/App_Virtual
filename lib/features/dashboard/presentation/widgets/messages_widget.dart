import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/messages/presentation/providers/full_contacts_provider.dart';
import 'package:app_vcr/features/messages/presentation/providers/messages_list_contacts_provider.dart';
import 'package:app_vcr/features/shared/presentation/widgets/message_button_two.dart';
import 'package:app_vcr/features/shared/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class MessagesWidget extends ConsumerWidget {
  const MessagesWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final size = MediaQuery.of(context).size;
    final messages = ref.watch(messagesListContactsProvider).messagesContacts!;
    return SizedBox(
      height: size.height * 0.3,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _RowTittle(),
          messages.isEmpty
              ? _noMessages()
              :  Expanded(
                child: Container(
                  child: SingleChildScrollView(
                    child: Column(
                            children: messages.map((e) {
                              return MessageButtonTwo(message: e);
                            }).toList(),
                          ),
                  ),
                ),
              ),
              
              
        ],
      ),
    );
  }

  Expanded _noMessages() {
    return Expanded(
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
            "No tienes mensajes.",
            style: subtitleHomeBoldStyle().copyWith(
              color: Colors.grey[600],
            ),
          )
        ],
      ),
    );
  }
}

class _RowTittle extends ConsumerWidget {
  const _RowTittle();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
      children: [
        Text("Mensajes", style: titleHomeStyle()),
        const Spacer(),
        TextButton(
          child: Text(
            "Ver todo",
            style: subtitleLoginStyle().copyWith(
              color: Colors.grey[600],
            ),
          ),
          //onPressed: () => context.push("/mensajes"),
          onPressed: () {
            //ref.read(listMessagesProvider.notifier).getListMsg();
            context.push("/mensajes");
            },
        ),
      ],
    );
  }
}
