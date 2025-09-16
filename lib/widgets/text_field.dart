import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../utils/app_styles.dart';

class CTextField extends StatelessWidget {
  const CTextField(
      {super.key,
      this.hintText,
      this.maxLines,
      this.verticalPadding,
      this.bgColor = Colors.white,
      this.enable = true,
      this.onChanged,
      this.textEditingController,
      this.onTap,
      this.suffix,
      this.errorText,
      this.prefixIcon,
      this.keyboardType,
      this.obscureText = false,
      this.suffixIcon,
      this.validator});

  final String? hintText;
  final int? maxLines;
  final double? verticalPadding;
  final Color? bgColor;
  final bool enable;
  final Function(String)? onChanged;
  final TextEditingController? textEditingController;
  final Function()? onTap;
  final Widget? suffix;
  final String? errorText;
  final IconData? prefixIcon;
  final TextInputType? keyboardType;
  final bool obscureText;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      textInputAction: TextInputAction.done,
      maxLines: maxLines ?? 1,
      controller: textEditingController,
      onChanged: enable ? onChanged : null,
      keyboardType: keyboardType,
      obscureText: obscureText,
      validator: validator,

      decoration: InputDecoration(
        prefixIcon: prefixIcon != null ? Icon(prefixIcon, color: Colors.grey) : null,
        enabled: enable,
        contentPadding: EdgeInsets.symmetric(
            horizontal: 15, vertical: verticalPadding ?? 12),
        suffixIcon: suffixIcon,
        hintText: hintText,
        errorText: errorText,
        focusColor: bgColor,

        // Default border
        border: AppStyles.textFieldBorderStyle,

        // Enabled (when not focused)
        enabledBorder: AppStyles.textFieldBorderStyle,

        // Focused (when the user taps on it)
        focusedBorder: AppStyles.textFieldBorderStyle,

        filled: true,
        fillColor: bgColor,
      ),
    );
  }
}
