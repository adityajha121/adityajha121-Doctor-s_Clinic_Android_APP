import 'package:doctors_clinic/const/route.dart';
import 'package:get/get.dart';

abstract class ChangSingInLogIn extends GetxController {
  goToPageSingUp();
  goTopageLogIn();
}

class ChangSingInLogInImp extends ChangSingInLogIn {
  @override
  goToPageSingUp() {
    Get.toNamed(AppRoutes.singUp);
  }

  @override
  goTopageLogIn() {
    Get.toNamed(AppRoutes.login);
  }
}
