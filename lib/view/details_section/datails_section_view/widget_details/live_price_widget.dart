import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http_task/view/details_section/controoler_section/web_socket_controller.dart';

class LivePriceWidget extends GetView<WebSocketController> {
  const LivePriceWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final status = controller.connectionStatus.value;
      final price = controller.currentPrice.value;

      if (status == WebSocketStatus.connecting) {
        return const CircularProgressIndicator();
      }

      if (status == WebSocketStatus.error) {
        return ElevatedButton(
          onPressed: controller.connect,
          child: const Text('Reconnect'),
        );
      }

      if (price == null) {
        return const Text('Waiting for price...');
      }

      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '\$${price.price.toStringAsFixed(2)}',
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text('Last Updated: ${price.timestamp.toLocal()}'),
          Text(
            status == WebSocketStatus.connected ? 'Connected' : 'Disconnected',
          ),
        ],
      );
    });
  }
}
