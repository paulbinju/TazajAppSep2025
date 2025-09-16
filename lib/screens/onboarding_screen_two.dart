import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:tazaj/utils/app_colors.dart';
import 'package:tazaj/utils/app_images.dart';
import 'package:tazaj/utils/app_sizes.dart';
import 'package:tazaj/widgets/text.dart';

import 'elevated_button.dart';
import 'main_navigation.dart';

class OnboardingScreenTwo extends StatelessWidget {
  const OnboardingScreenTwo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.onboardingScreenTwo,
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.all(AppSizes.screenHorizontalPadding),
          height: AppSizes.getScreenHeight(context) * 0.9,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Align(
                  alignment: Alignment.centerRight,
                  child: COutLineButton()),
              Transform.translate(
                offset: Offset(0, 0),
                child: Lottie.asset(
                  'assets/animations/apple.json',
                  height: 300,
                  fit: BoxFit.contain,
                ),
              ),
              Transform.translate(
                offset: Offset(0, -30),
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: 40, horizontal: 30),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Discover thousands of products \nat the best prices.',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.normal,
                          color: Colors.grey[700],
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 30),
                      CElevatedButton(
                        onPressed: () {
                          // Navigate to main navigation
                          Navigator.pushReplacementNamed(context, '/main');
                        },
                        txt: 'Shop Now',
                        bgColor: Colors.red,
                        fgColor: Colors.white,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
