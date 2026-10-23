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
