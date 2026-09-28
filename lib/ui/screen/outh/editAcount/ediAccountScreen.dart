import 'package:doctors_clinic/const/appcolors.dart';
import 'package:doctors_clinic/generated/imgAssets.dart';
import 'package:doctors_clinic/style/appStyle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditAccount extends StatelessWidget {
  const EditAccount({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController phonController = TextEditingController();
    final TextEditingController passWordController = TextEditingController();
    return Scaffold(
        appBar: AppBar(
          backgroundColor: AppColor.primaryColorTow,
          title: Text(
            'appbartext'.tr,
            style: AppStyle.textappbar,
          ),
        ),
        body: Container(
