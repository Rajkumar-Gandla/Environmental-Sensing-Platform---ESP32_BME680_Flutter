import 'dart:async';
import 'dart:convert';

import 'package:flutter_blue_plus/flutter_blue_plus.dart';

import '../models/sensor_data.dart';

class BleService {
  static final Guid serviceUuid = Guid("12345678-1234-1234-1234-123456789abc");

  static final Guid characteristicUuid = Guid(
    "abcdefab-1234-5678-1234-abcdefabcdef",
  );

  BluetoothDevice? connectedDevice;

  final _controller = StreamController<SensorData>.broadcast();

  Stream<SensorData> get sensorStream => _controller.stream;

  Future<void> connect(BluetoothDevice device) async {
    connectedDevice = device;

    await device.connect();

    final services = await device.discoverServices();

    for (final service in services) {
      if (service.uuid == serviceUuid) {
        for (final characteristic in service.characteristics) {
          if (characteristic.uuid == characteristicUuid) {
            await characteristic.setNotifyValue(true);

            characteristic.lastValueStream.listen((value) {
              try {
                final jsonString = utf8.decode(value);

                print(jsonString);

                final map = jsonDecode(jsonString);

                final data = SensorData.fromJson(map);

                _controller.add(data);
              } catch (e) {
                print(e);
              }
            });
          }
        }
      }
    }
  }

  Future<void> disconnect() async {
    await connectedDevice?.disconnect();
  }
}
