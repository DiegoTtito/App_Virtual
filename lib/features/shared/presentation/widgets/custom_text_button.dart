import 'package:flutter/material.dart';

class CustomTextButton extends StatelessWidget {
  final void Function()? onPressed;
  final String text;
  final TextStyle? style;
  final IconData? iconData;
  final double? width;
  final double? height;
  final Color? buttonColor;

  const CustomTextButton({
    super.key,
    required this.text,
    this.style,
    this.onPressed,
    this.iconData,
    this.buttonColor,
    this.height,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: Text(
        text,
        style: style ?? const TextStyle(color: Colors.white),
      ),
    );
  }
}
