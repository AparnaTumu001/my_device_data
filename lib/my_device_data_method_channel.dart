import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'my_device_data_platform_interface.dart';

/// An implementation of [MyDeviceDataPlatform] that uses method channels.
class MethodChannelMyDeviceData extends MyDeviceDataPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('my_device_data');

  @override
  Future<String?> getDeviceData() async {
    final version = await methodChannel.invokeMethod<String>('getDeviceData');
    return version;
  }

  @override
  Future<int?> getBatteryLevel() async {
    final int? battery = await methodChannel.invokeMethod('getBatteryLevel');
    return battery;
  }

  @override
  Future<void> torchOn() async {
    await methodChannel.invokeMethod('torchOn');
  }

  @override
  Future<void> torchOff() async {
    await methodChannel.invokeMethod('torchOff');
  }
}
