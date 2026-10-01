import 'dart:async';
import 'package:doctors_clinic/const/route.dart';
import 'package:doctors_clinic/generated/imgAssets.dart';
import 'package:doctors_clinic/style/appStyle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // استيراد المكتبة

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 7), () {
      Get.toNamed(AppRoutes.onboarding);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 40.w,
          vertical: 120.h,
        ),
        child: Column(
          children: [
            Row(
              children: [
                Text(
                  'textTitileOne'.tr,
                  style: GoogleFonts.acme(
                    textStyle: AppStyle.headline1.copyWith(fontSize: 28.sp),
                  ),
                ),
                Text(
                  'textTitileTow'.tr,
                  style: GoogleFonts.acme(
                    textStyle: AppStyle.headline2.copyWith(fontSize: 28.sp),
                  ),
                ),
              ],
            ),
            Center(
              child: Text(
                'textTitileThree'.tr,
                style: GoogleFonts.acme(
                  textStyle: AppStyle.headline1.copyWith(fontSize: 32.sp),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'textBody'.tr,
              style: AppStyle.bodylineone.copyWith(
                fontSize: 14.sp,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            CircleAvatar(
              radius: 150.w,
              backgroundImage: const AssetImage(ImageAseet.splash),
            ),
          ],
        ),
      ),
    );
  }
}
