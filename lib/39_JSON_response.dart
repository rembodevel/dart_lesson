import 'dart:convert';
import 'dart:io';

import 'package:dart_lesson/39_UserOrders.dart';

void main() async {
  final server = await HttpServer.bind(
    //HttpServer.bind(...) — запускает сервер на IP и порту.
    InternetAddress
        .loopbackIPv4, // InternetAddress.loopbackIPv4 — это IP-адрес, который указывает на локальный компьютер.
    8080,
  ); // 8080 — это порт, на котором будет работать сервер.
  print(
      'Сервер запущен на http://${server.address.host}:${server.port}'); // выводим адрес и порт сервера

  final data = {
    'user': {'id': 1, 'name': 'Alice'},
    'orders': [
      {'id': 101, 'total': 1550},
      {'id': 102, 'total': 100},
    ],
  };

  await for (HttpRequest request in server) {
    request.response
      ..statusCode = HttpStatus.ok
      ..headers.contentType = ContentType
          .json // устанавливает тип содержимого ответа (application/json).
      ..write(jsonEncode(
          data)) // request.response.write(...) — записывает ответ клиенту.
      // jsonEncode(data) — преобразует объект Dart в строку JSON.
      ..close();
  }
  UserOrders userOrders = UserOrders.fromJson(jsonDecode('''
  {
    "user": {"id": 1, "name": "Alice"},
    "orders": [
      {"id": 101, "total": 1550},
      {"id": 102, "total": 100}
    ]
  }
  '''));
  print(userOrders);
}
