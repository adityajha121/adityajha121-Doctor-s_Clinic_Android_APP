import 'package:doctors_clinic/ui/screen/outh/appountment/appointmentList.dart';
import 'package:doctors_clinic/model/appointment_Model.dart';
import 'package:get/get.dart';

class SearhController extends GetxController {
  RxString searchQuery = ''.obs;
  RxList<Appointment> filteredAppointments = <Appointment>[].obs;

  @override
  void onInit() {
