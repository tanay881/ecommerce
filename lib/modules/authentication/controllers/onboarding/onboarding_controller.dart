import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class OnboardingController extends GetxController {
  static OnboardingController get instance => Get.find();

  // veriables
  final pageController = PageController();
  RxInt currentIndex = 0.obs;

  // Update current index when page scroll
  void updatePageIndicator(index) {
    currentIndex.value = index;
  }

  // Jump to specific dot for selected page
  void dotNavigationClick(index) {
    currentIndex.value = index;
    pageController.jumpToPage(index);
  }

  // Update current index to jump to the next page
  void nextPage() {
    if (currentIndex.value == 2) {
      return;
    }
    currentIndex.value++;
    pageController.jumpToPage(currentIndex.value);
  }

  // Update current index to jump to the skip page
  void skipPage() {
    currentIndex.value = 2;
    pageController.jumpToPage(currentIndex.value);
  }
}
