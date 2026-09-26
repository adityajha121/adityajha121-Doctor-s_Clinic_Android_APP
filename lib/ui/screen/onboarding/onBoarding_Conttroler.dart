import 'package:doctors_clinic/const/route.dart';
import 'package:doctors_clinic/ui/screen/onboarding/onBoardingList.dart';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

abstract class OnboardingController extends GetxController {
  next();
  onPageChanged(int index);
}

class OnboardingControllerImp extends OnboardingController {
  late PageController pageController;
  int curentPage = 0;
  @override
  next() {
    curentPage++;
    if (curentPage > onboardingList.length - 1) {
      Get.offAllNamed(AppRoutes.choseLogInSingIn);
    } else {
      pageController.animateToPage(curentPage,
          duration: const Duration(milliseconds: 900), curve: Curves.easeInOut);
    }
  }

  @override
  onPageChanged(int index) {
    update();
  }

  @override
  void onInit() {
    pageController = PageController();
    super.onInit();
  }
}
