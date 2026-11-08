import 'package:doctors_clinic/const/appcolors.dart';
import 'package:doctors_clinic/ui/screen/onboarding/onBoarding_Conttroler.dart';
import 'package:doctors_clinic/style/appStyle.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

class CustomBottobn extends GetView<OnboardingControllerImp> {
  const CustomBottobn({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Stack(children: [
      Container(
        height: 55,
        width: 350,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(40),
            color: AppColor.primaryColorTow),
      ),
      const SizedBox(
        height: 8,
      ),
      Container(
        height: 55,
        width: 220,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(40),
            color: AppColor.onBoardingone),
        child: MaterialButton(
          onPressed: () {
            controller.next();
          },
          child: Center(
              child: Text(
            style: AppStyle.textButtonStyle,
            'onBourdingButton'.tr,
          )),
        ),
      )
    ]));
  }
}
