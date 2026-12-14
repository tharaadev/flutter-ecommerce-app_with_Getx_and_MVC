import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import 'package:http_task/core/route/app_route.dart';
import 'package:http_task/core/class/status_class.dart';

import 'package:http_task/core/services/auth_services.dart';

import 'package:firebase_auth/firebase_auth.dart';

import 'package:http_task/core/services/notification_services.dart';

import 'package:http_task/core/services/user_fire_store_services.dart';

class SignInController extends GetxController {
  SignInController(this._authService, this._userFirestoreService);

  final AuthService _authService;
  final UserFirestoreService _userFirestoreService;

  StatusClasses status = StatusClasses.intial;
  String? errorMessage;

  Future<void> signIn({required String email, required String password}) async {
    if (status == StatusClasses.isLoading) return;

    status = StatusClasses.isLoading;
    errorMessage = null;
    update();

    try {
      final credential = await _authService.login(
        email: email,
        password: password,
      );

      final user = credential.user;

      if (user == null) {
        throw StateError('Firebase returned no authenticated user.');
      }

      // جلب FCM Token
      String? fcmToken;

      try {
        final notificationService = Get.find<NotificationServices>();

        fcmToken = await notificationService.getToken();
      } catch (e) {
        // فشل جلب الرمز لا يعني فشل تسجيل الدخول
        debugPrint('FCM token error: $e');
      }

      // حفظ بيانات المستخدم مرة واحدة في Firestore
      try {
        await _userFirestoreService.saveUser(user: user, fcmToken: fcmToken);
      } catch (e) {
        status = StatusClasses.getAnotherError(
          message: 'تم تسجيل الدخول، لكن تعذر حفظ بيانات المستخدم.',
        );
        errorMessage = status.message;
        update();

        Get.snackbar('تنبيه', errorMessage!);
        return;
      }

      status = StatusClasses.success;
      update();

      try {
        final notificationService = Get.find<NotificationServices>();

        await notificationService.showLocalNotification(
          id: 1,
          title: 'مرحباً بك',
          body: 'تم تسجيل الدخول بنجاح',
        );
      } catch (e) {
        debugPrint('Welcome notification error: $e');
      }

      Get.snackbar('تم تسجيل الدخول', 'أهلاً بك، تم تسجيل الدخول بنجاح');

      Get.offAllNamed(AppRoute.home);
    } on FirebaseAuthException catch (e) {
      errorMessage = _mapFirebaseError(e.code);
      status = StatusClasses.getAnotherError(message: errorMessage);
      update();

      Get.snackbar('فشل تسجيل الدخول', errorMessage!);
    } catch (e) {
      debugPrint('Sign in error: $e');

      errorMessage = 'حدث خطأ غير متوقع، حاولي مرة أخرى';
      status = StatusClasses.getAnotherError(message: errorMessage);
      update();

      Get.snackbar('خطأ', errorMessage!);
    }
  }

  String _mapFirebaseError(String code) {
    switch (code) {
      case 'invalid-email':
        return 'البريد الإلكتروني غير صالح';
      case 'invalid-credential':
      case 'user-not-found':
      case 'wrong-password':
        return 'البريد الإلكتروني أو كلمة المرور غير صحيحة';
      case 'user-disabled':
        return 'هذا الحساب معطّل';
      case 'network-request-failed':
        return 'تحققي من اتصال الإنترنت';
      case 'too-many-requests':
        return 'محاولات كثيرة، حاولي لاحقاً';
      default:
        return 'تعذر تسجيل الدخول، حاولي مرة أخرى';
    }
  }
}

// Future<void> signIn({required String email, required String password}) async {
//   if (status == StatusClasses.isLoading) return;

//   status = StatusClasses.isLoading;
//   errorMessage = null;
//   update();

//   try {
//     final credential = await _authService.login(
//       email: email,
//       password: password,
//     );

//     final user = credential.user;
//     if (user != null) {
//       final notificationService = Get.find<NotificationServices>();

//       final token = await notificationService.getToken();

//       await _userFirestoreService.saveUser(user: user, fcmToken: token);
//     }
//     if (user == null) {
//       throw StateError('Firebase returned no authenticated user.');
//     }

//     String? fcmToken;

//     try {
//       await FirebaseMessaging.instance.requestPermission();

//       fcmToken = await FirebaseMessaging.instance.getToken();
//     } catch (e) {
//       // فشل جلب الرمز لا يعني أن تسجيل الدخول نفسه فشل.
//       print('FCM token error: $e');
//     }

//     try {
//       await _userFirestoreService.saveUser(user: user, fcmToken: fcmToken);
//     } catch (e) {
//       status = StatusClasses.getAnotherError(
//         message: 'تم تسجيل الدخول، لكن تعذر حفظ بيانات المستخدم.',
//       );
//       errorMessage = status.message;
//       update();

//       Get.snackbar('تنبيه', errorMessage!);

//       return;
//     }

//     status = StatusClasses.success;
//     update();

//     Get.snackbar('تم تسجيل الدخول', 'أهلاً بك، تم تسجيل الدخول بنجاح');

//     Get.offAllNamed(AppRoute.home);
//   } on FirebaseAuthException catch (e) {
//     errorMessage = _mapFirebaseError(e.code);
//     status = StatusClasses.getAnotherError(message: errorMessage);
//     update();

//     Get.snackbar('فشل تسجيل الدخول', errorMessage!);
//   } catch (_) {
//     errorMessage = 'حدث خطأ غير متوقع، حاولي مرة أخرى';
//     status = StatusClasses.getAnotherError(message: errorMessage);
//     update();

//     Get.snackbar('خطأ', errorMessage!);
//   }
// }
