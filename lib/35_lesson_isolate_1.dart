import 'dart:math';

void heavyCalculation() {
  double result = 0;
  for (int i = 1; i <= 10000; i++) {
    result += exp(0.0001 * i); // тяжелая экспоненциальная функция
  }
  print('Calculation result: $result');
}

void main() {
  print('Вычисление');
  heavyCalculation();
  print('Вычисления закончилась');
}
