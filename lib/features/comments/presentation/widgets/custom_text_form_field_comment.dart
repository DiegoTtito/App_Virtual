import 'package:app_vcr/config/theme/colors_custom.dart';
import 'package:flutter/material.dart';

class CustomTextFormFieldComment extends StatelessWidget {
  final bool readOnly;
  final double? height;
  final int? maxLines;

  final TextEditingController? controller;
  final TextStyle? style;
  final String? initialValue;
  final String? hint;
  final String? errorMessage;
  final bool obscureText;
  final TextInputType? keyboardType;
  final Function(String)? onChanged;
  final Function(String)? onFieldSubmitted;
  final String? Function(String?)? validator;
  final Widget? suffixIcon;
  const CustomTextFormFieldComment({
    super.key,
    this.height,
    this.readOnly = false,
    this.initialValue,
    this.controller,
    this.style,
    this.hint,
    this.maxLines,
    this.errorMessage,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.onChanged,
    this.onFieldSubmitted,
    this.validator,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final colors = Theme.of(context).colorScheme;
    final border = OutlineInputBorder(
        borderSide: const BorderSide(color: Colors.transparent),
        borderRadius: BorderRadius.circular(5));

    return Container(
      decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5), // Color de la sombra
              spreadRadius: 2, // Cuánto se extiende la sombra
              blurRadius: 5, // Qué tan difuminada es la sombra
              offset: const Offset(
                  0, 1), // Desplazamiento de la sombra (horizontal, vertical)
            ),
          ],
          color: Colors.white,
          borderRadius: BorderRadius.circular(5),
          border: Border.all(
            color: Colors.transparent,
            width: 1.0,
          )),
      height: height ?? size.height * 0.06,
      child: TextFormField(
        controller: controller,
        readOnly: readOnly,
        initialValue: initialValue,
        maxLines: maxLines ?? 1,
        textDirection: TextDirection.ltr,
        expands: false,
        onChanged: onChanged,
        validator: validator,
        obscureText: obscureText,
        onFieldSubmitted: onFieldSubmitted,
        keyboardType: keyboardType,
        style: style ?? const TextStyle(color: Colors.black, fontSize: 16),
        decoration: InputDecoration(
          suffixIcon: suffixIcon,
          floatingLabelStyle: const TextStyle(
              color: ColorsCustom.colorPromolider,
              fontWeight: FontWeight.bold,
              fontSize: 16),
          enabledBorder: border,
          focusedBorder: border,
          errorBorder: border.copyWith(
              borderSide: const BorderSide(color: Colors.transparent)),
          focusedErrorBorder: border.copyWith(
              borderSide: const BorderSide(color: Colors.transparent)),
          isDense: true,
          //label: label != null ? Text(label!) : null,
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.grey),
          errorText: errorMessage,
          focusColor: colors.primary,
        ),
      ),
    );
  }
}
