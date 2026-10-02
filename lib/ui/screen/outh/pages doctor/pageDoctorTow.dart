import 'package:doctors_clinic/generated/imgAssets.dart';
import 'package:doctors_clinic/ui/widget/customPageDoctor.dart';
import 'package:flutter/material.dart';

class PagesDoctorTow extends StatelessWidget {
  const PagesDoctorTow({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: CustomPageDoctor(
        appBar: 'Dr.Jorg Khan',
        image: ImageAseet.doctorTow,
        textone: "Good Health Clinic,MBBS,FCPS",
        aboutUsDR: "About Us Jorg",
        bodyaboutUsDR:
            "Loorem Ipsum is simply Dummy text of the Printing and\ntypesetting industry.Lorem Ipsum has been the \nindustry`s standar dummy text ever since the 1500s",
        textPatients: "2.08K",
        textExperience: "5 Years",
        textReviews: "1.05K",
      ),
    );
  }
}
