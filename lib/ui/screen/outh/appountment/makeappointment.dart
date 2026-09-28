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
