import 'dart:async';
import 'dart:io';

void main() {
  // Счётчик
  Timer.periodic(Duration(seconds: 1), (timer) {
    print('Counter tick: ${timer.tick}. Главный поток свободен');
  });

  // Через 2 секунды начинаем загрузку данных
  Future.delayed(Duration(seconds: 2), () {
    fetchFromInternet(); // Плохой вариант — без изолята
  });
}

void fetchFromInternet() {
  print('Connecting to server...');
  sleep(Duration(seconds: 2)); // Имитируем подключение
  print('Downloading data...');
  sleep(Duration(seconds: 3)); // Имитируем загрузку
  print('Data loaded successfully');
}
