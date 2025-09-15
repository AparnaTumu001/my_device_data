import 'package:flutter_test/flutter_test.dart';
import 'package:my_device_data/my_device_data.dart';
import 'package:my_device_data/my_device_data_platform_interface.dart';
import 'package:my_device_data/my_device_data_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockMyDeviceDataPlatform
    with MockPlatformInterfaceMixin
    implements MyDeviceDataPlatform {
  @override
  Future<String?> getDeviceData() => Future.value('42');

  @override
  Future<void> torchOff() async {
    return;
  }

  @override
  Future<void> torchOn() async {
    return;
  }

  @override
  Future<int?> getBatteryLevel() async {
    return Future.value(0);
  }
}

void main() {
  final MyDeviceDataPlatform initialPlatform = MyDeviceDataPlatform.instance;

  test('$MethodChannelMyDeviceData is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelMyDeviceData>());
  });

  test('getDeviceInfo', () async {
    MyDeviceData myDeviceDataPlugin = MyDeviceData();
    MockMyDeviceDataPlatform fakePlatform = MockMyDeviceDataPlatform();
    MyDeviceDataPlatform.instance = fakePlatform;

    expect(await myDeviceDataPlugin.getDeviceData(), '42');
  });
}
