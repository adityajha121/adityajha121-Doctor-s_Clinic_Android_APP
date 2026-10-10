import 'package:doctors_clinic/const/route.dart';
import 'package:get/get.dart';

abstract class HomePageController extends GetxController {
  gotopageCountDoctors();
  gotopageDoctorsOne();
  gotopageDoctorsTow();
  gotopageDoctorsThree();
  gotopageDoctorsFour();
  gotopageDoctorsFive();
  gotopageMakeappointment();
}

class HomePageControllerImp extends HomePageController {
  @override
  gotopageDoctorsOne() {
    Get.toNamed(AppRoutes.pagesDoctorOne);
  }

  @override
  gotopageDoctorsFive() {
    Get.toNamed(AppRoutes.pagesDoctorFive);
  }

  @override
  gotopageDoctorsFour() {
    Get.toNamed(AppRoutes.pagesDoctorFour);
  }

  @override
  gotopageDoctorsThree() {
    Get.toNamed(AppRoutes.pagesDoctorThree);
  }

  @override
  gotopageDoctorsTow() {
    Get.toNamed(AppRoutes.pagesDoctorTow);
  }

  @override
  gotopageMakeappointment() {
    Get.toNamed(AppRoutes.makeAppointment);
  }

  @override
  gotopageCountDoctors() {
    Get.toNamed(AppRoutes.pagesdoctor);
  }
}
