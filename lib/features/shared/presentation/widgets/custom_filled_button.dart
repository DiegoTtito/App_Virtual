import 'package:flutter/material.dart';

class CustomFilledButton extends StatelessWidget {
  final void Function()? onPressed;
  final double? radio;
  final String text;
  final IconData? iconData;
  final double? width;
  final double? height;
  final Color? buttonColor;
  final double? fontSize;
  final Color? iconColor;

  const CustomFilledButton({
    super.key,
    this.onPressed,
    required this.text,
    this.iconData,
    this.buttonColor,
    this.height,
    this.width,
    this.radio,
    this.fontSize = 16,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final radius = Radius.circular(radio ?? 50);

    return FilledButton(
      style: FilledButton.styleFrom(
          minimumSize:
              width != null && height != null ? Size(width!, height!) : null,
          backgroundColor: buttonColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(radius),
          )),
      onPressed: onPressed,
      child: iconData != null
          ? Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Icon(iconData, color: iconColor ?? Colors.white),
                const SizedBox(width: 8),
                Text(
                  text,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: fontSize), // Aplicar fontSize aquí también
                ),
              ],
            )
          : Text(
              text,
              style: TextStyle(
                  color: Colors.white,
                  fontSize: fontSize), // fontSize se aplica aquí correctamente
            ),
    );
  }
}
