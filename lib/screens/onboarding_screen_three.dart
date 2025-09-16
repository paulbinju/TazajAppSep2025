import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:tazaj/utils/app_colors.dart';
import 'package:tazaj/utils/app_sizes.dart';
import 'package:tazaj/widgets/text.dart';

import 'elevated_button.dart';
import 'main_navigation.dart';

class OnboardingScreenThree extends StatelessWidget {
  const OnboardingScreenThree({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.onboardingScreenThree,
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.all(AppSizes.screenHorizontalPadding),
          height: AppSizes.getScreenHeight(context) * 0.85,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Align(alignment: Alignment.centerRight, child: COutLineButton()),
              Column(
                children: [
                  SizedBox(height: 5),
                  Lottie.asset(
                    'assets/animations/delivery.json',
                    height: 230,
                    fit: BoxFit.contain,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Container(
                      width: double.infinity,
                      constraints: const BoxConstraints(maxWidth: 400),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding:
                            const EdgeInsets.all(20.0).copyWith(bottom: 20),
                        child: Column(
                          // mainAxisSize: MainAxisSize.min,
                          children: [
                            // Location pin icon
                            Icon(
                              Icons.location_on,
                              color: Colors.red,
                              size: 50,
                            ),
                            const SizedBox(height: 15),

                            // "delivery to" text
                            Text(
                              'Delivery to',
                              style: TextStyle(
                                fontSize: 20,
                                color: AppColors.greyText,
                                fontWeight: FontWeight.w400,
                              ),
                            ),

                            // "Your Doorstep" text
                            Text(
                              'Your Doorsteps',
                              style: TextStyle(
                                fontSize: 20,
                                color: AppColors.greyText,
                                fontWeight: FontWeight.w400,
                              ),
                            ),

                            const SizedBox(height: 8),

                            // Description text
                            Text(
                              'Fresh, quality products delivered fast. Easy,\nreliable, and right to your doorstep.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColors.greyText,
                                height: 1.2,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
