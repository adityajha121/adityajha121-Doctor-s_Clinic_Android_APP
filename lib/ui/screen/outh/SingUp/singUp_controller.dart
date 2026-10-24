import 'package:doctors_clinic/const/route.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class SingUpController extends GetxController {
  singUp();
  goTopageLogin();
}

class SingUpControllerInp extends SingUpController {
  @override
  goTopageLogin() {
    Get.toNamed(AppRoutes.login);
  }

  late TextEditingController firsName;
  late TextEditingController lastName;
  late TextEditingController phone;
  late TextEditingController age;
  late TextEditingController passWord;
  @override
  singUp() {}

  @override
  void onInit() {
    firsName = TextEditingController();
    lastName = TextEditingController();
    phone = TextEditingController();
    age = TextEditingController();
    passWord = TextEditingController();
    super.onInit();
  }

  @override
  void dispose() {
    lastName.dispose();
    firsName.dispose();
    phone.dispose();
    age.dispose();
    passWord.dispose();
    super.dispose();
  }
}
