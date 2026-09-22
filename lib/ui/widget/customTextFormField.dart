import 'package:doctors_clinic/style/appStyle.dart';
import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  final String label;
  final String hintext;
  final TextEditingController? mycontrollrt;
  const CustomTextFormField(
      {super.key,
      required this.label,
