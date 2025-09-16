import 'package:flutter/material.dart';
import 'package:tazaj/screens/main_navigation.dart';

import '../utils/app_fonts.dart';
import '../widgets/text.dart';

class CElevatedButton extends StatelessWidget {
  const CElevatedButton({
    super.key,
    this.instanceId,
    required this.txt,
    required this.onPressed,
    this.isLoading = false,
    this.txtSize,
    this.iconSize,
    required this.bgColor,
    required this.fgColor,
    this.prefixIcon,
    this.postIcon,
    this.loadIndictor = false,
  });
  final int? instanceId;
  final String txt;
  final void Function()? onPressed;
  final Color? bgColor;
  final Color? fgColor;
  final double? txtSize;
  final double? iconSize;
  final bool isLoading;
  final Widget? prefixIcon;
  final IconData? postIcon;
  final bool loadIndictor;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        foregroundColor: fgColor,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(30.0)),
      ),
      onPressed: onPressed,
      child: prefixIcon !=null?  Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          prefixIcon!,
          SizedBox(
            width: 15,
          ),
          CText(
            txt: txt,
            size: txtSize,
          ),
        ],
      ):CText(
            txt: txt,
            size: txtSize,
          ) ,
    );
  }
}

// void showErrorSnackbar(BuildContext context, String message) {
//   ScaffoldMessenger.of(context).showSnackBar(
//     SnackBar(
//       content: Text(
//         message,
//         style: TextStyle(color: Colors.white),
//       ),
//       backgroundColor: Colors.red,
//       behavior: SnackBarBehavior.floating, // Makes it float above UI
//       margin: EdgeInsets.all(16), // Adds margin
//       duration: Duration(seconds: 3), // Auto-dismiss after 3 sec
//     ),
//   );
// }

// class TestButton extends StatelessWidget {
//   const TestButton({super.key, required this.onPressed});

//   final Function()? onPressed;

//   @override
//   Widget build(BuildContext context) {
//     return ElevatedButton(
//         onPressed: onPressed, child: CText(txt: 'Test Button'));
//   }
// }

class COutLineButton extends StatelessWidget {
  const COutLineButton(
      {super.key, this.outlineColor = Colors.white,});
  final Color outlineColor;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: () {
        Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) => MainNavigation(),
            ),
            (route) => false);
      },
      style: OutlinedButton.styleFrom(
        side: BorderSide(
            color: outlineColor, width: 2), // Outline color and thickness
      ),
      child: CText(
        txt: 'Skip',
        color: outlineColor,
      ),
    );
  }
}
