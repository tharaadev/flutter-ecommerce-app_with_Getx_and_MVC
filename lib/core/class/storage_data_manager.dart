import 'package:http_task/core/constant/app_constant.dart';
import 'package:http_task/core/constant/app_keys.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StoreDataManager {
  late SharedPreferences prefs;
  Future setToken() async {
    Constant.token = await getData(key: AppKeys.token);
  }

  Future saveData({required String key, required String value}) async {
    prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
  }

  Future<String> getData({required String key}) async {
    prefs = await SharedPreferences.getInstance();
    return prefs.getString(key) ?? "";
  }
}
