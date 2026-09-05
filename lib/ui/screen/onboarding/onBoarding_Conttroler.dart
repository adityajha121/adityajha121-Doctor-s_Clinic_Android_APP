import 'package:doctors_clinic/const/route.dart';
import 'package:doctors_clinic/ui/screen/onboarding/onBoardingList.dart';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

abstract class OnboardingController extends GetxController {
  next();
  onPageChanged(int index);
}

class OnboardingControllerImp extends OnboardingController {
