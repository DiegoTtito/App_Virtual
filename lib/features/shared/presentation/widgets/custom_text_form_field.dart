import 'package:app_vcr/config/theme/colors_custom.dart';
import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  final String label;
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
  const CustomTextFormField({
    super.key,
    this.height,
    this.readOnly = false,
    this.initialValue,
    this.controller,
    required this.label,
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
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final border = OutlineInputBorder(
        borderSide: const BorderSide(color: Colors.transparent),
        borderRadius: BorderRadius.circular(50));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: style ?? textTheme.titleSmall),
        SizedBox(height: size.height * 0.015),
        Container(
          decoration: BoxDecoration(
              color: ColorsCustom.darkColor,
              borderRadius: BorderRadius.circular(50),
              border: Border.all(
                color: ColorsCustom.colorPromolider,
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
            style: const TextStyle(fontSize: 16, color: Colors.white),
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
              errorText: errorMessage,
              focusColor: colors.primary,
            ),
          ),
        ),
      ],
    );
  }
}
