import 'package:doctors_clinic/generated/imgAssets.dart';
import 'package:doctors_clinic/ui/widget/customPageDoctor.dart';
import 'package:flutter/material.dart';

class PageDoctorOne extends StatelessWidget {
  const PageDoctorOne({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: CustomPageDoctor(
        appBar: 'Dr. Serena Gome',
        image: ImageAseet.doctorOne,
        textone: "Good Health Clinic,MBBS,FCPS",
        aboutUsDR: "About Us Serena",
        bodyaboutUsDR:
            "Loorem Ipsum is simply Dummy text of the Printing and\ntypesetting industry.Lorem Ipsum has been the \nindustry`s standar dummy text ever since the 1500s",
        textPatients: "1.08K",
        textExperience: "8 Years",
        textReviews: "2.05K",
      ),
    );
  }
}
