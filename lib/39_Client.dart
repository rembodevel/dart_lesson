import 'dart:convert';
import 'dart:io';

import 'package:dart_lesson/39_UserOrders.dart';

void main() async {
  final client = HttpClient(); // создаем HTTP-клиент
  // HttpClient() — это класс, который позволяет отправлять HTTP-запросы и получать HTTP-ответы.
  final request = await client
      .getUrl(Uri.parse('http://localhost:8080')); // создаем HTTP-запрос
  // client.getUrl(...) — это метод, который создает HTTP-запрос на указанный URL.
  final response = await request.close(); // отправляем запрос и получаем ответ
  // request.close() — это метод, который отправляет запрос и возвращает ответ.
  final body =
      await response.transform(utf8.decoder).join(); // читаем тело ответа
  // response.transform(SystemEncoding().decoder).join() — это метод, который читает тело ответа и преобразует его в строку.
  print("Ответ сервера: $body"); // выводим тело ответа
  client.close(); // закрываем HTTP-клиент (освобождаем ресурсы)
  // client.close() — это метод, который закрывает HTTP-клиент и освобождает ресурсы.
  parseBody(body);
  
}

void parseBody(String body) {
  UserOrders userOrders = UserOrders.fromJson(jsonDecode(body));
  double sum = 0;
  for (Order order in userOrders.orders) {
    sum = sum + order.total; // или  sum += order.total;
  }
  print("Имя пользователя: ${userOrders.user.name}, Общая сумма заказа $sum");
}
