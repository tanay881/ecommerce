import 'package:ecommerce/commons/widgets/button/elevated_button.dart';
import 'package:ecommerce/modules/authentication/views/widgets/on_boarding_page.dart';
import 'package:ecommerce/utils/constants/images.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/constants/texts.dart';
import 'package:ecommerce/utils/helpers/device_helpers.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:flutter/material.dart';

class OnBoardingView extends StatelessWidget {
  const OnBoardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// Scrollable Page
          PageView(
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
        ],
      ),
    );
  }
}

class OnBoardingSmoothIndicator extends StatelessWidget {
  const OnBoardingSmoothIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: UDeviceHelpers.getBottomNavigationBarHeight() * 4,
      left: UDeviceHelpers.getScreenWidth(context) / 2.5,
      child: SmoothPageIndicator(
        controller: PageController(),
        count: 3,
        effect: ExpandingDotsEffect(dotHeight: 6.0),
      ),
    );
  }
}

class OnBoardingNextButton extends StatelessWidget {
  const OnBoardingNextButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: USizes.spaceBtwItems / 2,
      child: UElevatedButton(onPressed: () {}, child: Text('Next')),
    );
  }
}
