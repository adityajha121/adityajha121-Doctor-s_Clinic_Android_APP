import 'package:doctors_clinic/services/services.dart';
import 'package:doctors_clinic/ui/screen/splash_screen/splash.dart';
import 'package:doctors_clinic/utils/mytranslations.dart';
import 'package:doctors_clinic/utils/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initialServices();
  runApp(const MyApp());
