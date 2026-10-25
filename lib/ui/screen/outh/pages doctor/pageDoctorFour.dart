import 'package:doctors_clinic/generated/imgAssets.dart';
import 'package:doctors_clinic/ui/widget/custompagedoctor.dart';
import 'package:flutter/material.dart';

class PageDoctorFour extends StatelessWidget {
  const PageDoctorFour({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: CustomPageDoctor(
        appBar: 'Dr. Kiran shakia',
        image: ImageAseet.doctorFour,
        textone: "Good Health Clinic,MBBS,FCPS",
        aboutUsDR: "About Us shakia",
        bodyaboutUsDR:
            "Loorem Ipsum is simply Dummy text of the Printing and\ntypesetting industry.Lorem Ipsum has been the \nindustry`s standar dummy text ever since the 1500s",
        textPatients: "3.08K",
        textExperience: "4 Years",
        textReviews: "3.05K",
      ),
    );
  }
}
