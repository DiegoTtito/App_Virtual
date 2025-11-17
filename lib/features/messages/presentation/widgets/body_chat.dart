import 'package:app_vcr/features/messages/domain/domain.dart';
import 'package:app_vcr/features/messages/presentation/providers/providers.dart';
import 'package:app_vcr/features/messages/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';

//import 'package:flutter_riverpod/flutter_riverpod.dart';

class BodyChat extends StatelessWidget {
  final List<MessageEntity> messages;
  final String receiverId;
  const BodyChat({super.key, required this.messages, required this.receiverId});


// class BodyChat extends ConsumerWidget {
//   final List<MessageEntity> messages;
//   const BodyChat({super.key, required this.messages});

  @override
  Widget build(BuildContext context) {
    // trigger rebuild when user send message
    //final state = ref.watch(messageContentProvider);


    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Stack(
        children: [
          // Contenedor con decoración de fondo
          Container(
            decoration: const BoxDecoration(
              color: Colors.white,
            ),
            height: double.maxFinite,
            width: double.maxFinite,
          ),
          Column(
            children: [
              Expanded(
                child: ListView.builder(
                  reverse: true,
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    return MessageContainer(message: messages[index]);
                  },
                ),
              ),
              //const BottomChatWidget(receiverId: receiverId,),
              BottomChatWidget(receiverId: receiverId,),
            ],
          )
        ],
      ),
    );
  }
}
