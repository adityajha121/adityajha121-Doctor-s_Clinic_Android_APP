import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LocaleController extends GetxController {
  RxString language = 'en'.obs;

  void changeLanguage(String langCode) {
    if (langCode == 'ar') {
      Get.updateLocale(Locale('ar', 'Ar'));
      language.value = 'ar';
    } else {
      Get.updateLocale(Locale('en', 'En'));
      language.value = 'en';
    }
  }
}
