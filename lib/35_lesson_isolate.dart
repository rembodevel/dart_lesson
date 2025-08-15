//! Урок 35:
//!        по Dart - Изоляты (isolates)
//!        по Flutter - нечего

//? Определение: Изолят — это самостоятельная единица выполнения похоже на поток и на процесс. В отличие от потока
//? у изолята собственная память изолированна от других процессов.
//? В нем работает один поток событий. Он может общаться с другими изолятами только через сообщения и для этого
//? используется SendPort и ReceivePort.
// Асинхронное API в Dart работа Future, await, asyn, Stream
// Зачем нужны изоляты?
// Безопасность данных
// Изолят полностью изолирован от других изолятов — нет общей памяти.
// Нет необходимости в блокировках
// Разработчику не нужно вручную управлять доступом к памяти.
// Использование многоядерных процессоров
// Dart-код может действительно работать на нескольких ядрах одновременно.

// MainThread
// ANR
// Kill process
// Concurrency (Конкурентность)
// SendPort sendPort
// ReceivePort

//        Flutter
//    /            \
// Android         iOS

import 'dart:isolate';

void main() async {
  // Создаём ReceivePort для получения сообщений
  final receivePort = ReceivePort();

  // Запускаем новый изолят
  await Isolate.spawn(sayHello, receivePort.sendPort);
  receivePort.listen((message) {
    print('message isolate: $message');
    receivePort.close(); // Закрываем порт после получения сообщения
  });
}

void sayHello(SendPort sendPort) async {
  await Future.delayed(Duration(seconds: 3)); // Имитируем задержку
  sendPort.send('Hello');
}
