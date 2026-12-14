import 'dart:convert';

import 'package:get/get.dart';
import 'package:http_task/core/class/crud_class.dart';
import 'package:http_task/core/class/status_class.dart';
import 'package:http_task/core/constant/app_links.dart';
import 'package:http_task/view/home_sectiom/home_section_view/drawer_section/drawer_modle/get_user_modle.dart';

class DrawersController extends GetxController {
  @override
  void onInit() {
    getUser();
    super.onInit();
  }

  final Crud crud;
  StatusClasses status = StatusClasses.intial;
  String? errorMessage;
  GetUserModle? user;
  DrawersController({required this.crud});
  Future<void> getUser() async {
    if (status == StatusClasses.isLoading) return;

    status = StatusClasses.isLoading;
    errorMessage = null;
    update();

    final result = await crud.getData(uri: "${AppLinks.baseUrl}/users/1");

    result.fold(
      (failure) {
        status = failure;

        errorMessage = failure.message ?? 'Something went wrong';

        update();

        Get.snackbar('Request Failed', errorMessage!);
      },
      (response) {
        try {
          final data = response is String ? jsonDecode(response) : response;

          user = GetUserModle.fromJson(data);

          status = StatusClasses.success;
          errorMessage = null;

          update();
        } catch (e) {
          status = StatusClasses.getAnotherError as StatusClasses;
          errorMessage = 'Failed to parse user data';

          update();

          Get.snackbar('Error', errorMessage!);
        }
      },
    );
  }
  // Future<void> getUser() async {
  //   if (status == StatusClasses.isLoading) return;
  //   status = StatusClasses.isLoading;
  //   update();

  //   final result = await crud.getData(uri: "${AppLinks.baseUrl}/users/1");

  //   result.fold(
  //     (failure) {
  //       status = failure;
  //       errorMessage = status.message;

  //       update();
  //       print(' errrrror');

  //       Get.snackbar('Login Failed', errorMessage!);
  //     },
  //     (response) {
  //       status = StatusClasses.success;
  //       final data = jsonDecode(response);
  //       user = GetUserModle.fromJson(data);

  //       update();
  //       print(' SUCCESS');

  //       // تسجيل الدخول نجح
  //     },
  //   );
  // }
}
