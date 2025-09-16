import 'dart:async';

import 'package:flutter/material.dart';
import 'package:tazaj/utils/app_images.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Start a timer of 2 seconds, then navigate to Onboarding
    Timer(const Duration(seconds: 2), () {
      Navigator.of(context).pushReplacementNamed('/onboarding');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Image.asset(
                AppImages.logo,
                width: 150,
                height: 150,
              ),
            ),
            SizedBox(
              height: 15,
            ),
            // const Spacer(),
            Center(
              child: Image.asset(
                AppImages.brandName,
                // width: 200,
                // height: 200,
              ),
            ),
            const SizedBox(height: 20),
          ]),
    );
  }
}
