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
                      child: Container(
                        color: Colors.white,
                        child: ListTile(
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 16.w, vertical: 8.h),
                          leading: CircleAvatar(
                            radius: 35.r,
                            backgroundImage: AssetImage(
                              doctorProfilelist[index].images!,
                            ),
                            backgroundColor: AppColor.onBoardingtow,
                          ),
                          title: Text(
                            doctorProfilelist[index].name!.tr,
                            style: TextStyle(fontSize: 16.sp),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: 4.h),
                              Text(
                                doctorProfilelist[index].specialty!.tr,
                                style: TextStyle(fontSize: 14.sp),
                              ),
                              SizedBox(height: 2.h),
                              Text(
                                doctorProfilelist[index].hospital!.tr,
                                style: TextStyle(fontSize: 13.sp),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              ],
            );
          },
        ),
      ),
    );
  }
}
