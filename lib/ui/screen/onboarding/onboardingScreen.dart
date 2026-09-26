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
            itemCount: onboardingList.length,
            itemBuilder: (context, i) => Column(
              children: [
                SizedBox(height: 40.h),
                Image.asset(onboardingList[i].image!),
                SizedBox(height: 30.h),
                Text(
                  onboardingList[i].titel!,
                  style: AppStyle.headlineone,
                ),
                SizedBox(height: 20.h),
                Text(
                  onboardingList[i].subtitel!,
                  style: AppStyle.bodylineone,
                ),
                SizedBox(height: 70.h),
                const CustomBottobn(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
