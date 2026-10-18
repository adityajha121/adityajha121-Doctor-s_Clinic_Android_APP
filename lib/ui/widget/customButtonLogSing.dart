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

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 0),
      child: Container(
        height: 50,
        width: 360,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: const Color.fromARGB(255, 219, 219, 219)),
            color: backgroundcolor),
        child: MaterialButton(
          onPressed: onPressed,
          child: Center(
            child: Text(
              text,
              style: AppStyle.textButtonStyle,
            ),
          ),
        ),
      ),
    );
  }
}
