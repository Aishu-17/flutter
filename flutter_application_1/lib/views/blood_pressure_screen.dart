import 'package:flutter/material.dart';
import 'package:flutter_application_1/model/health.dart';
import 'package:get/get.dart';
import '../controllers/health_controller.dart';

class BloodPressureScreen extends StatelessWidget {
  final HealthController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Blood Pressure")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(() => Text("Systolic: ${controller.systolic} mmHg", style: TextStyle(fontSize: 22))),
            Obx(() => Text("Diastolic: ${controller.diastolic} mmHg", style: TextStyle(fontSize: 22))),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                controller.updateHealthData(HealthData(systolic: 110, diastolic: 75, heartRate: 72, bodyTemperature: 99, heart_oxygen: 100));
              },
              child: Text("Update Data"),
            ),
          ],
        ),
      ),
    );
  }
}
