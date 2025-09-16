import 'dart:math';

import 'package:flutter/widgets.dart';

class AppSizes {
  // static double mobileScreenHorizontalPadding = 16;
  // static double mobileScreenVerticalPadding = 20;

  // static double tabletScreenHorizontalPadding = 50;
  // static double tabletScreenVerticalPadding = 20;

  // static double desktopScreenHorizontalPadding = 50;
  // static double desktopScreenVerticalPadding = 20;

  static double screenHorizontalPadding = 20;
  static double screenVerticalPadding = 20;

  static double containerVerticalPadding = 10;
  static double containerHorizontalPadding = 15;

  static double getScreenWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  static double getScreenHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  static EdgeInsets Function(Size) chartPadding(BuildContext context) {
    return (Size size) {
      // final leftPadding = getValueForScreenType<double>(
      //   context: context,
      //   mobile: 36,
      //   tablet: 36 + 34,
      //   desktop: 36 + 34,
      // );
      // final rightPadding = getValueForScreenType<double>(
      //   context: context,
      //   mobile: 16,
      //   tablet: 16 + 34,
      //   desktop: 16 + 34,
      // );

      return EdgeInsets.fromLTRB(36, 0, 16, 16);
    };
  }

  Widget getCustomResponsiveWidget({
    required BuildContext context,
    required Widget mobile,
    required Widget tablet,
    required Widget desktop,
  }) {
    double width = MediaQuery.of(context).size.width;

    if (width < 500) {
      return mobile; // Custom mobile breakpoint
    } else if (width < 1024) {
      return tablet;
    } else {
      return desktop;
    }
  }

  static double textScaleFactor(BuildContext context,
      {double maxTextScaleFactor = 1.2}) {
    final width = MediaQuery.of(context).size.width;
    double val = (width / 1400) *
        maxTextScaleFactor; // Scales text based on screen width

    // return val.clamp(0.8, maxTextScaleFactor); // allows downscaling

    return max(
        1,
        min(val,
            maxTextScaleFactor)); // Limits the scaling factor between 1 and maxTextScaleFactor
  }
}

extension ScreenSize on BuildContext {
  double get sw => MediaQuery.of(this).size.width;
  double get sh => MediaQuery.of(this).size.height;
}
