//todo
// Создайте консольное приложение на Dart, которое будет сохранять логи в файл logs.txt, расположенный в директории logs.
// 1) Создание директории:
// При запуске приложения создайте директорию logs.
// 2) Запись логов:
// Реализуйте функцию logMessage(String tag, String message), которая создает сообщение в логах с учетом требований:
// - добавляет текущее время в формате yyyy-MM-dd HH:mm:ss;
// - добавляет тег в квадратных скобках (например: [INFO], [ERROR]);
// - сохраняет сообщение в файл logs/logs.txt с помощью IOSink потока.
// - каждое сообщение — с новой строки.

import 'dart:convert';
import 'dart:io';

void main() async {
  Directory dir = Directory('D:\\Project\\ycla_coding\\dart_lesson\\lib\\logs');
  dir.createSync();
  File file =
      File('D:\\Project\\ycla_coding\\dart_lesson\\lib\\logs\\logs.txt');
  file.createSync();
  //file.writeAsStringSync(logMessage());
  await logMessage('INFO', 'User logged in');
  await logMessage('DEBUG', 'Fetching user data');
  await logMessage('ERROR', 'Failed to fetch data');

  filterLogsByTag('ERROR');
}

Future<void> filterLogsByTag(String tag) async {
  final file =
      File('D:\\Project\\ycla_coding\\dart_lesson\\lib\\logs\\logs.txt');
  await for (final line in file.openRead().transform(utf8.decoder)
    ..transform(LineSplitter())) {
    if (line.contains(tag)) {
      print(tag);
    }
  }
}

Future<void> logMessage(String tag, String message) async {
  DateTime date = DateTime.now();
  final log = '[${date.toString()}] [$tag] $message\n';
  final file =
      File('D:\\Project\\ycla_coding\\dart_lesson\\lib\\logs\\logs.txt');
  final sink = file.openWrite(mode: FileMode.append); // открываем поток IOSink
  sink.write(log);
  await sink.flush(); // сбрасываем буфер
  await sink.close(); // закрываем поток
}
// Пример:
// [2025-04-22 14:07:30] [INFO] User logged in

// 3) Фильтрация по тегу:
// Реализуйте функцию filterLogsByTag(String tag), которая:
// - читает файл через поток;
// - выводит только те строки, в которых встречается указанный тег (например: [ERROR]).

// 4) Вызов программы внутри main():
// - Cоздайте несколько лог-сообщений с разными тегами (INFO, DEBUG, ERROR);
// - Затем вызовите filterLogsByTag('[укажите тег]') и выведите на экран все логи с соответствующим тегом.
