import 'package:flutter/material.dart';
import 'package:flutter_application_1/views/body_temperature_screen.dart';
import 'package:flutter_application_1/views/heart_oxygenScreen.dart';
import 'package:flutter_application_1/views/steps_tracker_screen.dart';
import 'views/home_screen.dart';
//import 'views/details_screen.dart';
import 'views/blood_pressure_screen.dart';
//import 'views/temperature_screen.dart';

final Map<String, WidgetBuilder> appRoutes = {
  '/': (context) => HomeScreen(),
 // '/details': (context) => DetailsScreen(),
  '/blood_pressure': (context) => BloodPressureScreen(),
  //'/temperature': (context) => TemperatureScreen(),
  '/body_temperature_screen': (context) => BodyTemperatureScreen(),
  '/heart_oxygen': (context) => HeartOxygenScreen(),
  '/steps_tracker': (context) => StepsTrackerScreen(),

};
