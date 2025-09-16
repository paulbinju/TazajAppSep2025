import 'package:flutter/material.dart';

import '../utils/app_sizes.dart';

class CText extends StatelessWidget {
  const CText(
      {super.key,
      required this.txt,
      this.size,
      this.family,
      this.weight,
      this.color,
      this.decoration,
      this.align,
      this.overflow,
      this.maxLines,
      this.softWrap = true});

  final String txt;
  final String? family;
  final double? size;
  final FontWeight? weight;
  final Color? color;
  final TextDecoration? decoration;
  final TextAlign? align;
  final TextOverflow? overflow;
  final int? maxLines;
  final bool softWrap;

  @override
  Widget build(BuildContext context) {

    return Text(
      txt,
      // context.tr(txt),

      textAlign: align,
      // softWrap: softWrap,
      //     style: defaultStyle?.copyWith(
      //   fontFamily: family,
      //   fontSize: size,
      //   fontWeight: weight,
      //   color: color,
      //   decoration: decoration,
      // ),
      style: TextStyle(
        fontFamily: family,

        // fontSize: size,
        // fontSize:
        //     size != null ? size! * ScaleSize.textScaleFactor(context) : null,

        fontSize: size,
        fontWeight: weight,
        color: color,
        decoration: decoration,
      ),
      maxLines: maxLines,
      textScaler: TextScaler.linear(AppSizes.textScaleFactor(context)),
    );
  }
}
