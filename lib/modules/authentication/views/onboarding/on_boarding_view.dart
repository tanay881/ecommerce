import 'package:ecommerce/modules/authentication/controllers/onboarding/onboarding_controller.dart';
import 'package:ecommerce/modules/authentication/views/onboarding/widgets/on_boarding_next_button.dart';
import 'package:ecommerce/modules/authentication/views/onboarding/widgets/on_boarding_page.dart';
import 'package:ecommerce/modules/authentication/views/onboarding/widgets/on_boarding_skip_button.dart';
import 'package:ecommerce/modules/authentication/views/onboarding/widgets/on_boarding_smooth_indicator.dart';
import 'package:ecommerce/utils/constants/images.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/constants/texts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnBoardingView extends StatelessWidget {
  const OnBoardingView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnboardingController());
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: USizes.defaultSpace),
        child: Stack(
          children: [
            /// Scrollable Page
            PageView(
              controller: controller.pageController,
              onPageChanged: controller.updatePageIndicator,
              children: [
                OnBoardingPage(
                  animation: UImages.onBoardingImage1,
                  title: UTexts.onBoardingTitle1,
                  subtitle: UTexts.onBoardingSubTitle1,
                ),
                OnBoardingPage(
                  animation: UImages.onBoardingImage2,
                  title: UTexts.onBoardingTitle2,
                  subtitle: UTexts.onBoardingSubTitle2,
                ),
                OnBoardingPage(
                  animation: UImages.onBoardingImage3,
                  title: UTexts.onBoardingTitle3,
                  subtitle: UTexts.onBoardingSubTitle3,
                ),
              ],
            ),

            // Smooth Indicator
            OnBoardingSmoothIndicator(),

            // Bottom Button
            OnBoardingNextButton(),

            // Skip Button
            OnBoardingSkipButton(),
          ],
        ),
      ),
    );
  }
}
