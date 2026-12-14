import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';

class ConnectivityService extends GetxService {
  final Connectivity _connectivity = Connectivity();

  StreamSubscription<List<ConnectivityResult>>? _subscription;

  final RxBool hasNetworkConnection = false.obs;

  Future<ConnectivityService> initialize() async {
    await checkConnection();

    _subscription = _connectivity.onConnectivityChanged.listen((results) {
      hasNetworkConnection.value = _hasConnection(results);
    });

    return this;
  }

  Future<void> checkConnection() async {
    final results = await _connectivity.checkConnectivity();

    hasNetworkConnection.value = _hasConnection(results);
  }

  bool _hasConnection(List<ConnectivityResult> results) {
    return results.any((result) => result != ConnectivityResult.none);
  }

  @override
  void onClose() {
    _subscription?.cancel();
    super.onClose();
  }
}
