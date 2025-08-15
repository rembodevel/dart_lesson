//! Урок 38:
//!        по Dart - Работа с файлами
//!        по Flutter - нечего

import 'dart:convert'; // библиотека для работы с кодировками
import 'dart:io'; // библиотека для работы с файлами и директориями

void main() async {
  String myDir =
      'D:\\Project\\ycla_coding\\dart_lesson\\lib'; // путь к директории
  final dirName = createDirectory(myDir); // создаем директорию
  //delete(dirName); // удаляем директорию
  //createFile(dirName);  // создаем файл
  final myfile = createFile(dirName); // создаем файл
  //writeReadFile(myfile); // записываем и читаем файл
  //readWriteBytes(myfile); // записываем и читаем байты
  //writeToFile(myfile); // записываем в файл
  readFromFile(myfile); // читаем из файла
}

String createDirectory(String path) {
  final dir = Directory(path + '\\New'); // создаем директорию
  // создаем директорию с именем New в указанном пути
  dir.createSync(); // создаем директорию синхронно
  return dir.path; // возвращаем путь к директории
}

void delete(String path) {
  // удаление
  final dir = Directory(path); // создаем директорию
  dir.deleteSync(recursive: true); // удаляем директорию рекурсивно
  // удаляем все файлы и папки внутри директории
}

String createFile(String path) {
  final file = File(path + '\\MyNewFile.txt'); // создаем файл
  file.createSync(); // создаем файл синхронно
  return file.path; // возвращаем путь к файлу
}

void writeReadFile(String path) {
  final file = File(path); // создаем файл
  file.writeAsStringSync('Привет, Dart!'); // записываем строку в файл
  print(
      'Содержимое файла: ${file.readAsStringSync()}'); // читаем строку из файла
}

void readWriteBytes(String path) {
  final file = File(path); // создаем файл
  file.writeAsBytesSync([68, 97, 114, 116]); // записываем байты в файл
  // 68, 97, 114, 116 - это ASCII-коды символов
  final bytes = file.readAsBytesSync(); // читаем байты из файла
  print('Чтение: $bytes'); // выводим байты
  print(
      'Конвертация из байтов в символов (строку): ${String.fromCharCodes(bytes)}'); // конвертируем байты в строку
}

// потоковое чтение файлов
void writeToFile(String path) async {
  final file = File(path); // создаем файл
  final sink = file.openWrite(); // открывает поток для записи в файл
  sink.writeln('Первая строка'); // записывает строку в файл
  sink.writeln('Вторая строка'); // записывает строку в файл
  await sink.flush(); // очищает буфер
  await sink.close(); // обязательно!
}

void readFromFile(String path) async {
  final file = File(path); // создаем файл
  // открывает поток для чтения из файла
  await for (final line in file
          .openRead() // открывает поток и считывает файл
          .transform(
              utf8.decoder) // байты → строки // превращает List<int> → String
          .transform(
              LineSplitter()) // разбивает строку по \n на отдельные строки
      ) {
    print(line);
  }
}
