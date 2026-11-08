import 'package:doctors_clinic/const/appcolors.dart';
import 'package:doctors_clinic/style/appStyle.dart';
import 'package:flutter/material.dart';

class TeamMember extends StatelessWidget {
  final String name;
  final String role;

  final ImageProvider<Object>? backgroundImage;
  const TeamMember({
    super.key,
    required this.name,
    required this.role,
    this.backgroundImage,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 3,
      child: Container(
        color: Colors.white,
        child: ListTile(
          leading: CircleAvatar(
              radius: 35,
              backgroundColor: AppColor.primaryColorOne,
              backgroundImage: backgroundImage),
          title: Text(
            name,
            style: AppStyle.textow,
          ),
          subtitle: Text(
            role,
            style: AppStyle.bodylineone,
          ),
        ),
      ),
    );
  }
}
