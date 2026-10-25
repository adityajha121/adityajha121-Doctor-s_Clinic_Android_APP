import 'package:doctors_clinic/generated/imgAssets.dart';
import 'package:doctors_clinic/ui/widget/customPageDoctor.dart';
import 'package:flutter/material.dart';

class PageDoctorFive extends StatelessWidget {
  const PageDoctorFive({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: CustomPageDoctor(
        //  onPressed: ,
        appBar: 'Dr. Safa shakia',
        image: ImageAseet.doctorFive,
        textone: "Good Health Clinic,MBBS,FCPS",
        aboutUsDR: "About Us shakia",
        bodyaboutUsDR:
            "Loorem Ipsum is simply Dummy text of the Printing and\ntypesetting industry.Lorem Ipsum has been the \nindustry`s standar dummy text ever since the 1500s",
        textPatients: "1.08K",
        textExperience: "3 Years",
        textReviews: "2.05K",
      ),
    );
  }
}
