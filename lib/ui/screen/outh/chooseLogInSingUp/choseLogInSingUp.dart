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
