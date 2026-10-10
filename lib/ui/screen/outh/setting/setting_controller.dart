import 'package:doctors_clinic/const/route.dart';
import 'package:doctors_clinic/services/services.dart';
import 'package:get/get.dart';

abstract class SettingController extends GetxController {
  MyServices myServices = Get.find();
  logout();
  goToPageEditAccount();
  goTopPageAboutUs();
  goTopPagelangouge();
}

class SettingControllerImp extends SettingController {
  @override
  logout() {
    myServices.sharedPreferences.clear();
    Get.offAllNamed(AppRoutes.login);
  }

  @override
  goToPageEditAccount() {
    Get.toNamed(AppRoutes.editAccount);
  }

  @override
  goTopPageAboutUs() {
    Get.toNamed(AppRoutes.aboutUs);
  }

  @override
  goTopPagelangouge() {
    Get.toNamed(AppRoutes.language);
  }
}
