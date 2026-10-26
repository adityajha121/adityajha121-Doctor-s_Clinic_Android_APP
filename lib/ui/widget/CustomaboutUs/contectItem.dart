import 'package:doctors_clinic/style/appStyle.dart';
import 'package:flutter/material.dart';

class ContectItem extends StatelessWidget {
  final IconData icon;
  final String text;
  const ContectItem({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15),
      child: Row(children: [
        Icon(
          icon,
          color: const Color.fromARGB(255, 82, 80, 80),
        ),
        const SizedBox(
          width: 10,
        ),
        Expanded(
            child: Text(
          text,
          style: AppStyle.textappbar,
        ))
      ]),
    );
  }
}
