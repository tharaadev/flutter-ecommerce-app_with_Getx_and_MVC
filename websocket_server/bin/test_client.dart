import 'dart:io';

Future<void> main() async {
  print('Connecting to WebSocket Server...');

  final socket = await WebSocket.connect('ws://localhost:8080');

  print('Connected successfully!');

  socket.listen(
    (message) {
      print('Received update: $message');
    },
    onDone: () {
      print('Connection closed.');
    },
    onError: (error) {
      print('Connection error: $error');
    },
  );
}
