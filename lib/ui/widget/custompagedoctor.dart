import 'package:doctors_clinic/const/appcolors.dart';

import 'package:doctors_clinic/style/appStyle.dart';
import 'package:doctors_clinic/ui/screen/outh/appountment/makeAppointment_controller.dart';
import 'package:doctors_clinic/ui/widget/customButtonLogSing.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomPageDoctor extends StatelessWidget {
  final String appBar;

  final String image;

  final String textone;
  final String aboutUsDR;
  final String bodyaboutUsDR;
  final String textPatients;
  final String textExperience;
  final String textReviews;

  const CustomPageDoctor(
      {super.key,
      required this.appBar,
      required this.image,
      required this.textone,
      required this.aboutUsDR,
      required this.bodyaboutUsDR,
      required this.textPatients,
      required this.textExperience,
      required this.textReviews});

  @override
  Widget build(BuildContext context) {
    MakeAppointmentcontrollerImp controller =
        Get.put(MakeAppointmentcontrollerImp());
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text(appBar)),
      ),
      body: Container(
        color: AppColor.primaryColorTow,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(
                  image,
                  width: MediaQuery.of(context).size.width,
                  fit: BoxFit.fitWidth,
                ),
                const SizedBox(
                  height: 10,
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Row(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                                color: AppColor.colorbotton2,
                                borderRadius: BorderRadius.circular(15)),
                            height: 60,
                            width: 120,
                            child: Row(
                              children: [
                                IconButton(
                                    onPressed: () {},
                                    icon: const Icon(
                                      Icons.voice_chat_rounded,
                                      color: Colors.white,
                                      size: 18,
                                    )),
                                const Text(
                                  "Voice Call",
                                  style: AppStyle.textfour,
                                )
                              ],
                            ),
                          ),
                          const SizedBox(
                            width: 8,
                          ),
                          Container(
                            decoration: BoxDecoration(
                                color: AppColor.colorbotton3,
                                borderRadius: BorderRadius.circular(15)),
                            height: 60,
                            width: 120,
                            child: Row(
                              children: [
                                IconButton(
                                    onPressed: () {},
                                    icon: const Icon(
                                      Icons.video_call,
                                      color: Colors.white,
                                      size: 18,
                                    )),
                                const Text(
                                  "Video Call",
                                  style: AppStyle.textfour,
                                )
                              ],
                            ),
                          ),
                          const SizedBox(
                            width: 8,
                          ),
                          Container(
                            decoration: BoxDecoration(
                                color: AppColor.colorbotton4,
                                borderRadius: BorderRadius.circular(15)),
                            height: 60,
                            width: 120,
                            child: Row(
                              children: [
                                IconButton(
                                    onPressed: () {},
                                    icon: const Icon(
                                      Icons.message_outlined,
                                      color: Colors.white,
                                      size: 18,
                                    )),
                                const Text(
                                  "Message",
                                  style: AppStyle.textfour,
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                const Text(
                  "Medicine& Heart Spelist",
                  style: AppStyle.textThree,
                ),
                Text(
                  textone,
                  style: AppStyle.bodylineTow,
                ),
                const SizedBox(
                  height: 5,
                ),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.star,
                      color: Color.fromARGB(255, 233, 211, 17),
                      size: 15,
                    ),
                    Icon(
                      Icons.star,
                      color: Color.fromARGB(255, 233, 211, 17),
                      size: 15,
                    ),
                    Icon(
                      Icons.star,
                      color: Color.fromARGB(255, 233, 211, 17),
                      size: 15,
                    ),
                    Icon(
                      Icons.star,
                      color: Color.fromARGB(255, 233, 211, 17),
                      size: 15,
                    ),
                    Icon(
                      Icons.star,
                      color: Color.fromARGB(255, 233, 211, 17),
                      size: 15,
                    ),
                    Icon(
                      Icons.star,
                      color: Color.fromARGB(255, 233, 211, 17),
                      size: 15,
                    ),
                  ],
                ),
                const SizedBox(
                  height: 15,
                ),
                Text(
                  aboutUsDR,
                  style: AppStyle.textThree,
                ),
                const SizedBox(
                  height: 15,
                ),
                Text(
                  bodyaboutUsDR,
                  style: AppStyle.bodylineTow,
                ),
                const SizedBox(
                  height: 20,
                ),
                const Row(
                  children: [
                    Text(
                      "Patients",
                      style: AppStyle.bodylineTow,
                    ),
                    SizedBox(
                      width: 80,
                    ),
                    Text(
                      "Experience",
                      style: AppStyle.bodylineTow,
                    ),
                    SizedBox(
                      width: 55,
                    ),
                    Text(
                      "Reviews",
                      style: AppStyle.bodylineTow,
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      textPatients,
                      style: AppStyle.textThree,
                    ),
                    const SizedBox(
                      width: 100,
                    ),
                    Text(
                      textExperience,
                      style: AppStyle.textThree,
                    ),
                    const SizedBox(
                      width: 80,
                    ),
                    Text(
                      textReviews,
                      style: AppStyle.textThree,
                    ),
                  ],
                ),
                const SizedBox(
                  height: 40,
                ),
                CustomButtonLogSing(
                    text: "Make Appoinment ",
                    backgroundcolor: AppColor.primaryColorOne,
                    onPressed: () {
                      controller.gotopageMakeappointment();
                    }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
