//! Урок 32:
//!        по Dart - Исключение
//!        по Flutter - нечего

// Блок try-catch-final

void main() {
  //process();
  // formatException();
  noSuchMethodError();
}

void process() {
  List<int> list = [
    13,
    54,
    657,
  ];

  try {
    print(list[5]);
  } catch (e, stackTrace) {
    print('Ошибка $e');
    print(stackTrace);
  } finally {
    print('Завершение программы');
  }
}

void formatException() {
  try {
    var value = int.parse("45"); // Ошибка при парсинге строки в число
    print("Значение: $value");
  } on FormatException catch (e) {
    print("Ошибка формата: $e");
  } catch (e) {
    print("Другое исключение: $e");
  }
}

void noSuchMethodError() {
  String? text;
  try {
    print(text!.length); // Ошибка: text равно null
  } catch (e) {
    print("Ошибка: $e"); // NoSuchMethodError
  }
}

void typeError() {
  dynamic value = "123";
  try {
    int number = value as int; // Ошибка: строка не является числом
    print('$number'); // Этот print('$number'); прописан просто т
  } catch (e) {
    print("Ошибка: $e"); // TypeError
  }
}

void rangeError() {
  List<int> numbers = [1, 2, 3];
  try {
    print(numbers[5]); // Ошибка: индекс 5 выходит за границы массива
  } catch (e) {
    print("Ошибка: $e"); // RangeError
  }
}

void stateError() {
  List<int> numbers = [];
  
  try {
    print(numbers.first); // Ошибка: список пуст
  } catch (e) {
    print("Ошибка: $e"); // StateError
  }
}

void unsupportedError() {
  try {
    final list = List<int>.unmodifiable([1, 2, 3]);
    list.add(4); // Ошибка: список неизменяемый
  } catch (e) {
    print("Ошибка: $e"); // UnsupportedError
  }
}

// Response code
// 404 Not Found
// 502 Bad Gateway
