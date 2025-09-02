import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

class SensorData {
  final double x;
  final double y;
  final double z;

  SensorData(this.x, this.y, this.z);
}

class SensorScreen extends StatefulWidget {
  @override
  _SensorScreenState createState() => _SensorScreenState();
}

class _SensorScreenState extends State<SensorScreen> {
  final StreamController<SensorData> _sensorController = StreamController<SensorData>();
  Timer? _timer;
  final Random _random = Random();

  void _startSensor() {
    _timer?.cancel();

    _timer = Timer.periodic(Duration(milliseconds: 300), (_) {
      final sensorData = SensorData(
        _random.nextDouble() * 20 - 10,
        _random.nextDouble() * 20 - 10,
        _random.nextDouble() * 20 - 10,
      );

      _sensorController.add(sensorData);
    });
  }

  void _stopSensor() {
    _timer?.cancel();
  }

  @override
  void dispose() {
    _stopSensor();
    _sensorController.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Simulación de Acelerómetro'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            StreamBuilder<SensorData>(
              stream: _sensorController.stream,
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return Text('Presiona "Iniciar" para simular datos.');
                }
                final data = snapshot.data!;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Eje X: ${data.x.toStringAsFixed(2)}'),
                    Text('Eje Y: ${data.y.toStringAsFixed(2)}'),
                    Text('Eje Z: ${data.z.toStringAsFixed(2)}'),
                  ],
                );
              },
            ),
            SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _startSensor,
                  child: Text('Iniciar'),
                ),
                SizedBox(width: 20),
                ElevatedButton(
                  onPressed: _stopSensor,
                  child: Text('Detener'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

