import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/messages/infrastructure/infrastructure.dart';
import 'package:app_vcr/features/messages/presentation/widgets/widgets.dart';
import 'package:app_vcr/features/shared/infrastructure/services/services.dart';
import 'package:flutter/material.dart';


//
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_vcr/features/auth/presentation/providers/providers.dart';
import 'package:app_vcr/features/messages/presentation/providers/providers.dart';



// Provider para manejar el estado del mensaje
final messageTextProvider = StateProvider<String>((ref) => '');



class BottomChatWidget extends StatelessWidget {
  final String receiverId;
  const BottomChatWidget({super.key, required this.receiverId});

  @override
  Widget build(BuildContext context) {
    //const
    return  Padding(
      padding: EdgeInsets.all(10.0),
      child: Column(
        children: [
          Row(
            children: [_ChatInput(receiverId: receiverId)],
          )
        ],
      ),
    );
  }
}

// class _ChatInput extends StatelessWidget {
//   const _ChatInput();

class _ChatInput extends ConsumerWidget {
// const _ChatInput();
  
  final String receiverId;
  _ChatInput({required this.receiverId});
  //final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final messageText = ref.watch(messageTextProvider);
    final textTheme = Theme.of(context).textTheme;

    final size = MediaQuery.of(context).size;

    return Expanded(
      child: Row(
        children: [
          SizedBox(
            //width: 15,
            //TODO: Implementar emojiPicker
            child: IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.emoji_emotions_outlined,
                color: ColorsCustom.colorPromolider,
              ),
            ),
          ),
          //TODO: Implementar menú
          SizedBox(
            //width: 15,
            child: IconButton(
              onPressed: () {
                final RenderBox button =
                    context.findRenderObject() as RenderBox;
                final Offset tapPosition = button.localToGlobal(Offset.zero);
                _showPopupMenu(context, tapPosition, textTheme, size);
              },
              icon: const Icon(
                Icons.add,
                color: ColorsCustom.colorPromolider,
              ),
            ),
          ),
          //TODO: Implementar funcionalidad al textForm
          //const 
          Expanded(
            child: ChatCustomTextFormField(
              //allows you to keep track of user input
              //controller: controller,
              onChanged: (value){
                ref.read(messageTextProvider.notifier).state = value;
              },
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(
            //width: 15,
            child: Container(
              decoration: BoxDecoration(
                color: messageText.isNotEmpty ? Colors.green : Colors.grey,
                borderRadius: BorderRadius.circular(30),
              ),
              child: IconButton(
                // color: controller.text.isNotEmpty ? Colors.green : Colors.grey,
                // style: const ButtonStyle(
                //   backgroundColor: WidgetStatePropertyAll(controller.text.isNotEmpty ? Colors.green : Colors.grey),
                //       //MaterialStatePropertyAll(ColorsCustom.colorPromolider),
                // ),
                onPressed: messageText.isNotEmpty ? (){
                  // ref.read(messageSendProvider.notifier).sendMsg(
                  //   message,
                  //   receiverId
                  // );
                      ref.read(messageSendProvider.notifier).sendMsg(
                        messageText,
                        receiverId
                      ).then((onValue){
                            ref.read(messageTextProvider.notifier).state = "";
                              ref
                            .read(messageContentProvider.notifier)
                            .getMessagesContent(ref.watch(authProvider).user!.id.toString(), receiverId);
                      });
                  
                } : null,
                icon: const Icon(
                  Icons.send_outlined,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

void _showPopupMenu(
    BuildContext context, Offset tapPosition, textTheme, size) async {
  final RenderBox overlay =
      Overlay.of(context).context.findRenderObject() as RenderBox;
  final RelativeRect position = RelativeRect.fromRect(
    Rect.fromPoints(
      tapPosition,
      tapPosition,
    ),
    Offset.zero & overlay.size,
  );

  await showMenu(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22.0),
      ),
      color: Colors.white.withValues(alpha: 0.48),
      context: context,
      position: position,
      items: [
        PopupMenuItem(
          value: 1,
          child: Row(
            children: [
              const Icon(Icons.image_outlined,
                  color: ColorsCustom.colorPromolider),
              SizedBox(width: size.width * 0.015),
              Text('Imagen', style: textTheme.bodyMedium),
            ],
          ),
          onTap: () async {
            final photoPath = await CameraGalleryServiceImpl().selectPhoto();

            if (photoPath == null) return;
          },
        ),
        PopupMenuItem(
          value: 2,
          child: Row(
            children: [
              const Icon(Icons.video_library_outlined,
                  color: ColorsCustom.colorPromolider),
              SizedBox(width: size.width * 0.015),
              Text('Video', style: textTheme.bodyMedium),
            ],
          ),
          onTap: () async {
            final videoPath = await CameraGalleryServiceImpl().selectVideo();
            if (videoPath == null) return;
          },
        ),
        PopupMenuItem(
          value: 4,
          child: Row(
            children: [
              const Icon(Icons.attachment_outlined,
                  color: ColorsCustom.colorPromolider),
              SizedBox(width: size.width * 0.015),
              Text('Adjuntar', style: textTheme.bodyMedium),
            ],
          ),
          onTap: () async {
            final pickerFile = await PickerFilesServiceImpl().selectFile();

            if (pickerFile == null) return;
          },
        ),
      ]);
}
