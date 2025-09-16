import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppStyles {
  static BoxDecoration filterDecoration = BoxDecoration(
    borderRadius: BorderRadius.circular(30),
    border: Border.all(
        color: Colors.white
            .withValues(alpha: 0.3) // 0.3 * 255 = 76.5 → rounded to 77
        ),
  );

  static double commonRadius = 8.0;

  static BoxDecoration boxDecoration = BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(AppStyles.commonRadius),
    border: Border.all(color: Colors.grey[300]!, width: 1),
    boxShadow: [
      BoxShadow(
        color: Colors.grey.withValues(alpha: 0.2),
        spreadRadius: 0,
        blurRadius: 4,
        offset: const Offset(0, 4),
      ),
    ],
  );

  static const textFieldBorderStyle = OutlineInputBorder(
    borderSide: BorderSide(color: AppColors.border, width: 1),
    borderRadius: BorderRadius.all(Radius.circular(5)),
  );
}
