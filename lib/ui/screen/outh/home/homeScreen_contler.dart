import 'package:doctors_clinic/const/route.dart';
import 'package:doctors_clinic/ui/screen/outh/appountment/appointmentScreen.dart';
import 'package:doctors_clinic/ui/screen/outh/home/homePage.dart';
import 'package:doctors_clinic/ui/screen/outh/setting/settingScreen.dart';
import 'package:doctors_clinic/ui/screen/outh/profile/profileScreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class HomeScreenController extends GetxController {
  changePage(int currentPage);
  gotopageDoctors();
}

class HomeScreenControllerImp extends HomeScreenController {
  int currentPage = 0;
  List<Widget> listPage = [
    const HomePage(),
    Appointmentspage(),
