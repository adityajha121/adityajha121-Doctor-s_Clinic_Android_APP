import 'package:doctors_clinic/const/appcolors.dart';
import 'package:flutter/material.dart';

class CustomButtomAPPBar extends StatelessWidget {
  final void Function()? onPressed;
  final IconData? icon;
  final String textButtom;

  final bool active;
  const CustomButtomAPPBar({
    super.key,
    this.onPressed,
    this.icon,
    required this.textButtom,
    required this.active,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onPressed,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: active == true ? AppColor.primaryColorOne : Colors.grey[600],
          ),
          Text(
            textButtom,
            style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: active == true
                    ? AppColor.primaryColorOne
                    : Colors.grey[600]),
          )
        ],
      ),
    );
  }
}
