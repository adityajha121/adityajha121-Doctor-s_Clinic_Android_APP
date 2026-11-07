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
          color: AppColor.primaryColorTow,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 90,
                  backgroundImage: AssetImage(ImageAseet.logoEditAccount),
                ),
                const SizedBox(
                  height: 20,
                ),
                TextFormField(
                  controller: phonController,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                      labelText: 'labelText'.tr,
                      hintStyle: AppStyle.textone,
                      border: const OutlineInputBorder(),
                      prefixIcon: const Icon(
                        Icons.phone,
                        color: AppColor.colortext,
                      )),
                ),
                const SizedBox(
                  height: 20,
                ),
                TextFormField(
                  controller: passWordController,
                  obscureText: true,
                  decoration: InputDecoration(
                      labelText: 'labelTex'.tr,
                      hintStyle: AppStyle.textone,
                      border: const OutlineInputBorder(),
                      prefixIcon: const Icon(
                        Icons.lock,
                        color: AppColor.colortext,
                      )),
                ),
                const SizedBox(
                  height: 30,
                ),
                ElevatedButton.icon(
                    onPressed: () {
                      final phone = phonController.text;
                      final passWord = phonController.text;
                      print("Phone $phone \n PassWord $passWord");
                    },
                    icon: const Icon(
                      Icons.save,
                      color: Colors.white,
                    ),
                    label: Text(
                      'buttonSave'.tr,
                      style: AppStyle.textButtonStyle,
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 37, 179, 219),
                      padding: const EdgeInsets.symmetric(horizontal: 30),
                    ))
              ],
            ),
          ),
        ));
  }
}
