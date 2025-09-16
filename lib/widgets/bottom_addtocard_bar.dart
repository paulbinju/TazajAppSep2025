import 'package:flutter/material.dart';

class BottomBar extends StatelessWidget {
  const BottomBar(
      {super.key, required this.leftWidget, required this.rightRight});
  final Widget leftWidget;
  final Widget rightRight;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey[200], // Your desired background color
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8), // Optional
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          leftWidget
          
          ,
          rightRight
          
        ],
      ),
    );
  }
}
