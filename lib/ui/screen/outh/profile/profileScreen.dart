import 'package:doctors_clinic/ui/screen/outh/profile/profileList.dart';
import 'package:doctors_clinic/style/appStyle.dart';
import 'package:flutter/material.dart';
import 'package:doctors_clinic/const/appcolors.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primaryColorTow,
      appBar: AppBar(
        backgroundColor: AppColor.primaryColorTow,
        title: Text(
          'text'.tr,
          style: AppStyle.textappbar,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.only(top: 20.h),
        child: ListView.builder(
          itemCount: doctorProfilelist.length,
          itemBuilder: (context, index) {
            return Column(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Card(
                      margin: EdgeInsets.symmetric(vertical: 10.h),
