import 'package:doctors_clinic/const/appcolors.dart';
import 'package:doctors_clinic/ui/screen/outh/SingUp/singUp_controller.dart';
import 'package:doctors_clinic/style/appStyle.dart';

import 'package:doctors_clinic/ui/widget/customButtonLogSing.dart';
import 'package:doctors_clinic/ui/widget/customTextFormField.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SingUp extends StatelessWidget {
  const SingUp({super.key});

  @override
  Widget build(BuildContext context) {
    SingUpControllerInp controller = Get.put(SingUpControllerInp());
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
                        'textSingUp'.tr,
                        style: AppStyle.headline1,
                      ),
                      SizedBox(height: 10.h),
                      Row(
                        children: [
                          Text(
                            'body1'.tr,
                            style: AppStyle.textone,
                          ),
                          InkWell(
                            child: Text(
                              'body2'.tr,
                              style: AppStyle.textow,
                            ),
                            onTap: () {
                              controller.goTopageLogin();
                            },
                          )
                        ],
                      ),
                      SizedBox(height: 32.h),
                      CustomTextFormField(
                        label: 'lable1'.tr,
                        hintext: 'hinText1'.tr,
                        mycontrollrt: controller.firsName,
                      ),
                      CustomTextFormField(
                        label: 'lable2'.tr,
                        hintext: 'hinText2'.tr,
                        mycontrollrt: controller.lastName,
                      ),
                      CustomTextFormField(
                        label: 'lable3'.tr,
                        hintext: 'hinText3'.tr,
                        mycontrollrt: controller.phone,
                      ),
                      CustomTextFormField(
                        label: 'lable4'.tr,
                        hintext: 'hinText4'.tr,
                        mycontrollrt: controller.age,
                      ),
                      CustomTextFormField(
                        label: 'lable5'.tr,
                        hintext: 'hinText5'.tr,
                        mycontrollrt: controller.passWord,
                      ),
                      SizedBox(height: 15.h),
                      CustomButtonLogSing(
                        text: 'bottonSingIn'.tr,
                        backgroundcolor: AppColor.primaryColorOne,
                        onPressed: () {
                          controller.goTopageLogin();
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
