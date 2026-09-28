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
