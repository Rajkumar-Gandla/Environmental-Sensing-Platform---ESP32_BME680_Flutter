import 'package:bme680_monitor/screens/dashboard_screen.dart';
import 'package:bme680_monitor/services/ble_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';

class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  List<ScanResult> devices = [];

  @override
  void initState() {
    super.initState();
    startScan();
  }

  Future<void> startScan() async {
    await FlutterBluePlus.startScan(timeout: const Duration(seconds: 5));

    FlutterBluePlus.scanResults.listen((results) {
      setState(() {
        devices = results;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("BLE Scan")),
      body: ListView.builder(
        itemCount: devices.length,
        itemBuilder: (context, index) {
          final device = devices[index].device;

          return ListTile(
            title: Text(
              device.platformName.isEmpty
                  ? "Unknown Device"
                  : device.platformName,
            ),
            subtitle: Text(device.remoteId.toString()),
            trailing: ElevatedButton(
              onPressed: () async {
                final bleService = BleService();

                await bleService.connect(device);

                if (!mounted) return;

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DashboardScreen(bleService: bleService),
                  ),
                );
              },
              child: const Text("Connect"),
            ),
          );
        },
      ),
    );
  }
}
