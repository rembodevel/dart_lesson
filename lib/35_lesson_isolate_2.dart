import 'dart:isolate';
import 'dart:math';

void heavyCalculation(SendPort sendPort) {
  double result = 0;
  for (int i = 1; i <= 10000; i++) {
    result += exp(0.0001 * i); // тяжелая экспоненциальная функция
  }
  // Отправляем результат обратно
  sendPort.send(result);
}

void main() async {
  print('Вычисление');
  //heavyCalculation();
  //print('Вычисления закончилась');

  // Создаём ReceivePort для получения сообщений
  final receivePort = ReceivePort();
  // Запускаем новый изолят
  await Isolate.spawn(heavyCalculation, receivePort.sendPort);
  print('Главный поток остался свободным');
  receivePort.listen((message) {
    print('message isolate: $message');
    receivePort.close(); // Закрываем порт после получения сообщения
  });
  print('Вычисление закончилось');
}
