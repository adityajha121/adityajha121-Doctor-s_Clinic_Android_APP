import 'package:flutter/material.dart';

class Category extends StatelessWidget {
  final String text;
  final ImageProvider<Object>? backgroundImage;
  const Category({super.key, required this.text, this.backgroundImage});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(children: [
        Container(
          height: 100,
          width: 90,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: Colors.white,
