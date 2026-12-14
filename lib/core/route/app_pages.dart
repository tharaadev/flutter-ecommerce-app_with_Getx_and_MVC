import 'package:get/get.dart';
import 'package:http_task/core/route/app_route.dart';
import 'package:http_task/core/services/acount_local_data_source.dart';
import 'package:http_task/core/services/auth_services.dart';
import 'package:http_task/core/services/connectivety_servicses.dart';
import 'package:http_task/core/services/device_security_service.dart';
import 'package:http_task/core/services/product_firestore_services.dart';
import 'package:http_task/core/services/user_fire_store_services.dart';
import 'package:http_task/view/auth/register_section/register_section_controller/reigster_controoler.dart';
import 'package:http_task/view/auth/register_section/register_section_view/register_screen.dart';
import 'package:http_task/view/auth/sign_in_section/sign_in_scetion_view/sign_in_screen.dart';
import 'package:http_task/view/auth/sign_in_section/sign_in_section_controller/sign_in_controller.dart';
import 'package:http_task/view/create_product/new_product_controlloer/new_producr_controller.dart';
import 'package:http_task/view/create_product/view_new_products/new_products_screen.dart';
import 'package:http_task/view/home_sectiom/home_section_controller/home_controller.dart';
import 'package:http_task/view/home_sectiom/home_section_view/home_screen.dart';
import 'package:http_task/view/pyment/controller_section/payment_controller.dart';
import 'package:http_task/view/pyment/credit_section/error_order.dart';
import 'package:http_task/view/pyment/credit_section/payment.dart';
import 'package:http_task/view/pyment/credit_section/success_order.dart';
import 'package:http_task/view/splash_section/onboarding_screen.dart';
import 'package:http_task/view/splash_section/splash_section_secreen.dart';

class AppPages {
  List<GetPage<dynamic>>? getPages = [
    GetPage(name: AppRoute.splashRoute, page: () => SplashScreen()),
    GetPage(name: AppRoute.onboardingRoute, page: () => OnboardingScreen()),
    GetPage(
      name: AppRoute.login,
      page: () => SignInScreen(),
      binding: BindingsBuilder(
        () => Get.lazyPut<SignInController>(
          () => SignInController(
            Get.find<AuthService>(),
            Get.find<UserFirestoreService>(),
          ),
        ),
      ),
    ),
    GetPage(
      name: AppRoute.register,
      page: () => RegisterScreen(),

      binding: BindingsBuilder(
        () => Get.lazyPut<RegisterController>(
          () => RegisterController(
            Get.find<AuthService>(),
            Get.find<AccountLocalDataSource>(),
            Get.find<ConnectivityService>(),
          ),
        ),
      ),
    ),

    GetPage(
      name: AppRoute.home,
      page: () => HomeScreen(),
      binding: BindingsBuilder(
        () => Get.lazyPut<ProductController>(
          () => ProductController(Get.find<ProductFirestoreService>()),
        ),
      ),
    ),
    GetPage(
      name: AppRoute.addproduct,
      page: () => AddProductPage(),
      binding: BindingsBuilder(
        () => Get.lazyPut<AddProductService>(
          () => AddProductService(
            productService: Get.find<ProductFirestoreService>(),
          ),
        ),
      ),
    ),
    GetPage(
      name: AppRoute.payment,
      page: () => Payment(),
      binding: BindingsBuilder(
        () => Get.put<PaymentController>(
          PaymentController(DeviceSecurityService()),
        ),
      ),
    ),
    GetPage(name: AppRoute.successOrder, page: () => SuccessOrder()),
    GetPage(name: AppRoute.errorsOrder, page: () => ErrorOrder()),
  ];
}
