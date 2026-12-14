import 'dart:io';

import 'package:flutter/services.dart';

Future checkInternet() async {
  print("checkInternet");
  try {
    var result = await InternetAddress.lookup('google.com');
    if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
      print("secess");
      return true;
    }
  } on PlatformException catch (e) {
    print("error Enternet");
    print(e.toString);
    return false;
  } on SocketException catch (e) {
    print("error internet");
    print(e.toString);
    return false;
  }
}
