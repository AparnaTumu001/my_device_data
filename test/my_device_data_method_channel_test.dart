import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_device_data/my_device_data_method_channel.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  MethodChannelMyDeviceData platform = MethodChannelMyDeviceData();
  const MethodChannel channel = MethodChannel('my_device_data');

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
      channel,
      (MethodCall methodCall) async {
        return '42';
      },
    );
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(channel, null);
  });

  test('getDeviceData', () async {
    expect(await platform.getDeviceData(), '42');
  });
}
