import 'package:doctors_clinic/const/appcolors.dart';
import 'package:flutter/material.dart';

class CustomButtomAPPBar extends StatelessWidget {
  final void Function()? onPressed;
  final IconData? icon;
  final String textButtom;

  final bool active;
  const CustomButtomAPPBar({
