import 'package:doctors_clinic/style/appStyle.dart';
import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  final String label;
  final String hintext;
  final TextEditingController? mycontrollrt;
  const CustomTextFormField(
      {super.key,
      required this.label,
      required this.hintext, 
      required this.mycontrollrt});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          height: 10,
        ),
        TextFormField(
          controller: mycontrollrt,
          decoration: InputDecoration(
            border: const OutlineInputBorder(),
            label: Text(
              label,
              style: AppStyle.textone,
            ),
            hintText: hintext,
            hintStyle: AppStyle.bodylineone,
            contentPadding:
                const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
          ),
        ),
        const SizedBox(
          height: 20,
        ),
      ],
    );
  }
}
