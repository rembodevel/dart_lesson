//! Урок 37:
//!        по Dart - Stream (Продолжение)
//!        по Flutter - нечего
// Single-subscription vs Broadcast Stream

// 📌 Что такое Single-subscription Stream?
// Это поток, на который можно подписаться только один раз.
// ✅ Подходит для:
// потоков данных, которые используются одним потребителем
// последовательных событий (например, загрузка из интернета)
// ❌ Если попробовать подписаться второй раз — будет ошибка.
// Поток закрывается автоматически, если:
// достиг конца данных,
// или произошла ошибка и она не обработана.

// 📌 Что такое Broadcast Stream?
// Это поток, на который можно подписаться много раз одновременно.
// ✅ Подходит для:
// событий, которые нужно слушать в нескольких местах (например, кнопка нажата, сообщение пришло и т.д.)
// событийных стримов (UI, WebSocket и т.п.)
// Не буферизует события — если ты подписался позже, то ты не получишь уже отправленные данные.

import 'dart:async';

void main() {
  // final Stream stream = myStream().asBroadcastStream();
  // stream.listen((value) {
  //   print(value);
  // });
  // stream.listen((value) {
  //   print(value);
  // });

  final controller = StreamController<dynamic>.broadcast();
  controller.stream.listen((i) => print("Первый $i"));
  controller.sink.add('John');
  controller.sink.add(123);
  controller.stream.listen((i) => print("Второй $i"));
  controller.sink.add(143.3);
  controller.close();
}

Stream<Object> myStream() async* {
  Stream<String> persons = Stream.fromIterable(['Alice', 'John', 'Tom', 'Bob']);
  yield* persons;
}


