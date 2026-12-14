import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

final Set<WebSocket> clients = {};

double currentPrice = 50.0;

Future<void> main() async {
  final server = await HttpServer.bind(InternetAddress.anyIPv4, 8080);

  print('WebSocket Server running on port 8080');

  server.listen((HttpRequest request) async {
    if (WebSocketTransformer.isUpgradeRequest(request)) {
      final socket = await WebSocketTransformer.upgrade(request);

      clients.add(socket);

      print('Client connected. Total: ${clients.length}');

      // Send current price immediately to the new client.
      socket.add(
        jsonEncode({
          'price': currentPrice,
          'timestamp': DateTime.now().toIso8601String(),
        }),
      );

      socket.listen(
        (message) {
          print('Received message: $message');
        },
        onDone: () {
          clients.remove(socket);
          print('Client disconnected. Total: ${clients.length}');
        },
        onError: (error) {
          clients.remove(socket);
          print('WebSocket error: $error');
        },
        cancelOnError: true,
      );
    } else {
      request.response
        ..statusCode = HttpStatus.forbidden
        ..close();
    }
  });

  // Update price every 4 seconds.
  Timer.periodic(const Duration(seconds: 4), (timer) {
    final random = Random();

    currentPrice = double.parse(
      (50 + random.nextDouble() * 70).toStringAsFixed(2),
    );

    final update = jsonEncode({
      'price': currentPrice,
      'timestamp': DateTime.now().toIso8601String(),
    });

    broadcast(update);
  });
}

void broadcast(String message) {
  for (final client in clients.toList()) {
    if (client.readyState == WebSocket.open) {
      try {
        client.add(message);
      } catch (error) {
        clients.remove(client);
        print('Failed to send message: $error');
      }
    } else {
      clients.remove(client);
    }
  }

  print('New Price: $currentPrice');
  print('Connected Clients: ${clients.length}');
}
