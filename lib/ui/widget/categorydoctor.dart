import 'package:flutter/material.dart';

class Category extends StatelessWidget {
  final String text;
  final ImageProvider<Object>? backgroundImage;
  const Category({super.key, required this.text, this.backgroundImage});

  @override
  Widget build(BuildContext context) {
