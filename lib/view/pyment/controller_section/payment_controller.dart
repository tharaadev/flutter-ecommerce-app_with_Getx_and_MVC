import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:http_task/core/services/device_security_service.dart';
import 'package:http_task/core/route/app_route.dart';
import 'package:http_task/core/services/notification_services.dart';

class PaymentController extends GetxController {
  PaymentController(this._securityService);

  final DeviceSecurityService _securityService;

  final isLoading = false.obs;

  Future<void> processPayment() async {
    if (isLoading.value) return;

    isLoading.value = true;

    try {
      // Step 1: Check device security.
      final isRooted = await _securityService.isDeviceRooted();

      // Step 2: Block payment if root is detected.
      if (isRooted) {
        Get.snackbar(
          'Device Not Secure',
          'تم اكتشاف مؤشرات Root. لا يمكن إتمام عملية الدفع.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return;
      }

      // Step 3: Continue payment flow.
      await NotificationServices().showLocalNotification(
        id: 2,
        title: 'تم الدفع بنجاح',
        body: 'تم تأكيد طلبك بنجاح',
      );

      Get.toNamed(AppRoute.successOrder);
    } on PlatformException catch (e) {
      Get.snackbar(
        'Security Check Failed',
        'تعذر التحقق من أمان الجهاز. يرجى المحاولة لاحقاً.',
        snackPosition: SnackPosition.BOTTOM,
      );

      debugPrint('Native security error: ${e.code}');
    } catch (e) {
      Get.snackbar(
        'Payment Error',
        'حدث خطأ أثناء تنفيذ العملية.',
        snackPosition: SnackPosition.BOTTOM,
      );

      debugPrint('Payment error: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
