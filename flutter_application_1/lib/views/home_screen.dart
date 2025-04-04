import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/health_controller.dart';
import '../widgets/health_card.dart';

class HomeScreen extends StatelessWidget {
  final HealthController controller = Get.put(HealthController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Health Monitor')),
      body: Column(
        children: [
          HealthCard(title: "Blood Pressure", value: "${controller.systolic}/${controller.diastolic} mmHg", route: '/blood_pressure'),
          HealthCard(title: "Heart Rate", value: "${controller.heartRate} BPM", route: '/details'),
          HealthCard(title: "Temperature", value: "36.5°C", route: '/temperature'),
          HealthCard(title: "Body Temperature",  value: "${controller.bodyTemperature}°C",
  route: '/body_temperature_screen'),
  HealthCard(title: "Heart rate & Blood Oxygen", value: "100", route: '/heart_oxygen'),
  HealthCard(
  title: "Activity Tracker",
  value: "1841 Steps",
  route: '/steps_tracker',
),

        ],
      ),
    );
  }
}
