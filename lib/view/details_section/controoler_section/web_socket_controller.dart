import 'dart:async';

import 'package:get/get.dart';
import 'package:http_task/core/services/websocket_service.dart';
import 'package:http_task/modle/price_model.dart';

enum WebSocketStatus { disconnected, connecting, connected, error }

class WebSocketController extends GetxController {
  WebSocketController(this._webSocketService);

  final WebSocketService _webSocketService;

  final Rxn<PriceModel> currentPrice = Rxn<PriceModel>();

  final Rx<WebSocketStatus> connectionStatus = WebSocketStatus.disconnected.obs;

  StreamSubscription<PriceModel>? _priceSubscription;

  @override
  void onInit() {
    super.onInit();
    connect();
  }

  Future<void> connect() async {
    if (connectionStatus.value == WebSocketStatus.connecting ||
        connectionStatus.value == WebSocketStatus.connected) {
      return;
    }

    connectionStatus.value = WebSocketStatus.connecting;

    try {
      final priceStream = await _webSocketService.connect();

      connectionStatus.value = WebSocketStatus.connected;

      _priceSubscription = priceStream.listen(
        (price) {
          currentPrice.value = price;
        },
        onError: (error) {
          connectionStatus.value = WebSocketStatus.error;
          _webSocketService.disconnect();
        },
        onDone: () {
          connectionStatus.value = WebSocketStatus.disconnected;
          _webSocketService.disconnect();
        },
      );
    } catch (error) {
      connectionStatus.value = WebSocketStatus.error;

      await _webSocketService.disconnect();

      print('WebSocket connection error: $error');
    }
  }

  Future<void> disconnect() async {
    await _priceSubscription?.cancel();
    _priceSubscription = null;

    await _webSocketService.disconnect();

    connectionStatus.value = WebSocketStatus.disconnected;
  }

  @override
  void onClose() {
    _priceSubscription?.cancel();
    _webSocketService.disconnect();

    super.onClose();
  }
}
