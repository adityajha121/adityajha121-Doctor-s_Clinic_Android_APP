import 'package:doctors_clinic/const/appcolors.dart';
import 'package:doctors_clinic/ui/screen/outh/home/homePage_controller.dart';
import 'package:doctors_clinic/generated/imgAssets.dart';
import 'package:doctors_clinic/style/appStyle.dart';
import 'package:doctors_clinic/ui/widget/categorydoctor.dart';
import 'package:doctors_clinic/ui/widget/topdoctor.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    HomePageControllerImp controller = Get.put(HomePageControllerImp());

    return Scaffold(
      body: Container(
        color: AppColor.primaryColorTow,
        child: ListView(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'textOne'.tr,
                    style: AppStyle.headline1,
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          decoration: InputDecoration(
                            hintText: 'hintext'.tr,
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(22.r),
                            ),
                            filled: true,
                            fillColor: Colors.white,
                          ),
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Container(
                        decoration: BoxDecoration(
                          color: AppColor.primaryColorOne,
                          borderRadius: BorderRadius.circular(30.r),
                        ),
                        child: IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.search,
                              size: 25, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 30.h),
                  Text('textTow'.tr, style: AppStyle.text1),
                  SizedBox(height: 30.h),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        Category(
                          text: 'catTextOne'.tr,
                          backgroundImage: const AssetImage(ImageAseet.iconOne),
                        ),
                        SizedBox(width: 10.w),
                        Category(
                          text: 'catTextTow'.tr,
                          backgroundImage: const AssetImage(ImageAseet.iconTow),
                        ),
                        SizedBox(width: 10.w),
                        Category(
                          text: 'catTextThree'.tr,
                          backgroundImage:
                              const AssetImage(ImageAseet.iconThree),
                        ),
                        SizedBox(width: 10.w),
                        Category(
                          text: 'catTextFour'.tr,
                          backgroundImage:
                              const AssetImage(ImageAseet.iconFour),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 30.h),
                  Text('textThree'.tr, style: AppStyle.text1),
                  SizedBox(height: 30.h),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        InkWell(
                          onTap: () => controller.gotopageDoctorsOne(),
                          child: TopDocdor(
                            textone: 'dr_serena'.tr,
                            texttow: 'medicine_specialist'.tr,
                            icon: Icons.star,
                            textThree: 'experience'.tr,
                            textFour: '8_years'.tr,
                            textFive: 'patients'.tr,
                            textSix: '2_07k'.tr,
                            backgroundImage: AssetImage(ImageAseet.doctorOne),
                          ),
                        ),
                        SizedBox(width: 20.w),
                        InkWell(
                          onTap: () => controller.gotopageDoctorsOne(),
                          child: TopDocdor(
                            textone: 'dr_serena'.tr,
                            texttow: 'medicine_specialist'.tr,
                            icon: Icons.star,
                            textThree: "Experience",
                            textFour: '8_years'.tr,
                            textFive: "Patients",
                            textSix: '2_07k'.tr,
                            backgroundImage: AssetImage(ImageAseet.doctorOne),
                          ),
                        ),
                        SizedBox(width: 20.w),
                        InkWell(
                          onTap: () => controller.gotopageDoctorsTow(),
                          child: TopDocdor(
                            textone: 'dr_jorg'.tr,
                            texttow: 'medicine_specialist'.tr,
                            icon: Icons.star,
                            textThree: 'experience'.tr,
                            textFour: '5_years'.tr,
                            textFive: 'patients'.tr,
                            textSix: '2_07k'.tr,
                            backgroundImage:
                                const AssetImage(ImageAseet.doctorFour),
                          ),
                        ),
                        SizedBox(width: 20.w),
                        InkWell(
                          onTap: () => controller.gotopageDoctorsThree(),
                          child: TopDocdor(
                            textone: 'dr_samer'.tr,
                            texttow: 'medicine_specialist'.tr,
                            icon: Icons.star,
                            textThree: 'experience'.tr,
                            textFour: '6_years'.tr,
                            textFive: 'patients'.tr,
                            textSix: '2_7k'.tr,
                            backgroundImage:
                                const AssetImage(ImageAseet.doctorTow),
                          ),
                        ),
                        SizedBox(width: 20.w),
                        InkWell(
                          onTap: () => controller.gotopageDoctorsFour(),
                          child: TopDocdor(
                            textone: 'dr_kiran'.tr,
                            texttow: 'medicine_specialist'.tr,
                            icon: Icons.star,
                            textThree: 'experience'.tr,
                            textFour: '6_years'.tr,
                            textFive: 'patients'.tr,
                            textSix: '1_08k'.tr,
                            backgroundImage: AssetImage(ImageAseet.doctorThree),
                          ),
                        ),
                        SizedBox(width: 20.w),
                        InkWell(
                          onTap: () => controller.gotopageDoctorsFive(),
                          child: TopDocdor(
                            textone: 'dr_safa'.tr,
                            texttow: 'medicine_specialist'.tr,
                            icon: Icons.star,
                            textThree: 'experience'.tr,
                            textFour: '6_years'.tr,
                            textFive: 'patients'.tr,
                            textSix: '1_08k'.tr,
                            backgroundImage:
                                const AssetImage(ImageAseet.doctorFive),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 30.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
