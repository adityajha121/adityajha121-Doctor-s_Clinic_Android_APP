import 'package:doctors_clinic/style/appStyle.dart';
import 'package:doctors_clinic/ui/widget/customButtonLogSing.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:doctors_clinic/const/appcolors.dart';
import 'package:doctors_clinic/ui/screen/outh/appountment/makeAppointment_controller.dart';

class MakeAppointment extends StatelessWidget {
  const MakeAppointment({super.key});

  @override
  Widget build(BuildContext context) {
    final MakeAppointmentcontrollerImp controller =
        Get.put(MakeAppointmentcontrollerImp());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Make Appointment'),
        backgroundColor: AppColor.primaryColorTow,
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
        color: AppColor.primaryColorTow,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("July", style: AppStyle.textThree),
            SizedBox(height: 16.h),
            Obx(() {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: controller.availableDates.map((dateInfo) {
                  bool isSelected =
                      controller.selectedDate.value == dateInfo["date"];
                  return GestureDetector(
                    onTap: () => controller.selectDate(dateInfo["date"]!),
                    child: Column(
                      children: [
                        Container(
                          padding: EdgeInsets.all(8.w),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColor.primaryColorOne
                                : Colors.white,
                            borderRadius: BorderRadius.circular(8.r),
                            border: Border.all(color: Colors.grey.shade400),
                          ),
                          child: Text(
                            dateInfo["date"]!,
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                              color: isSelected ? Colors.white : Colors.black,
                            ),
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          dateInfo["day"]!,
                          style: TextStyle(
                            color: isSelected
                                ? AppColor.primaryColorOne
                                : Colors.black,
                            fontSize: 14.sp,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              );
            }),
            SizedBox(height: 32.h),
            const Text("Select a time slot:", style: AppStyle.textThree),
            SizedBox(height: 12.h),
            Obx(() {
              return Wrap(
                spacing: 12.w,
                runSpacing: 12.h,
                children: controller.availableTimes.map((time) {
                  bool isSelected = controller.selectedTime.value == time;
                  return GestureDetector(
                    onTap: () => controller.selectTime(time),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 10.h,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColor.primaryColorOne
                            : Colors.white,
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(color: Colors.grey.shade400),
                      ),
                      child: Text(
                        time,
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.black,
                          fontSize: 16.sp,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              );
            }),
            SizedBox(height: 32.h),
            Center(
              child: ElevatedButton(
                onPressed: controller.selectedDate.value != null &&
                        controller.selectedTime.value != null
                    ? () {
                        Get.snackbar(
                          "Appointment Set",
                          "Date: ${controller.selectedDate.value} at ${controller.selectedTime.value}",
                          snackPosition: SnackPosition.BOTTOM,
                        );
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
                child: CustomButtonLogSing(
                  text: "Make Appoinment",
                  backgroundcolor: AppColor.primaryColorOne,
                  onPressed: () {
                    controller.gotoHomepage();
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
