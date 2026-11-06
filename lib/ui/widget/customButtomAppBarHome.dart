import 'package:doctors_clinic/ui/screen/outh/home/homeScreen_contler.dart';
import 'package:doctors_clinic/ui/widget/custombuttomappbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';

class CustomButtomAppBarHome extends StatelessWidget {
  const CustomButtomAppBarHome({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeScreenControllerImp>(
      builder: (controller) => BottomAppBar(
        height: 70,
        color: Colors.white,
        shape: const CircularNotchedRectangle(),
        notchMargin: 10,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              ...List.generate(controller.listPage.length + 1, (index) {
                int i = index > 2 ? index - 1 : index;
                return index == 2
                    ? const SizedBox(
                        width:
                            20) // بدلاً من Spacer (لأن Spacer لا يعمل داخل Scroll)
                    : CustomButtomAPPBar(
                        onPressed: () {
                          controller.changePage(i);
                        },
                        icon: controller.bottomappBar[i]['icon'],
                        textButtom: controller.bottomappBar[i]['titel'],
                        active: controller.currentPage == i,
                      );
              })
            ],
          ),
        ),
      ),
    );
  }
}
