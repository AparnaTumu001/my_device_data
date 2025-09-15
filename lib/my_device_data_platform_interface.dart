import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'my_device_data_method_channel.dart';

abstract class MyDeviceDataPlatform extends PlatformInterface {
  /// Constructs a MyDeviceDataPlatform.
  MyDeviceDataPlatform() : super(token: _token);

  static final Object _token = Object();

  static MyDeviceDataPlatform _instance = MethodChannelMyDeviceData();

  /// The default instance of [MyDeviceDataPlatform] to use.
  ///
  /// Defaults to [MethodChannelMyDeviceData].
  static MyDeviceDataPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [MyDeviceDataPlatform] when
  /// they register themselves.
  static set instance(MyDeviceDataPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  /// Get Device Data
  Future<String?> getDeviceData() {
    throw UnimplementedError('getDeviceData() has not been implemented.');
  }

  ///Get Battery Level
  Future<int?> getBatteryLevel() {
    throw UnimplementedError('getBatteryLevel() has not been implemented.');
  }

  /// Torch ON
  Future<void> torchOn() {
    throw UnimplementedError('torchOn() has not been implemented.');
  }

  /// Torch OFF
  Future<void> torchOff() {
    throw UnimplementedError('torchOff() has not been implemented.');
  }
}
