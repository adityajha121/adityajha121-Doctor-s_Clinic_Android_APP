import 'package:doctors_clinic/const/appcolors.dart';
import 'package:doctors_clinic/generated/imgAssets.dart';
import 'package:doctors_clinic/style/appStyle.dart';
import 'package:doctors_clinic/ui/widget/CustomaboutUs/contectItem.dart';
import 'package:doctors_clinic/ui/widget/CustomaboutUs/sctionTitel.dart';
import 'package:doctors_clinic/ui/widget/CustomaboutUs/teammember.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AboutUs extends StatelessWidget {
  const AboutUs({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.primaryColorTow,
        title: Text(
          "Your Healthcare",
          style: AppStyle.textow.copyWith(fontSize: 20.sp),
        ),
      ),
      body: Container(
        color: AppColor.primaryColorTow,
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(10.w),
            child: AnimatedOpacity(
              opacity: 1.0,
              duration: const Duration(milliseconds: 800),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 10.h),
                  Text(
                    "you should remain in bed until the fever breaks in\n"
                    "You should also wait until 24 hours after the fever\n"
                    "has broken before you return to work. You do not\n"
                    "want to risk getting your coworkers sick as well.",
                    style: AppStyle.bodylineone.copyWith(fontSize: 14.sp),
                  ),
                  SizedBox(height: 30.h),
                  const SctionTitel(text: "Team Work"),
                  SizedBox(height: 12.h),
                  const TeamMember(
                    name: "Dr.Jorg Khan",
                    role:
                        "you should remain in bed unt the fever breaks in You should until 24 hours after the fever",
                    backgroundImage: AssetImage("images/doctor4.png"),
                  ),
                  SizedBox(height: 10.h),
                  const TeamMember(
                    name: "Dr.Safa shakia",
                    role:
                        "you should remain in bed unt the fever breaks in You should until 24 hours after the fever",
                    backgroundImage: AssetImage(ImageAseet.doctorOne),
                  ),
                  SizedBox(height: 10.h),
                  const TeamMember(
                    name: "Dr.Kiran shakia",
                    role:
                        "you should remain in bed unt the fever breaks in You should until 24 hours after the fever",
                    backgroundImage: AssetImage(ImageAseet.doctorFive),
                  ),
                  SizedBox(height: 18.h),
                  const SctionTitel(text: "About Us"),
                  SizedBox(height: 15.h),
                  const ContectItem(
                    icon: Icons.email,
                    text: "    contact@doctorsapp.com",
                  ),
                  const ContectItem(
                    icon: Icons.phone,
                    text: "    097593028",
                  ),
                  const ContectItem(
                    icon: Icons.local_activity_outlined,
                    text: "    Damascous",
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
