//! Урок 31:
//!        по Dart - extension (Расширения класса)
//!        по Flutter - нечего

void main() {
  String text = 'меня зовут Рамазан';
  print(text.caps());

  int num = 2;
  print(num.isEven1());
  int num1 = 3;
  print(num1.isEven1());
}

extension StringExt on String {
  // StringExt название расширение
  // пишем расширение для класса String
  String caps() {
    // метод
    return substring(0, 1).toUpperCase() + substring(1);
  }
}

extension IntNum on int {
  bool isEven1() {
    return this % 2 == 0;
  }
}
