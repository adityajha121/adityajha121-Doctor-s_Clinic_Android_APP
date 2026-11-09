import 'package:doctors_clinic/const/appcolors.dart';
import 'package:doctors_clinic/ui/screen/outh/appountment/appointments_controller.dart';
import 'package:doctors_clinic/style/appStyle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Appointmentspage extends StatelessWidget {
  final TextEditingController searchController = TextEditingController();
  final SearhController searchCtrl = Get.put(SearhController());

  Appointmentspage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'textTop'.tr,
          style: AppStyle.textappbar.copyWith(fontSize: 20.sp),
        ),
        backgroundColor: AppColor.primaryColorTow,
      ),
      body: Container(
        color: AppColor.primaryColorTow,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: searchController,
                        decoration: InputDecoration(
                          hintText: 'SearchHinText'.tr,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(width: 10.w),
                    ElevatedButton(
                      onPressed: () {
                        searchCtrl.search(searchController.text);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        padding: EdgeInsets.all(16.r),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                      ),
                      child: Icon(
                        Icons.search,
                        color: AppColor.colortext,
                        size: 24.sp,
                      ),
                    ),
                  ],
                ),
              ),
              Obx(
                () => Padding(
                  padding: EdgeInsets.all(9.w),
                  child: ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: searchCtrl.filteredAppointments.length,
                    itemBuilder: (context, index) {
                      final appt = searchCtrl.filteredAppointments[index];
                      return Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 5.w, vertical: 10.h),
                        child: Container(
                          height: 140.h,
                          width: 215.w,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 10.w, vertical: 10.h),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Data\n${appt.data}",
                                      style: AppStyle.textThree
                                          .copyWith(fontSize: 14.sp),
                                    ),
                                    SizedBox(width: 30.w),
                                    Text(
                                      "Time\n ${appt.time}",
                                      style: AppStyle.textThree
                                          .copyWith(fontSize: 14.sp),
                                    ),
                                    SizedBox(width: 32.w),
                                    Text(
                                      " Doctor\n ${appt.doctorname!}",
                                      style: AppStyle.textThree
                                          .copyWith(fontSize: 14.sp),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 20.h),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Id\n ${appt.id!}",
                                      style: AppStyle.textThree
                                          .copyWith(fontSize: 14.sp),
                                    ),
                                    SizedBox(width: 87.w),
                                    Text(
                                      " Diagnosis\n ${appt.diagnosis!}",
                                      style: AppStyle.textThree
                                          .copyWith(fontSize: 14.sp),
                                    ),
                                    SizedBox(width: 28.w),
                                    Container(
                                      height: 50.h,
                                      width: 90.w,
                                      decoration: BoxDecoration(
                                        color: _getColorStuts(appt.status!),
                                        borderRadius:
                                            BorderRadius.circular(15.r),
                                      ),
                                      child: Center(
                                        child: Text(
                                          "${appt.status}",
                                          style: AppStyle.textfour
                                              .copyWith(fontSize: 12.sp),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Color _getColorStuts(String status) {
  switch (status) {
    case "popular":
      return AppColor.colorbotton1;
    case "unacceptab":
      return const Color.fromARGB(255, 255, 144, 96);
    case "On hold":
      return AppColor.colorbotton2;
    default:
      return Colors.grey;
  }
}
