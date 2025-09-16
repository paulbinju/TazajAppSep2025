import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomSvg extends StatelessWidget {
  const CustomSvg({
    super.key,
    required this.img,
    this.color,
    this.width,
    this.height,
  });

  final String img;
  final Color? color;
  final double? width;
  final double? height;
  //
  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      width: width,
      height: height,
      color: color,
      img,

      // colorFilter:
      //     ColorFilter.mode(color??AppColors, BlendMode.srcIn),

      // width: 24, // Specify width
      // height: 24, // Specify height
    );
  }
}
