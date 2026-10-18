import 'package:doctors_clinic/generated/imgAssets.dart';
import 'package:doctors_clinic/ui/widget/customPageDoctor.dart';
import 'package:flutter/material.dart';

class PagesDoctorThree extends StatelessWidget {
  const PagesDoctorThree({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: CustomPageDoctor(
        appBar: 'Dr. samer Gome',
        image: ImageAseet.doctorThree,
        textone: "Good Health Clinic,MBBS,FCPS",
        aboutUsDR: "About Us samer",
        bodyaboutUsDR:
            "Loorem Ipsum is simply Dummy text of the Printing and\ntypesetting industry.Lorem Ipsum has been the \nindustry`s standar dummy text ever since the 1500s",
        textPatients: "2.08K",
        textExperience: "6 Years",
        textReviews: "2.04K",
      ),
    );
  }
}
