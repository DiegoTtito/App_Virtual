import 'package:flutter/material.dart';

class CustomOutlinedButton extends StatelessWidget {
  final void Function()? onPressed;
  final double? width;
  final double? height;
  final String text;
  final Color borderColor;
  final Color contentColor;
  final Color backgroundColor;
  final double? radio;

  const CustomOutlinedButton({
    Key? key,
    this.onPressed,
    this.width,
    this.height,
    required this.text,
    this.borderColor = Colors.green,
    this.contentColor = Colors.green,
    this.backgroundColor = Colors.white,
    this.radio,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: borderColor),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radio ?? 50)),
        minimumSize:
            width != null && height != null ? Size(width!, height!) : null,
        backgroundColor: backgroundColor,
      ),
      child: Text(
        text,
        style: TextStyle(color: contentColor),
      ),
    );
  }
}
