import 'package:get/get.dart';
import '../model/health.dart';

class HealthController extends GetxController {
  var heartRate = 70.obs;
  var systolic = 120.0.obs;
  var diastolic = 80.0.obs;
  var bodyTemperature = 36.5.obs; 

  void updateHealthData(HealthData newData) {
    systolic.value = newData.systolic;
    diastolic.value = newData.diastolic;
    heartRate.value = newData.heartRate;
    bodyTemperature.value = newData.bodyTemperature;
  }
}
