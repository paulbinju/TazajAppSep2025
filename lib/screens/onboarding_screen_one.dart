import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:tazaj/utils/app_colors.dart';
import 'package:tazaj/utils/app_sizes.dart';
import 'package:tazaj/widgets/text.dart';

import 'elevated_button.dart';
import 'main_navigation.dart';

class OnboardingScreenOne extends StatelessWidget {
  const OnboardingScreenOne({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.onboardingScreenOne,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(AppSizes.screenHorizontalPadding),
          child: Container(
            height: AppSizes.getScreenHeight(context) * 0.8,
            // color: Colors.red,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Align(
                    alignment: Alignment.centerRight,
                    child: COutLineButton(
                      outlineColor: Colors.black,
                    )),
                Column(
                  children: [
                    CText(
                      txt: 'Welcome to',
                      size: 30,
                      weight: FontWeight.w700,
                    ),
                    CText(
                      txt: 'tazaj',
                      size: 30,
                      weight: FontWeight.w700,
                    ),
                  ],
                ),
                Lottie.asset(
                  'assets/animations/pineapple.json',
                  height: 250,
                  fit: BoxFit.contain,
                ),
                Column(
                  children: [
                    CText(
                      txt: 'Buy Fresh. Eat Well',
                      size: 22,
                      weight: FontWeight.w400,
                    ),
                    CText(
                      txt: 'Fruits & Vegetables',
                      size: 16,
                    ),
                  ],
                ),
                Container(
                  height: 150,
                  width: double.maxFinite,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(17),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CText(
                        txt: 'Enjoy secure payments and \nhassle-free returns.',
                        // size: 20,
                        align: TextAlign.center,
                      ),
                      SizedBox(
                        height: 15,
                      ),
                      CElevatedButton(
                        bgColor: AppColors.onboardingScreenTwo,
                        fgColor: Colors.white,
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const MainNavigation(),
                            ),
                          );
                        },
                        txt: 'Explore Now',
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
