import 'package:doctors_clinic/ui/screen/onboarding/onBoarding_Conttroler.dart';
import 'package:doctors_clinic/ui/screen/onboarding/onBoardingList.dart';
import 'package:doctors_clinic/style/appStyle.dart';
import 'package:doctors_clinic/ui/widget/customBotton.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Onboarding extends GetView<OnboardingControllerImp> {
  const Onboarding({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(OnboardingControllerImp());

    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 60.h),
        child: SafeArea(
          child: PageView.builder(
            controller: controller.pageController,
            onPageChanged: (val) {
              controller.onPageChanged(val);
            },
