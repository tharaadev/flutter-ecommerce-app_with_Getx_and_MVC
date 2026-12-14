import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class DeviceSecurityService {
  static const MethodChannel _channel = MethodChannel(
    'com.focax.task7/device_security',
  );

  Future<bool> isDeviceRooted() async {
    debugPrint('FLUTTER: Requesting native root check...');

    final bool? result = await _channel.invokeMethod<bool>('isDeviceRooted');

    debugPrint('FLUTTER: Native result = $result');

    if (result == null) {
      throw PlatformException(
        code: 'INVALID_SECURITY_RESULT',
        message: 'Native security check returned null.',
      );
    }

    return result;
  }
}
