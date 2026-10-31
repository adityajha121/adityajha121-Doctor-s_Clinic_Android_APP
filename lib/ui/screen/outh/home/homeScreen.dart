import 'package:doctors_clinic/ui/screen/outh/home/homeScreen_contler.dart';
import 'package:doctors_clinic/ui/widget/customButtomAppBarHome.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(HomeScreenControllerImp());
    return GetBuilder<HomeScreenControllerImp>(
        builder: ((controller) => Scaffold(
            bottomNavigationBar: const CustomButtomAppBarHome(),
            body: controller.listPage.elementAt(controller.currentPage))));
  }
}
