import 'package:doctors_clinic/const/route.dart';

import 'package:doctors_clinic/ui/screen/onboarding/onboardingScreen.dart';
import 'package:doctors_clinic/ui/screen/outh/AboutUS/aboutUsScreen.dart';
import 'package:doctors_clinic/ui/screen/outh/appountment/appointmentScreen.dart';
import 'package:doctors_clinic/ui/screen/outh/chooseLogInSingUp/choseLogInSingUp.dart';
import 'package:doctors_clinic/ui/screen/outh/home/homeScreen.dart';
import 'package:doctors_clinic/ui/screen/outh/langouge/langougeScreen.dart';
import 'package:doctors_clinic/ui/screen/outh/logIn/loginScreen.dart';
import 'package:doctors_clinic/ui/screen/outh/appountment/makeappointment.dart';
import 'package:doctors_clinic/ui/screen/outh/editAcount/ediAccountScreen.dart';
import 'package:doctors_clinic/ui/screen/outh/pages%20doctor/pageDoctorFive.dart';
import 'package:doctors_clinic/ui/screen/outh/pages%20doctor/pageDoctorFour.dart';
import 'package:doctors_clinic/ui/screen/outh/pages%20doctor/pageDoctorOne.dart';
import 'package:doctors_clinic/ui/screen/outh/pages%20doctor/pageDoctortow.dart';
import 'package:doctors_clinic/ui/screen/outh/pages%20doctor/pagedoctorThree.dart';

import 'package:doctors_clinic/ui/screen/outh/setting/settingScreen.dart';
import 'package:doctors_clinic/ui/screen/outh/profile/profileScreen.dart';
import 'package:doctors_clinic/ui/screen/outh/SingUp/singUpScreen.dart';
import 'package:doctors_clinic/ui/screen/splash_screen/splash.dart';
import 'package:flutter/material.dart';

Map<String, Widget Function(BuildContext)> routes = {
  AppRoutes.splashScreen: (context) => const SplashScreen(),
  AppRoutes.onboarding: (context) => const Onboarding(),
  AppRoutes.choseLogInSingIn: (context) => const ChoseLogInSingIn(),
  AppRoutes.login: (context) => const LogIn(),
  AppRoutes.singUp: (context) => const SingUp(),
  AppRoutes.homePage: (context) => const HomeScreen(),
  AppRoutes.appointmentspage: (context) => Appointmentspage(),
  AppRoutes.setting: (context) => const Setting(),
  AppRoutes.profile: (context) => const Profile(),
  AppRoutes.pagesDoctorOne: (context) => const PageDoctorOne(),
  AppRoutes.pagesDoctorTow: (context) => const PagesDoctorTow(),
  AppRoutes.pagesDoctorThree: (context) => const PagesDoctorThree(),
  AppRoutes.pagesDoctorFour: (context) => const PageDoctorFour(),
  AppRoutes.pagesDoctorFive: (context) => const PageDoctorFive(),
  AppRoutes.makeAppointment: (context) => const MakeAppointment(),
  AppRoutes.editAccount: (context) => const EditAccount(),
  AppRoutes.aboutUs: (context) => const AboutUs(),
  AppRoutes.language: (context) => const Langouge(),
};
