import 'package:flutter/material.dart';
import 'screens/sensor_screen.dart';


void main() {
  runApp(SensorApp());
}

class SensorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Simulación de Sensor',
      home: SensorScreen(),
    );
  }
}
