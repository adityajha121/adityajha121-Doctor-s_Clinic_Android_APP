import 'package:doctors_clinic/const/appcolors.dart';
import 'package:doctors_clinic/ui/screen/outh/chooseLogInSingUp/chooseSinglogin_controller.dart';
import 'package:doctors_clinic/style/appStyle.dart';
import 'package:doctors_clinic/ui/widget/customButtonLogSing.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChoseLogInSingIn extends GetView<ChangSingInLogInImp> {
  const ChoseLogInSingIn({super.key});

  @override
  Widget build(BuildContext context) {
    ChangSingInLogInImp controller = Get.put(ChangSingInLogInImp());
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
                gradient: LinearGradient(colors: [
              AppColor.primaryColorTow,
              AppColor.primaryColorOne
            ], begin: Alignment.topRight, end: Alignment.bottomCenter)),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Gerda",
                    style:
                        GoogleFonts.adamina(textStyle: AppStyle.headlineTow)),
                SizedBox(
                  height: 200.h,
                ),
                CustomButtonLogSing(
                  text: 'SingUp'.tr,
                  backgroundcolor: AppColor.colorbotton1,
                  onPressed: () {
                    controller.goToPageSingUp();
                  },
                ),
                SizedBox(
                  height: 16.h,
                ),
                CustomButtonLogSing(
                  text: 'LogIn'.tr,
                  backgroundcolor: AppColor.primaryColorOne,
                  onPressed: () {
                    controller.goTopageLogIn();
                  },
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
