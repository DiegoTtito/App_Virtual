import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChatCustomTextFormField extends ConsumerWidget {
  final Function()? onTap;
  final Function(String)? onChanged;
  //final TextEditingController? controller;
  const ChatCustomTextFormField({
    super.key,
    this.onTap,
    this.onChanged,
    //this.controller,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final border = OutlineInputBorder(
      borderSide: const BorderSide(width: 3, color: Colors.transparent),
      borderRadius: BorderRadius.circular(50),
    );

    return Material(
      elevation: 4,
      borderRadius: BorderRadius.circular(50),
      child: TextFormField(
        //controller: controller,
        onChanged: onChanged,
        onTap: onTap,
        maxLines: 3,
        minLines: 1,
        decoration: InputDecoration(
          border: border,
          enabledBorder: border,
          errorBorder: border.copyWith(
              borderSide: const BorderSide(color: Colors.transparent)),
          focusedErrorBorder: border.copyWith(
              borderSide: const BorderSide(color: Colors.transparent)),
          hintText: "Escribe un mensaje",
          hintStyle: const TextStyle(color: Colors.grey),
          filled: true,
          isDense: true,
          fillColor: Colors.white,
        ),
      ),
    );
  }
}
