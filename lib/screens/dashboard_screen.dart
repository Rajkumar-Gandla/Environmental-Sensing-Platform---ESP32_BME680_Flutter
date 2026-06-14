import 'package:flutter/material.dart';

import '../models/sensor_data.dart';
import '../services/ble_service.dart';

class DashboardScreen extends StatelessWidget {
  final BleService bleService;

  const DashboardScreen({super.key, required this.bleService});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("BME680 Monitor")),
      body: StreamBuilder<SensorData>(
        stream: bleService.sensorStream,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = snapshot.data!;

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Card(
                  child: ListTile(
                    title: const Text("Temperature"),
                    trailing: Text("${data.temperature.toStringAsFixed(1)} °C"),
                  ),
                ),
                Card(
                  child: ListTile(
                    title: const Text("Humidity"),
                    trailing: Text("${data.humidity.toStringAsFixed(1)} %"),
                  ),
                ),
                Card(
                  child: ListTile(
                    title: const Text("Pressure"),
                    trailing: Text("${data.pressure.toStringAsFixed(1)} hPa"),
                  ),
                ),
                Card(
                  child: ListTile(
                    title: const Text("Gas"),
                    trailing: Text("${data.gas.toStringAsFixed(0)} Ω"),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
