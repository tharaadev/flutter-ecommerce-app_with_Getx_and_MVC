import 'package:get/get.dart';
import 'package:http_task/core/class/crud_class.dart';
import 'package:http_task/core/class/storage_data_manager.dart';
import 'package:http_task/core/services/acount_local_data_source.dart';
import 'package:http_task/core/services/auth_services.dart';
import 'package:http_task/core/services/connectivety_servicses.dart';
import 'package:http_task/core/services/data_base_service.dart';
import 'package:http_task/core/services/product_firestore_services.dart';
import 'package:http_task/core/services/user_fire_store_services.dart';
import 'package:http_task/view/details_section/controoler_section/web_socket_controller.dart';

import 'core/services/websocket_service.dart';

class InitializeBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(StoreDataManager());
    Get.put(Crud());
    Get.lazyPut<AuthService>(() => AuthService());

    Get.lazyPut<UserFirestoreService>(() => UserFirestoreService());

    Get.lazyPut<ProductFirestoreService>(() => ProductFirestoreService());
    Get.put<DatabaseService>(DatabaseService(), permanent: true);

    Get.put<AccountLocalDataSource>(
      AccountLocalDataSource(Get.find<DatabaseService>()),
      permanent: true,
    );
    Get.putAsync<ConnectivityService>(
      () => ConnectivityService().initialize(),
      permanent: true,
    );
    Get.put<WebSocketService>(WebSocketService(), permanent: true);

    Get.put<WebSocketController>(
      WebSocketController(Get.find<WebSocketService>()),
      permanent: true,
    );
  }
}
