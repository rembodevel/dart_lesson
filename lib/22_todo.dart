// Домашнее задание по теме "Статические члены классов".

// 1) Напишите утилитный класс CurrencyConverter - конвертер валют.
// Класс должен иметь статические поля - курсы валют (пусть это будут доллар, евро и рубли).
// Реализуйте статическиe методы класса rublesToDollars(), rublesToEuros() и обратные им методы - dollarsToRubles()
// и euroToRubles().
// Эти методы должны конвертировать валюты и выводить информацию по проведенным операциям на экран.

// 2) Напишите класс для логгирования событий - Logger. Класс должен реализовывать метод log - который будет принимать
// на вход тип сообщения и его содержимое. Типы сообщений задайте в виде строковых констант внутри класса Logger -
// "Info", "Error", "Warning", "Debug". При выводе логов на экран дополните их меткой времени.

import 'dart:io';

class CurrencyConverter {
  // класс конвертер валют
  static double dollar = 86.88;
  static double euro = 93.77;
  static double ruble = 1;

  static double dollarsToRubles(int value) {
    double rubles = value * dollar;
    print('Получили $value доллров, это будет $rubles рублей');
    return rubles;
  }

  static double euroToRubles(int value) {
    double rubles = value * euro;
    print('Получили $value евро, это будет $rubles рублей');
    return rubles;
  }

  static double rublesToDollars(int value) {
    double dollars = value / dollar;
    print('Получили $value в рублях, это будет $dollars в д.');
    return dollars;
  }

  static double rublesToEuros(int value) {
    double euros = value / euro;
    print('Получили $value в рублях, это будет $euros в евро.');
    return euros;
  }
}

class Logger {
  // Определение констант для типов сообщений
  static const String info = "Info";
  static const String error = "Error";
  static const String warning = "Warning";
  static const String debug = "Debug";

  // Метод логирования сообщений
  static void log(String type, String message) {
    // Проверяем, является ли переданный тип допустимым
    if (![info, error, warning, debug].contains(type)) {
      stderr.writeln("[Error] Invalid log type: $type");
      return;
    }

    // Получаем текущую метку времени
    String timestamp = DateTime.now().toIso8601String();

    // Выводим лог в консоль
    stdout.writeln("[$timestamp] [$type]: $message");
  }
}

void main() {
  double ru1 = CurrencyConverter.dollarsToRubles(200);
  double ru2 = CurrencyConverter.euroToRubles(50);
  print('Мы получили: ${ru1 + ru2} рублей');

  // CurrencyConverter.rublesToDollars(150000);
  // CurrencyConverter.rublesToEuros(200000);

  // Логируем различные типы сообщений
  Logger.log(Logger.info, "Application started");
  Logger.log(Logger.debug, "Debugging application");
  Logger.log(Logger.warning, "Low memory warning");
  Logger.log(Logger.error, "Unhandled exception occurred");
}
