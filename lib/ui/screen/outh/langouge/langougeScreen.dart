import 'package:doctors_clinic/const/appcolors.dart';
import 'package:doctors_clinic/ui/screen/outh/langouge/langouge_controller.dart';
import 'package:doctors_clinic/style/appStyle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Langouge extends StatelessWidget {
  const Langouge({super.key});

  @override
  Widget build(BuildContext context) {
    final LocaleController localeController = Get.put(LocaleController());

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.primaryColorTow,
        title: Text(
          'langouge'.tr,
          style: AppStyle.bodylineTow,
        ),
      ),
      body: Container(
        color: AppColor.primaryColorTow,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'settings'.tr,
                    style: AppStyle.text1,
                  ),
                  Obx(
                    () => Switch(
                      value: localeController.language.value == 'ar',
                      onChanged: (bool value) {
                        localeController.changeLanguage(value ? 'ar' : 'en');
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
