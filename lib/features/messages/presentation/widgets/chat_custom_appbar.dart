import 'package:app_vcr/config/config.dart';
import 'package:app_vcr/features/messages/infrastructure/infrastructure.dart';
import 'package:flutter/material.dart';

class ChatCustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  final ContactsMessagesResponse message;
  const ChatCustomAppbar({
    super.key,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 1,
      title: _TitleAppbar(
        name: message.name,
        photo: message.photo,
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _TitleAppbar extends StatelessWidget {
  final String name;
  final String photo;
  const _TitleAppbar({
    required this.name,
    required this.photo,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Row(
      children: [
        CircleAvatar(
          child: Image.network(
            photo,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return const CircularProgressIndicator(strokeWidth: 2);
            },
          ),
        ),
        SizedBox(width: size.width * 0.03),
        SizedBox(
          width: size.width * 0.32,
          child: Text(name, style: appBarStyle().copyWith(color: Colors.black)),
        ),
      ],
    );
  }
}
