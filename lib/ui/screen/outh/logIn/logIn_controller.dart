import 'package:doctors_clinic/const/route.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class LogInController extends GetxController {
  login();
  goToSingup();
}

class LogInControllerImp extends LogInController {
  @override
