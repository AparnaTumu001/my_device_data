
import 'my_device_data_platform_interface.dart';

class MyDeviceData {
  Future<String?> getDeviceData() {
    return MyDeviceDataPlatform.instance.getDeviceData();
  }
}
