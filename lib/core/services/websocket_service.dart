import 'dart:convert';

import 'package:http_task/modle/price_model.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class WebSocketService {
  WebSocketChannel? _channel;

  bool get isConnected => _channel != null;

  Future<Stream<PriceModel>> connect() async {
    // Prevent creating multiple connections.
    if (_channel != null) {
      throw StateError('WebSocket is already connected');
    }

    _channel = WebSocketChannel.connect(Uri.parse('ws://10.0.2.2:8080'));

    // Wait until the connection is established.
    await _channel!.ready;

    // Listen to incoming messages.
    return _channel!.stream.map((message) {
      final jsonData = jsonDecode(message as String);

      return PriceModel.fromJson(jsonData as Map<String, dynamic>);
    });
  }

  Future<void> disconnect() async {
    await _channel?.sink.close();
    _channel = null;
  }
}
