import 'package:doctors_clinic/const/appcolors.dart';
import 'package:doctors_clinic/ui/screen/outh/setting/setting_controller.dart';
import 'package:doctors_clinic/style/appStyle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Setting extends StatelessWidget {
  const Setting({super.key});

  @override
  Widget build(BuildContext context) {
    SettingControllerImp controller = Get.put(SettingControllerImp());

    return Scaffold(
      body: Container(
        color: AppColor.primaryColorTow,
        child: ListView(
          children: [
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Container(
                  height: Get.width / 2,
                  color: AppColor.primaryColorOne,
                ),
              ],
            ),
            SizedBox(height: 100.h),
            Container(
              color: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ListTile(
                    onTap: () {
                      controller.goTopPageAboutUs();
                    },
                    title: Text('about'.tr,
                        style: AppStyle.textThree.copyWith(fontSize: 16.sp)),
                    trailing: Icon(
                      Icons.help_outline_rounded,
                      color: AppColor.primaryColorOne,
                      size: 24.sp,
                    ),
                  ),
                  Divider(height: 1.h),
                  ListTile(
                    onTap: () {
                      controller.goToPageEditAccount();
                    },
                    title: Text('edit'.tr,
                        style: AppStyle.textThree.copyWith(fontSize: 16.sp)),
                    trailing: Icon(
                      Icons.read_more_sharp,
                      color: AppColor.primaryColorOne,
                      size: 24.sp,
                    ),
                  ),
                  Divider(height: 1.h),
                  ListTile(
                    onTap: () {
                      controller.goTopPagelangouge();
                    },
                    title: Text('Language'.tr,
                        style: AppStyle.textThree.copyWith(fontSize: 16.sp)),
                    trailing: Icon(
                      Icons.language,
                      color: AppColor.primaryColorOne,
                      size: 24.sp,
                    ),
                  ),
                  Divider(height: 1.h),
                  ListTile(
                    onTap: () {
                      controller.logout();
                    },
                    title: Text('Logout'.tr,
                        style: AppStyle.textThree.copyWith(fontSize: 16.sp)),
                    trailing: Icon(
                      Icons.exit_to_app,
                      color: AppColor.primaryColorOne,
                      size: 24.sp,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
