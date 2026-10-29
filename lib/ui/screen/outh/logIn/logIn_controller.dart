import 'package:doctors_clinic/const/route.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class LogInController extends GetxController {
  login();
  goToSingup();
}

class LogInControllerImp extends LogInController {
  @override
  goToSingup() {
    Get.toNamed(AppRoutes.singUp);
  }

  late TextEditingController phone;
  late TextEditingController passWord;
  @override
  login() {}

  @override
  void onInit() {
    phone = TextEditingController();
    passWord = TextEditingController();
    super.onInit();
  }

  @override
  void dispose() {
    phone.dispose();
    passWord.dispose();
    super.dispose();
  }
}
