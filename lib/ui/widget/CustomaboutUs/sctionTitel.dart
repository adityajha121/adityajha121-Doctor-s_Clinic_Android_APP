import 'package:doctors_clinic/style/appStyle.dart';
import 'package:flutter/material.dart';

class SctionTitel extends StatelessWidget {
  final String text;

  const SctionTitel({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 15),
        child: Text(text, style: AppStyle.textappbar),
      ),
    );
  }
}
