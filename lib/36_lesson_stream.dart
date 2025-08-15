//! Урок 36:
//!        по Dart - Stream
//!        по Flutter - нечего

// Что такое Stream?
// Stream — это последовательность асинхронных событий, которые происходят с течением времени. Например:
// Получение данных из интернета
// События от пользователя (клики, ввод текста)
// Таймеры

// Разница между Future и Stream:
//        Future                     :           Stream
// Возвращает одно значение          :      Возвращает много значений
// Завершается после одного события  :   Может долго "жить" и выдавать новые данные

//есть только два stream -  Single-subscription и Broadcast Stream.

import 'dart:async';

void main() {
  // countStream().listen((value) {
  //   print(value);
  // });
  // countStream().listen((value) {
  //   print(value);
  // }, onError: (error) {
  //   print(error);
  // }, onDone: () => print('Поток завершен'), cancelOnError: false);

  final controller = StreamController<String>();
  controller.stream.listen((data) {
    print('Слушатель получил: $data');
  });
  controller.sink.add('Привет!'); // sink - добавляет одно значение в поток 
  controller.sink.add('Как дела?');
  controller.close(); // закрывает controller
}

Stream<int> countStream() async* {
  // * - это означает не одиночные событие, асинхронные событие будет несколько
  for (int i = 0; i <= 10; i++) {
    if (i == 8) throw Exception('Ошибка!!!');
    yield i;
  }
}
