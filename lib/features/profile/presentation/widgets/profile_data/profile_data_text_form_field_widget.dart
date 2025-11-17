import 'package:app_vcr/config/config.dart';
import 'package:flutter/material.dart';

class ProfileDataTextFormFieldWidget extends StatelessWidget {
  final String label;
  final IconData dataIcon;
  final bool readOnly;
  final double? height;
  final Color? textContainerColor;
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
  const ProfileDataTextFormFieldWidget({
    required this.dataIcon,
    super.key,
    this.height,
    this.readOnly = false,
    this.textContainerColor,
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
        borderRadius: BorderRadius.circular(15));

    return Container(
      padding: const EdgeInsets.only(left: 10, top: 7),
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                dataIcon,
                color: ColorsCustom.profileIconColor,
              ),
              Text(label,
                  style: style ?? textTheme.titleSmall!.copyWith(fontSize: 17)),
            ],
          ),
          Container(
            padding: const EdgeInsets.only(left: 10),
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
                color: textContainerColor ?? Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: Colors.white,
                  width: 0.0,
                )),
            height: height ?? size.height * 0.04,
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
              style: const TextStyle(fontSize: 16, color: Colors.black54),
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(vertical: 0),

                suffixIcon: suffixIcon,
                floatingLabelStyle: const TextStyle(
                    color: Color.fromARGB(255, 43, 33, 33),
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
      ),
    );
  }
}
