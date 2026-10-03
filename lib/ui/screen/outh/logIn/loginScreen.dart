import 'package:doctors_clinic/const/appcolors.dart';
import 'package:doctors_clinic/const/route.dart';
import 'package:doctors_clinic/ui/screen/outh/logIn/logIn_controller.dart';
import 'package:doctors_clinic/style/appStyle.dart';

import 'package:doctors_clinic/ui/widget/customButtonLogSing.dart';
import 'package:doctors_clinic/ui/widget/customTextFormField.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class LogIn extends GetView<LogInControllerImp> {
  const LogIn({super.key});

  @override
  Widget build(BuildContext context) {
    LogInControllerImp controller = Get.put(LogInControllerImp());
    return Scaffold(
      body: Container(
        color: AppColor.primaryColorTow,
        child: Stack(
          children: [
            Positioned(
              top: -100.h,
              left: -100.w,
              child: Container(
                width: 180.w,
                height: 280.h,
                decoration: BoxDecoration(
                  color: AppColor.colorbotton1,
                  borderRadius: BorderRadius.circular(150.r),
                ),
              ),
            ),
            Positioned(
              bottom: -100.h,
              right: -100.w,
              child: Container(
                width: 180.w,
                height: 280.h,
                decoration: BoxDecoration(
                  color: AppColor.primaryColorOne,
                  borderRadius: BorderRadius.circular(150.r),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                vertical: 70.h,
                horizontal: 20.w,
              ),
              child: ListView(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 25.h),
                      Text(
                        'SingIn'.tr,
                        style: AppStyle.headline1,
                      ),
                      SizedBox(height: 10.h),
                      Row(
                        children: [
                          Text(
                            'bodyOne'.tr,
                            style: AppStyle.textone,
                          ),
                          InkWell(
                            onTap: () {
                              Get.toNamed(AppRoutes.singUp);
                            },
                            child: Text(
                              'bodyTow'.tr,
                              style: AppStyle.textow,
                            ),
                          )
                        ],
                      ),
                      SizedBox(height: 32.h),
                      CustomTextFormField(
                        mycontrollrt: controller.phone,
                        label: 'lableOne'.tr,
                        hintext: 'hinTextOne'.tr,
                      ),
                      SizedBox(height: 15.h),
                      CustomTextFormField(
                        mycontrollrt: controller.passWord,
                        label: 'lableOne'.tr,
                        hintext: 'hinTextTow'.tr,
                      ),
                      SizedBox(height: 15.h),
                      CustomButtonLogSing(
                        text: 'bottonLogIn'.tr,
                        backgroundcolor: AppColor.primaryColorOne,
                        onPressed: () {
                          Get.toNamed(AppRoutes.homePage);
                        },
                      )
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
