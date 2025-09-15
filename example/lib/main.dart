import 'package:flutter/material.dart';
import 'package:my_device_data/my_device_data_platform_interface.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Device Data Demo',
      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.indigo,
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          ),
        ),
      ),
      home: const DeviceDataPage(),
    );
  }
}

class DeviceDataPage extends StatefulWidget {
  const DeviceDataPage({super.key});

  @override
  State<DeviceDataPage> createState() => _DeviceDataPageState();
}

class _DeviceDataPageState extends State<DeviceDataPage> {
  String _deviceData = "Press a button to fetch info";

  Future<void> _getDeviceData() async {
    final data = await MyDeviceDataPlatform.instance.getDeviceData();
    setState(() {
      _deviceData = data ?? "Failed to get device data";
    });
  }

  Future<void> _torchOn() async {
    await MyDeviceDataPlatform.instance.torchOn();
    setState(() {
      _deviceData = "Torch is ON";
    });
  }

  Future<void> _torchOff() async {
    await MyDeviceDataPlatform.instance.torchOff();
    setState(() {
      _deviceData = "Torch is OFF";
    });
  }

  Future<void> _getBatteryLevel() async {
    final battery = await MyDeviceDataPlatform.instance.getBatteryLevel();
    setState(() {
      _deviceData = "Battery: ${battery ?? 'Unknown'}%";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Device Data Example")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              _deviceData,
              style: const TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 12,
              runSpacing: 12,
              children: [
                ElevatedButton.icon(
                  onPressed: _getDeviceData,
                  icon: const Icon(Icons.phone_android),
                  label: const Text("Get Device Data"),
                ),
                ElevatedButton.icon(
                  onPressed: _torchOn,
                  icon: const Icon(Icons.flash_on),
                  label: const Text("Torch ON"),
                ),
                ElevatedButton.icon(
                  onPressed: _torchOff,
                  icon: const Icon(Icons.flash_off),
                  label: const Text("Torch OFF"),
                ),
                ElevatedButton.icon(
                  onPressed: _getBatteryLevel,
                  icon: const Icon(Icons.battery_full),
                  label: const Text("Battery Level"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
