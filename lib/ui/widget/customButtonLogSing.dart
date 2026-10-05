import 'package:doctors_clinic/style/appStyle.dart';
import 'package:flutter/material.dart';

class CustomButtonLogSing extends StatelessWidget {
  final String text;
  final Color backgroundcolor;
  final void Function()? onPressed;
  const CustomButtonLogSing(
      {super.key,
      required this.text,
      required this.backgroundcolor,
      this.onPressed});
