import 'package:doctors_clinic/const/route.dart';
import 'package:get/get.dart';

abstract class AppointmentController extends GetxController {
  gotopageMakeappointment();
  gotoHomepage();
  final List<Map<String, String>> availableDates = [
    {"date": "15", "day": "Thu"},
    {"date": "16", "day": "Fri"},
    {"date": "17", "day": "Sat"},
    {"date": "18", "day": "Sun"},
    {"date": "19", "day": "Mon"},
  ];

  final List<String> availableTimes = [
    "10:10 AM",
    "10:30 AM",
    "10:40 AM",
    "20:10 PM",
    "2:50 PM",
  ];
}

class MakeAppointmentcontrollerImp extends AppointmentController {
  Rx<String?> selectedDate = Rx<String?>(null);
  Rx<String?> selectedTime = Rx<String?>(null);

  void selectDate(String date) {
    selectedDate.value = date;
  }

  void selectTime(String time) {
    selectedTime.value = time;
  }

  @override
  gotoHomepage() {
    Get.toNamed(AppRoutes.homePage);
  }

  @override
  gotopageMakeappointment() {
    Get.toNamed(AppRoutes.makeAppointment);
  }
}
