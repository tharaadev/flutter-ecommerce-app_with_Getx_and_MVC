import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http_task/core/route/app_pages.dart';
import 'package:http_task/core/route/app_route.dart';
import 'package:http_task/core/constant/app_theme.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http_task/core/services/connectivety_servicses.dart';
import 'package:http_task/initial_pinding.dart';
import 'package:http_task/core/services/notification_services.dart';

import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgrondHandler);

  await Get.putAsync<NotificationServices>(
    () => NotificationServices().initialize(),
  );

  await Get.putAsync<ConnectivityService>(
    () => ConnectivityService().initialize(),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(414, 875),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => GetMaterialApp(
        initialRoute: AppRoute.splashRoute,
        initialBinding: InitializeBindings(),
        getPages: AppPages().getPages,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,

        // HomeScreen(),
      ),
    );
  }
}
